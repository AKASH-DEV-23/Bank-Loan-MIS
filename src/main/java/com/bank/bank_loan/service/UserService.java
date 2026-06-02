package com.bank.bank_loan.service;

import com.bank.bank_loan.entity.Customer;
import com.bank.bank_loan.entity.Role;
import com.bank.bank_loan.entity.User;
import com.bank.bank_loan.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class UserService {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private PasswordEncoder passwordEncoder;

    public List<User> getAllEmployees() {
        return userRepository.findByRole(Role.EMPLOYEE);
    }


    public Page<User> getEmployeesPage(String keyword, Pageable pageable) {
        if (keyword == null || keyword.trim().isEmpty()) {
            return userRepository.findByRole(Role.EMPLOYEE, pageable);
        }

        String searchKeyword = keyword.trim();

        return userRepository
                .findByRoleAndFullNameContainingIgnoreCaseOrRoleAndUsernameContainingIgnoreCaseOrRoleAndEmailContainingIgnoreCase(
                        Role.EMPLOYEE,
                        searchKeyword,
                        Role.EMPLOYEE,
                        searchKeyword,
                        Role.EMPLOYEE,
                        searchKeyword,
                        pageable
                );
    }


    public List<User> getAllCustomerUsers() {
        return userRepository.findByRole(Role.CUSTOMER);
    }

    public Optional<User> getUserById(Integer id) {
        return userRepository.findById(id);
    }

    public Optional<User> getUserByUsername(String username) {
        return userRepository.findByUsername(username);
    }

    public User createEmployee(User user) {
        user.setRole(Role.EMPLOYEE);
        user.setPassword(passwordEncoder.encode(user.getPassword()));
        return userRepository.save(user);
    }

    public User createCustomerUser(User user, Customer customer) {
        user.setRole(Role.CUSTOMER);
        user.setPassword(passwordEncoder.encode(user.getPassword()));
        user.setCustomer(customer);
        return userRepository.save(user);
    }

    public User updateEmployee(Integer id, User updated) {
        User existing = userRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("User not found: " + id));
        existing.setFullName(updated.getFullName());
        existing.setEmail(updated.getEmail());
        existing.setActive(updated.isActive());
        // Update password only if provided
        if (updated.getPassword() != null && !updated.getPassword().isBlank()) {
            existing.setPassword(passwordEncoder.encode(updated.getPassword()));
        }
        return userRepository.save(existing);
    }

    public void toggleUserStatus(Integer id) {
        User user = userRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("User not found: " + id));
        user.setActive(!user.isActive());
        userRepository.save(user);
    }

    public void deleteUser(Integer id) {
        userRepository.deleteById(id);
    }

    public boolean usernameExists(String username) {
        return userRepository.existsByUsername(username);
    }

    public User registerCustomer(User user, Customer customer) {
        user.setRole(Role.CUSTOMER);
        user.setPassword(passwordEncoder.encode(user.getPassword()));
        user.setCustomer(customer);
        user.setActive(true);
        return userRepository.save(user);
    }

    public long countEmployees() {
        return userRepository.countByRole(Role.EMPLOYEE);
    }

    public long countActiveEmployees() {
        return userRepository.countByRoleAndActive(Role.EMPLOYEE, true);
    }

    public long countInactiveEmployees() {
        return userRepository.countByRoleAndActive(Role.EMPLOYEE, false);
    }
}
