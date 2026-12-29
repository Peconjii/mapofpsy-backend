package com.psytrance.psytrance_tracker_backend.controller;

import com.psytrance.psytrance_tracker_backend.config.Admins;
import com.psytrance.psytrance_tracker_backend.service.site.AdminSummary;
import com.psytrance.psytrance_tracker_backend.service.site.SiteInsights;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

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

    /** What people use and which pages have an owner: counts. Admins only. */
    @GetMapping("/insights")
    public SiteInsights.Insights insights(Authentication authentication) {
        admins.requireAdmin(authentication);
        return siteInsights.insights();
    }

    /** Who is behind a count: going, eventFavorites, artistFollows or labelFollows; the rest of what people keep is private */
    @GetMapping("/insights/{what}")
    public List<SiteInsights.Kept> who(@PathVariable String what, Authentication authentication) {
        admins.requireAdmin(authentication);
        return siteInsights.who(what);
    }

    @GetMapping("/insights/buddies")
    public List<SiteInsights.Buddy> buddies(Authentication authentication) {
        admins.requireAdmin(authentication);
        return siteInsights.buddies();
    }

    /** {@code {feedback, events, artistRequests, total}} */
    @GetMapping("/waiting")
    public AdminSummary.Waiting waiting(Authentication authentication) {
        admins.requireEditor(authentication);
        return adminSummary.waiting();
    }
}
