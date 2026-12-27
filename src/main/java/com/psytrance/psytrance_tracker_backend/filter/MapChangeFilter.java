package com.psytrance.psytrance_tracker_backend.filter;

import com.psytrance.psytrance_tracker_backend.service.map.MapAnswers;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;
import org.springframework.web.util.ContentCachingResponseWrapper;

import java.io.IOException;
import java.util.Set;
import java.util.regex.Pattern;

/**
 * Tells {@link MapAnswers} after every saved change that the galaxy's data may be different. In one place, so a new
 * way to edit something can't be forgotten; only what surely isn't on the galaxy is left out.
 */
@Component
public class MapChangeFilter extends OncePerRequestFilter {

    private static final Set<String> READS = Set.of("GET", "HEAD", "OPTIONS", "TRACE");
    // Everyday clicks of visitors: logins, favorites, follows, "I'm going", crews, reviews, messages, pictures
    private static final Pattern NOT_ON_THE_MAP = Pattern.compile("/api/(auth/.*|crews/.*|favorites/.*|reviews(/.*)?"
            + "|feedback|images|claims|page-requests|me/(follows/.*|label-follows|reminders|weekly-digest|buddy|push)"
            + "|events/[^/]+/(going|ticket-click))");

    private final MapAnswers mapAnswers;

    public MapChangeFilter(MapAnswers mapAnswers) {
        this.mapAnswers = mapAnswers;
    }

    @Override
    protected boolean shouldNotFilter(HttpServletRequest request) {
        return READS.contains(request.getMethod()) || !mayChangeTheMap(request.getRequestURI());
    }

    static boolean mayChangeTheMap(String path) {
        return !NOT_ON_THE_MAP.matcher(path).matches();
    }

    // The answer is held back until the map knows, or a quick reload right after saving could still get the old data
    @Override
    protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain chain)
            throws ServletException, IOException {
        ContentCachingResponseWrapper held = new ContentCachingResponseWrapper(response);
        try {
            chain.doFilter(request, held);
        } finally {
            if (held.getStatus() < 400) {
                mapAnswers.changed();
            }
            held.copyBodyToResponse();
        }
    }
}
