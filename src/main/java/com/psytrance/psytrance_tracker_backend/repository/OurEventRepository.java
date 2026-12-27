package com.psytrance.psytrance_tracker_backend.repository;

import com.psytrance.psytrance_tracker_backend.model.OurEvent;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface OurEventRepository extends JpaRepository<OurEvent, Long> {

    /** With the account loaded too: it is read after the query is over */
    @Override
    @EntityGraph(attributePaths = "submittedBy")
    Optional<OurEvent> findById(Long id);

    List<OurEvent> findByStatus(String status);

    /** With the account that sent each, for the admin list */
    @Query("select e from OurEvent e join fetch e.submittedBy where e.status = :status order by e.startsAt")
    List<OurEvent> findByStatusWithSubmitter(@Param("status") String status);

    @EntityGraph(attributePaths = "submittedBy")
    List<OurEvent> findBySubmittedByIdOrderByCreatedAtDesc(Long userId);

    long countBySubmittedByIdAndStatus(Long userId, String status);
}
