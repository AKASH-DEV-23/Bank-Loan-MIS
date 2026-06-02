package com.bank.bank_loan.repository;

import com.bank.bank_loan.entity.Role;
import com.bank.bank_loan.entity.User;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface UserRepository extends JpaRepository<User, Integer> {
    Optional<User> findByUsername(String username);
    List<User> findByRole(Role role);
    boolean existsByUsername(String username);

    long countByRole(Role role);

    long countByRoleAndActive(Role role, boolean active);

    Page<User> findByRole(Role role, Pageable pageable);

    Page<User> findByRoleAndFullNameContainingIgnoreCaseOrRoleAndUsernameContainingIgnoreCaseOrRoleAndEmailContainingIgnoreCase(
            Role role1,
            String fullName,
            Role role2,
            String username,
            Role role3,
            String email,
            Pageable pageable
    );

}
