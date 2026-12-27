package com.psytrance.psytrance_tracker_backend.repository;

import com.psytrance.psytrance_tracker_backend.model.OrganizerOwner;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface OrganizerOwnerRepository extends JpaRepository<OrganizerOwner, String> {

    /** With the account loaded too: it is read after the query is over */
    @Override
    @EntityGraph(attributePaths = "user")
    Optional<OrganizerOwner> findById(String id);

    List<OrganizerOwner> findByUserId(Long userId);
}
