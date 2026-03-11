package com.interviewprep.service;

import com.interviewprep.entity.*;
import com.interviewprep.repository.*;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class OrganizationService {

    private final OrganizationRepository orgRepository;
    private final OrgMemberRepository memberRepository;
    private final UserRepository userRepository;

    @Transactional
    public Organization createOrg(Long ownerId, String name, String slug) {
        if (orgRepository.existsBySlug(slug)) {
            throw new IllegalArgumentException("Organization slug already taken");
        }

        User owner = userRepository.findById(ownerId)
            .orElseThrow(() -> new IllegalArgumentException("User not found"));

        Organization org = Organization.builder()
            .name(name)
            .slug(slug.toLowerCase().replaceAll("[^a-z0-9-]", "-"))
            .owner(owner)
            .build();
        org = orgRepository.save(org);

        OrgMember ownerMember = OrgMember.builder()
            .org(org)
            .user(owner)
            .orgRole(OrgMember.OrgRole.OWNER)
            .build();
        memberRepository.save(ownerMember);

        return org;
    }

    @Transactional
    public OrgMember addMember(Long orgId, String email, Long invitedById) {
        Organization org = orgRepository.findById(orgId)
            .orElseThrow(() -> new IllegalArgumentException("Organization not found"));

        long currentMembers = memberRepository.countByOrgId(orgId);
        if (currentMembers >= org.getMaxSeats()) {
            throw new IllegalArgumentException("Organization has reached maximum seats");
        }

        User user = userRepository.findByEmail(email)
            .orElseThrow(() -> new IllegalArgumentException("User not found with email: " + email));

        if (memberRepository.findByOrgIdAndUserId(orgId, user.getId()).isPresent()) {
            throw new IllegalArgumentException("User is already a member");
        }

        OrgMember member = OrgMember.builder()
            .org(org)
            .user(user)
            .orgRole(OrgMember.OrgRole.MEMBER)
            .build();
        return memberRepository.save(member);
    }

    @Transactional(readOnly = true)
    public List<OrgMember> getMembers(Long orgId) {
        return memberRepository.findByOrgId(orgId);
    }

    @Transactional(readOnly = true)
    public List<OrgMember> getUserOrganizations(Long userId) {
        return memberRepository.findByUserId(userId);
    }

    @Transactional
    public void removeMember(Long orgId, Long userId) {
        OrgMember member = memberRepository.findByOrgIdAndUserId(orgId, userId)
            .orElseThrow(() -> new IllegalArgumentException("Member not found"));
        if (member.getOrgRole() == OrgMember.OrgRole.OWNER) {
            throw new IllegalArgumentException("Cannot remove the organization owner");
        }
        memberRepository.delete(member);
    }
}
