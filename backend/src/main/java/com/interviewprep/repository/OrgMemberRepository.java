package com.interviewprep.repository;

import com.interviewprep.entity.OrgMember;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;
import java.util.Optional;

public interface OrgMemberRepository extends JpaRepository<OrgMember, Long> {
    List<OrgMember> findByOrgId(Long orgId);
    List<OrgMember> findByUserId(Long userId);
    Optional<OrgMember> findByOrgIdAndUserId(Long orgId, Long userId);
    long countByOrgId(Long orgId);
}
