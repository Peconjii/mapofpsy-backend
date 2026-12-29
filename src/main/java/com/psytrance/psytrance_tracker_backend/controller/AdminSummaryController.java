package com.psytrance.psytrance_tracker_backend.controller;

import com.psytrance.psytrance_tracker_backend.config.Admins;
import com.psytrance.psytrance_tracker_backend.service.site.AdminSummary;
import com.psytrance.psytrance_tracker_backend.service.site.SiteInsights;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/** The admin dashboard, and the number of things waiting for an admin (shown next to "Admin" in the menu) */
@RestController
@RequestMapping("/api/admin")
public class AdminSummaryController {

    private final AdminSummary adminSummary;
    private final Admins admins;
    private final SiteInsights siteInsights;

    public AdminSummaryController(AdminSummary adminSummary, Admins admins, SiteInsights siteInsights) {
        this.adminSummary = adminSummary;
        this.admins = admins;
        this.siteInsights = siteInsights;
    }

    @GetMapping("/dashboard")
    public AdminSummary.Dashboard dashboard(Authentication authentication) {
        admins.requireEditor(authentication);
        return adminSummary.dashboard();
    }

    /** What people use and which pages have an owner: counts, never who keeps what. Admins only. */
    @GetMapping("/insights")
    public SiteInsights.Insights insights(Authentication authentication) {
        admins.requireAdmin(authentication);
        return siteInsights.insights();
    }

    /** {@code {feedback, events, artistRequests, total}} */
    @GetMapping("/waiting")
    public AdminSummary.Waiting waiting(Authentication authentication) {
        admins.requireEditor(authentication);
        return adminSummary.waiting();
    }
}
