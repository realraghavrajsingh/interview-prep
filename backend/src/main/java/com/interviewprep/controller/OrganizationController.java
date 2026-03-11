package com.interviewprep.controller;

import com.interviewprep.entity.OrgMember;
import com.interviewprep.entity.Organization;
import com.interviewprep.entity.User;
import com.interviewprep.security.SecurityUtils;
import com.interviewprep.service.OrganizationService;
import lombok.Data;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/organizations")
@RequiredArgsConstructor
public class OrganizationController {

    private final OrganizationService organizationService;

    @PostMapping
    public ResponseEntity<Map<String, Object>> createOrganization(@RequestBody CreateOrgRequest request) {
        User user = SecurityUtils.getCurrentUser();
        Organization org = organizationService.createOrg(user.getId(), request.getName(), request.getSlug());
        return ResponseEntity.ok(Map.of(
            "id", org.getId(),
            "name", org.getName(),
            "slug", org.getSlug()
        ));
    }

    @GetMapping("/my")
    public ResponseEntity<List<Map<String, Object>>> getMyOrganizations() {
        User user = SecurityUtils.getCurrentUser();
        List<OrgMember> memberships = organizationService.getUserOrganizations(user.getId());
        List<Map<String, Object>> result = memberships.stream().map(m -> Map.<String, Object>of(
            "orgId", m.getOrg().getId(),
            "orgName", m.getOrg().getName(),
            "orgSlug", m.getOrg().getSlug(),
            "role", m.getOrgRole().name(),
            "maxSeats", m.getOrg().getMaxSeats()
        )).toList();
        return ResponseEntity.ok(result);
    }

    @GetMapping("/{orgId}/members")
    public ResponseEntity<List<Map<String, Object>>> getMembers(@PathVariable Long orgId) {
        List<OrgMember> members = organizationService.getMembers(orgId);
        List<Map<String, Object>> result = members.stream().map(m -> Map.<String, Object>of(
            "userId", m.getUser().getId(),
            "userName", m.getUser().getName(),
            "userEmail", m.getUser().getEmail(),
            "role", m.getOrgRole().name(),
            "joinedAt", m.getJoinedAt().toString()
        )).toList();
        return ResponseEntity.ok(result);
    }

    @PostMapping("/{orgId}/members")
    public ResponseEntity<Map<String, Object>> addMember(@PathVariable Long orgId, @RequestBody AddMemberRequest request) {
        User user = SecurityUtils.getCurrentUser();
        OrgMember member = organizationService.addMember(orgId, request.getEmail(), user.getId());
        return ResponseEntity.ok(Map.of(
            "userId", member.getUser().getId(),
            "role", member.getOrgRole().name()
        ));
    }

    @DeleteMapping("/{orgId}/members/{userId}")
    public ResponseEntity<Void> removeMember(@PathVariable Long orgId, @PathVariable Long userId) {
        organizationService.removeMember(orgId, userId);
        return ResponseEntity.ok().build();
    }

    @Data
    static class CreateOrgRequest {
        private String name;
        private String slug;
    }

    @Data
    static class AddMemberRequest {
        private String email;
    }
}
