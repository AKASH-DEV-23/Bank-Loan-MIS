package com.bank.bank_loan.service;

import com.bank.bank_loan.entity.Customer;
import com.bank.bank_loan.entity.KycStatus;
import com.bank.bank_loan.repository.CustomerRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class CustomerService {

    @Autowired
    private CustomerRepository customerRepository;

    /*
     * Existing method.
     * Keep this if other pages still use it.
     * For customer list page, use getCustomersPage() instead.
     */
    public List<Customer> getAllCustomers() {
        return customerRepository.findAll();
    }

    public Optional<Customer> getCustomerById(Integer id) {
        return customerRepository.findById(id);
    }

    public Customer saveCustomer(Customer customer) {
        return customerRepository.save(customer);
    }

    public Customer updateCustomer(Integer id, Customer updated) {
        Customer existing = customerRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Customer not found with id: " + id));

        existing.setName(updated.getName());
        existing.setEmail(updated.getEmail());
        existing.setPhone(updated.getPhone());
        existing.setAddress(updated.getAddress());
        existing.setKycStatus(updated.getKycStatus());

        return customerRepository.save(existing);
    }

    public void deleteCustomer(Integer id) {
        customerRepository.deleteById(id);
    }

    public void updateKycStatus(Integer id, KycStatus status) {
        Customer customer = customerRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Customer not found with id: " + id));

        customer.setKycStatus(status);
        customerRepository.save(customer);
    }

    public List<Customer> searchCustomers(String name) {
        return customerRepository.findByNameContainingIgnoreCase(name);
    }

    /*
     * New method for server-side pagination, search, and KYC filter.
     * This is the recommended method for customer/list.jsp.
     */
    public Page<Customer> getCustomersPage(String keyword, KycStatus kycStatus, Pageable pageable) {
        String searchKeyword = keyword == null ? "" : keyword.trim();

        return customerRepository.searchCustomers(searchKeyword, kycStatus, pageable);
    }

    /*
     * Count all customers.
     * Used for dashboard/stat cards.
     */
    public long countCustomers() {
        return customerRepository.count();
    }

    /*
     * Count customers by KYC status.
     * Used for verified/pending/rejected customer stat cards.
     */
    public long countCustomersByKycStatus(KycStatus kycStatus) {
        return customerRepository.countByKycStatus(kycStatus);
    }

    /*
     * Optional helper methods.
     * These are useful if you want cleaner controller code.
     */
    public long countVerifiedCustomers() {
        return customerRepository.countByKycStatus(KycStatus.VERIFIED);
    }

    public long countPendingCustomers() {
        return customerRepository.countByKycStatus(KycStatus.PENDING);
    }

}