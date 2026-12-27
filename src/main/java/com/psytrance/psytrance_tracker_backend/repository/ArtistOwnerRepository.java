package com.psytrance.psytrance_tracker_backend.repository;

import com.psytrance.psytrance_tracker_backend.model.ArtistOwner;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface ArtistOwnerRepository extends JpaRepository<ArtistOwner, String> {

    /** With the account loaded too: it is read after the query is over */
    @Override
    @EntityGraph(attributePaths = "user")
    Optional<ArtistOwner> findById(String id);

    List<ArtistOwner> findByUserId(Long userId);
}
