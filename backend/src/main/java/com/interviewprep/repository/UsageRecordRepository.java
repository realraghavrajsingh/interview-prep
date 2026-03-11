package com.interviewprep.repository;

import com.interviewprep.entity.UsageRecord;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import java.time.LocalDate;
import java.util.Optional;

public interface UsageRecordRepository extends JpaRepository<UsageRecord, Long> {

    Optional<UsageRecord> findByUserIdAndUsageTypeAndUsageDate(
        Long userId, UsageRecord.UsageType usageType, LocalDate usageDate);

    @Query("SELECT COALESCE(SUM(u.count), 0) FROM UsageRecord u WHERE u.user.id = :userId AND u.usageType = :type AND u.usageDate = :date")
    int countUsageForDate(@Param("userId") Long userId, @Param("type") UsageRecord.UsageType type, @Param("date") LocalDate date);

    @Query("SELECT COALESCE(SUM(u.count), 0) FROM UsageRecord u WHERE u.user.id = :userId AND u.usageType = :type AND u.usageDate BETWEEN :start AND :end")
    int countUsageBetween(@Param("userId") Long userId, @Param("type") UsageRecord.UsageType type,
                          @Param("start") LocalDate start, @Param("end") LocalDate end);
}
