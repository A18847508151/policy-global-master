package com.example.policy.repository;

import com.example.policy.entity.PolicyData;
import com.example.policy.entity.PolicyOrg;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface PolicyOrgRepository extends JpaRepository<PolicyOrg, Long> {
    Optional<PolicyOrg> findByOrgName(String orgName);
    Optional<PolicyOrg> findByOrgNameIgnoreCase(String orgName);

    @Query("SELECT pd.org FROM PolicyData pd ")
    List<PolicyOrg> findsomeOrg();


    //根据机构的ids查询政策数据
    @Query("SELECT p FROM PolicyData p LEFT JOIN FETCH p.org WHERE p.org.id IN :orgIds")
    List<PolicyData> findPolicyDataByOrgIds(@Param("orgIds") List<Long> orgIds);

    @Query("""
        SELECT p, COALESCE(AVG(r.rating), 0) as avgRating 
        FROM PolicyData p 
        LEFT JOIN Rating r ON p.id = r.policyId 
        LEFT JOIN FETCH p.org 
        WHERE p.org.id IN :orgIds 
        GROUP BY p.id, p.zhTitle, p.originalTitle, p.summary, p.publishDate, 
                 p.sourceUrl, p.pdfUrl, p.clicks, p.org, p.createdAt, p.updatedAt 
        ORDER BY avgRating DESC NULLS LAST, p.publishDate DESC
    """)
    List<Object[]> findPolicyDataWithRatingByOrgIds(@Param("orgIds") List<Long> orgIds);

}
