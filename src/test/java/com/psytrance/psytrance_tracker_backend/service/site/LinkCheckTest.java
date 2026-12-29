package com.psytrance.psytrance_tracker_backend.service.site;

import com.psytrance.psytrance_tracker_backend.integration.IntegrationTest;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.simple.JdbcClient;

import static org.assertj.core.api.Assertions.assertThat;

class LinkCheckTest extends IntegrationTest {

    @Autowired
    private LinkCheck linkCheck;

    @Autowired
    private JdbcClient jdbc;

    @Test
    void saysWhatIsGoneAndWhatToOpenByHand() {
        assertThat(LinkCheck.answerOf(200)).isNull();
        assertThat(LinkCheck.answerOf(404).gone()).isTrue();
        assertThat(LinkCheck.answerOf(410).gone()).isTrue();
        assertThat(LinkCheck.answerOf(403).gone()).isFalse();
        assertThat(LinkCheck.answerOf(503).gone()).isFalse();
    }

    @Test
    void neverAsksItsOwnNetwork() throws Exception {
        for (String host : new String[]{"localhost", "127.0.0.1", "10.0.0.5", "192.168.1.1", "172.16.0.1", "169.254.169.254", "100.64.0.1", "0.0.0.0", "::1", "fd00::1"}) {
            assertThat(LinkCheck.isPublic(host)).as(host).isFalse();
        }
        assertThat(LinkCheck.isPublic("8.8.8.8")).isTrue();
    }

    @Test
    void asksEachLinkOnceAndListsWhereItIsUsed() {
        jdbc.sql("delete from festival_profiles where festival_id = 'boom'").update();
        jdbc.sql("""
                insert into festival_profiles (festival_id, website_url, gallery_url, updated_at)
                values ('boom', 'https://gone.example/', 'https://www.instagram.com/boom', now())
                """).update();
        java.util.Set<String> asked = java.util.concurrent.ConcurrentHashMap.newKeySet();
        LinkCheck.Result result = linkCheck.check(url -> {
            assertThat(asked.add(url)).as(url).isTrue();
            return url.equals("https://gone.example/") ? new LinkCheck.Answer(true, "page not found (404)") : null;
        });
        assertThat(result.checked()).isEqualTo(asked.size()).isPositive();
        assertThat(asked).noneMatch(url -> url.contains("instagram.com") || url.contains("facebook.com"));
        assertThat(result.problems()).singleElement().satisfies(p -> {
            assertThat(p.gone()).isTrue();
            assertThat(p.usedAt()).anyMatch(link -> link.page().equals("/festivals/boom") && link.what().equals("Website"));
        });
        assertThat(result.skipped()).isPositive();
        assertThat(linkCheck.last()).isEqualTo(result);
        jdbc.sql("delete from festival_profiles where festival_id = 'boom'").update();
    }
}
