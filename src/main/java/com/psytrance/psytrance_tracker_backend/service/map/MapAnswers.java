package com.psytrance.psytrance_tracker_backend.service.map;

import com.psytrance.psytrance_tracker_backend.dto.MapPeriod;
import com.psytrance.psytrance_tracker_backend.service.artists.ArtistDiscography;
import com.psytrance.psytrance_tracker_backend.service.events.EventService;
import com.psytrance.psytrance_tracker_backend.service.events.EventTimetables;
import jakarta.annotation.PreDestroy;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.availability.AvailabilityChangeEvent;
import org.springframework.boot.availability.ReadinessState;
import org.springframework.context.event.EventListener;
import org.springframework.http.CacheControl;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.util.DigestUtils;
import tools.jackson.databind.json.JsonMapper;

import java.time.Clock;
import java.time.Duration;
import java.time.Instant;
import java.time.LocalDate;
import java.util.EnumMap;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicLong;
import java.util.function.Supplier;

/**
 * The galaxy's data, ready to send. It is the same for every visitor, so it is worked out once and kept in memory,
 * and worked out again only when something changed: after a change on the site ({@link #changed()}) the next visitor
 * waits for the new answer, so an editor sees their own change; when only Goabase's list or the day changed, visitors
 * get the old answer while the new one is made in the background. One thread at a time works out each answer.
 */
@Service
public class MapAnswers {

    /** One kind of answer; {@code events}: it also depends on the event list and today's date */
    public enum Kind {
        EVENTS_WEEK(true), EVENTS_MONTH(true), FESTIVALS(true), TIMETABLES_WEEK(true), TIMETABLES_MONTH(true),
        DISCOGRAPHY(false), SETS(false), ARTIST_TRACKS(false), PLACEMENTS(false), MAIN_GENRES(false), EXTRAS(false),
        CONTENT(false), DETAILS(false), ADDED_GENRES(false);

        private final boolean events;

        Kind(boolean events) {
            this.events = events;
        }

        public static Kind events(MapPeriod period) {
            return period == MapPeriod.WEEK ? EVENTS_WEEK : EVENTS_MONTH;
        }

        public static Kind timetables(MapPeriod period) {
            return period == MapPeriod.WEEK ? TIMETABLES_WEEK : TIMETABLES_MONTH;
        }
    }

    private static final Logger log = LoggerFactory.getLogger(MapAnswers.class);
    // Worked out again after this long even if nothing seems to have changed, in case a change went unnoticed
    private static final Duration KEPT_FOR = Duration.ofMinutes(30);
    // Nobody visited for this long: the first visitor waits for fresh data instead of getting such an old answer
    private static final Duration TOO_OLD = Duration.ofHours(1);
    // When Goabase is down, ask it again this often instead of on every request
    private static final Duration ASK_AGAIN = Duration.ofMinutes(1);

    private final Map<Kind, Supplier<Object>> sources = new EnumMap<>(Kind.class);
    private final Map<Kind, Slot> slots = new EnumMap<>(Kind.class);
    private final EventService eventService;
    private final JsonMapper json;
    private final Clock clock;
    private final boolean enabled;
    private final AtomicLong changes = new AtomicLong();
    private final AtomicBoolean checkingEvents = new AtomicBoolean();
    private volatile Instant eventsChecked = Instant.EPOCH;
    private final ExecutorService background = Executors.newSingleThreadExecutor(task -> {
        Thread thread = new Thread(task, "map-answers");
        thread.setDaemon(true);
        return thread;
    });

    public MapAnswers(MapService mapService, EventTimetables timetables, ArtistDiscography discography,
                      MapPlacements placements, MapExtras extras, GalaxyContent content, StationDetails details,
                      AddedGenres addedGenres, EventService eventService, JsonMapper json, Clock clock,
                      @Value("${app.map-answers.enabled}") boolean enabled) {
        this.eventService = eventService;
        this.json = json;
        this.clock = clock;
        this.enabled = enabled;
        for (MapPeriod period : MapPeriod.values()) {
            sources.put(Kind.events(period), () -> mapService.findEvents(period));
            sources.put(Kind.timetables(period), () -> timetables.forEvents(mapService.findEventIds(period)));
        }
        sources.put(Kind.FESTIVALS, mapService::findFestivals);
        sources.put(Kind.DISCOGRAPHY, discography::all);
        sources.put(Kind.SETS, discography::sets);
        sources.put(Kind.ARTIST_TRACKS, placements::artistTracks);
        sources.put(Kind.PLACEMENTS, placements::placements);
        sources.put(Kind.MAIN_GENRES, placements::mainGenres);
        sources.put(Kind.EXTRAS, extras::all);
        sources.put(Kind.CONTENT, content::all);
        sources.put(Kind.DETAILS, details::all);
        sources.put(Kind.ADDED_GENRES, addedGenres::all);
        for (Kind kind : Kind.values()) {
            slots.put(kind, new Slot());
        }
    }

    /**
     * The answer as JSON. The browser may keep it but asks every time whether it is still the same (ETag); if so,
     * only a short 304 goes back.
     */
    public ResponseEntity<byte[]> get(Kind kind) {
        Answer answer = enabled ? current(kind) : build(kind);
        return ResponseEntity.ok()
                .contentType(MediaType.APPLICATION_JSON)
                .cacheControl(CacheControl.noCache())
                .eTag(answer.etag())
                .body(answer.body());
    }

    /** Something the galaxy shows may have changed: every answer is worked out again when it is next asked for */
    public void changed() {
        changes.incrementAndGet();
    }

    /** Right after the start, once every service has read its data: so the first visitor doesn't wait for all of it */
    @EventListener
    public void warmUp(AvailabilityChangeEvent<ReadinessState> event) {
        if (!enabled || event.getState() != ReadinessState.ACCEPTING_TRAFFIC) {
            return;
        }
        changed();
        for (Kind kind : Kind.values()) {
            inBackground(kind);
        }
    }

    @PreDestroy
    void stop() {
        background.shutdownNow();
    }

    private Answer current(Kind kind) {
        if (kind.events) {
            checkEvents();
        }
        Slot slot = slots.get(kind);
        Answer answer = slot.answer;
        if (answer == null || answer.changes() != changes.get() || isOlderThan(answer, TOO_OLD)) {
            return refresh(kind);
        }
        if (isOutdated(kind, answer) && slot.queued.compareAndSet(false, true)) {
            inBackground(kind);
        }
        return answer;
    }

    private Answer refresh(Kind kind) {
        Slot slot = slots.get(kind);
        synchronized (slot) {
            // Another request may have done it while this one waited
            Answer answer = slot.answer;
            if (answer == null || isOutdated(kind, answer)) {
                answer = build(kind);
                slot.answer = answer;
            }
            return answer;
        }
    }

    private void inBackground(Kind kind) {
        background.execute(() -> {
            try {
                refresh(kind);
            } catch (RuntimeException e) {
                log.warn("Could not prepare the map's {}, the next request tries again", kind, e);
            } finally {
                slots.get(kind).queued.set(false);
            }
        });
    }

    // What the answer depends on is noted before reading it: a change in the meantime makes the answer outdated
    private Answer build(Kind kind) {
        long change = changes.get();
        long events = eventService.listVersion();
        LocalDate day = LocalDate.now(clock);
        Instant at = clock.instant();
        byte[] body = json.writeValueAsBytes(sources.get(kind).get());
        return new Answer(body, "\"" + DigestUtils.md5DigestAsHex(body) + "\"", change, events, day, at);
    }

    private boolean isOutdated(Kind kind, Answer answer) {
        return answer.changes() != changes.get()
                || isOlderThan(answer, KEPT_FOR)
                || kind.events && (answer.events() != eventService.listVersion() || !answer.day().equals(LocalDate.now(clock)));
    }

    private boolean isOlderThan(Answer answer, Duration age) {
        return answer.at().plus(age).isBefore(clock.instant());
    }

    /** Looks for new events on Goabase when its list is due, in the background unless the list is very old */
    private void checkEvents() {
        Instant now = clock.instant();
        Instant read = eventService.listReadAt();
        if (read == null || !eventService.isListDue() || eventsChecked.plus(ASK_AGAIN).isAfter(now)
                || !checkingEvents.compareAndSet(false, true)) {
            return;
        }
        eventsChecked = now;
        Runnable check = () -> {
            try {
                eventService.findUpcoming();
            } catch (RuntimeException e) {
                log.warn("Could not check for new events", e);
            } finally {
                checkingEvents.set(false);
            }
        };
        if (read.plus(TOO_OLD).isBefore(now)) {
            check.run();
        } else {
            background.execute(check);
        }
    }

    private static final class Slot {
        private volatile Answer answer;
        private final AtomicBoolean queued = new AtomicBoolean();
    }

    private record Answer(byte[] body, String etag, long changes, long events, LocalDate day, Instant at) {
    }
}
