package com.bank.bank_loan.repository;

import com.bank.bank_loan.entity.Customer;
import com.bank.bank_loan.entity.KycStatus;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface CustomerRepository extends JpaRepository<Customer, Integer> {
    Optional<Customer> findByEmail(String email);
    List<Customer> findByKycStatus(KycStatus kycStatus);
    List<Customer> findByNameContainingIgnoreCase(String name);

    long countByKycStatus(KycStatus kycStatus);

    @Query("""
        SELECT c FROM Customer c
        WHERE
        (
            :keyword IS NULL OR :keyword = '' OR
            LOWER(c.name) LIKE LOWER(CONCAT('%', :keyword, '%')) OR
            LOWER(c.email) LIKE LOWER(CONCAT('%', :keyword, '%')) OR
            LOWER(c.phone) LIKE LOWER(CONCAT('%', :keyword, '%'))
        )
        AND
        (
            :kycStatus IS NULL OR c.kycStatus = :kycStatus
        )
    """)
    Page<Customer> searchCustomers(@Param("keyword") String keyword,
                                   @Param("kycStatus") KycStatus kycStatus,
                                   Pageable pageable);

}
