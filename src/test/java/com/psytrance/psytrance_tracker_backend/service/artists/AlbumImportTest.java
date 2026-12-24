package com.psytrance.psytrance_tracker_backend.service.artists;

import org.junit.jupiter.api.Test;

import static org.assertj.core.api.Assertions.assertThat;

class AlbumImportTest {

    @Test
    void aVideoTitleLosesTheArtistAndTheOfficialTag() {
        assertThat(AlbumImport.trackTitle("Astrix - Deep Jungle Walk (Official Audio)")).isEqualTo("Deep Jungle Walk");
        assertThat(AlbumImport.trackTitle("Deep Jungle Walk")).isEqualTo("Deep Jungle Walk");
    }

    @Test
    void titlesMatchWithoutCaseAccentsOrPunctuation() {
        assertThat(AlbumImport.sameTitle("Böse!", "bose")).isTrue();
        assertThat(AlbumImport.sameTitle("Remember (Original Mix)", "Remember")).isTrue();
        assertThat(AlbumImport.sameTitle("Remember", "Forget")).isFalse();
        assertThat(AlbumImport.sameTitle("", "")).isFalse();
    }
}
