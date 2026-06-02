//package com.bank.bank_loan.config;
//
//import com.bank.bank_loan.entity.*;
//import com.bank.bank_loan.repository.CustomerRepository;
//import com.bank.bank_loan.repository.LoanProductRepository;
//import com.bank.bank_loan.repository.UserRepository;
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.boot.CommandLineRunner;
//import org.springframework.security.crypto.password.PasswordEncoder;
//import org.springframework.stereotype.Component;
//
//import java.math.BigDecimal;
//
//@Component
//public class DataSeeder implements CommandLineRunner {
//
//    @Autowired private UserRepository userRepository;
//    @Autowired private CustomerRepository customerRepository;
//    @Autowired private LoanProductRepository loanProductRepository;
//    @Autowired private PasswordEncoder passwordEncoder;
//
//    @Override
//    public void run(String... args) {
//
//        if (!userRepository.existsByUsername("admin")) {
//            User admin = new User("admin", passwordEncoder.encode("admin123"),
//                    "System Administrator", "admin@bankloan.com", Role.ADMIN);
//            userRepository.save(admin);
//            System.out.println("✅ Admin created  → admin / admin123");
//        }
//
//        if (!userRepository.existsByUsername("emp01")) {
//            User emp = new User("emp01", passwordEncoder.encode("emp123"),
//                    "Ravi Kumar", "ravi.kumar@bankloan.com", Role.EMPLOYEE);
//            userRepository.save(emp);
//            System.out.println("✅ Employee created → emp01 / emp123");
//        }
//
//        if (!userRepository.existsByUsername("emp02")) {
//            User emp2 = new User("emp02", passwordEncoder.encode("emp123"),
//                    "Priya Sharma", "priya.sharma@bankloan.com", Role.EMPLOYEE);
//            userRepository.save(emp2);
//            System.out.println("✅ Employee created → emp02 / emp123");
//        }
//
//        if (!userRepository.existsByUsername("customer01")) {
//            Customer customer = new Customer("Amit Patel", "amit.patel@example.com",
//                    "9876543210", "123 MG Road, Bangalore", KycStatus.VERIFIED);
//            customer = customerRepository.save(customer);
//            User custUser = new User("customer01", passwordEncoder.encode("cust123"),
//                    "Amit Patel", "amit.patel@example.com", Role.CUSTOMER);
//            custUser.setCustomer(customer);
//            userRepository.save(custUser);
//            System.out.println("✅ Customer created → customer01 / cust123");
//        }
//
//        // ─── SAMPLE LOAN PRODUCTS ───
//        if (loanProductRepository.count() == 0) {
//            loanProductRepository.save(new LoanProduct("Personal Loan",
//                    new BigDecimal("12.50"), new BigDecimal("50000"),
//                    new BigDecimal("500000"), 60));
//
//            loanProductRepository.save(new LoanProduct("Home Loan",
//                    new BigDecimal("8.75"), new BigDecimal("500000"),
//                    new BigDecimal("10000000"), 240));
//
//            loanProductRepository.save(new LoanProduct("Vehicle Loan",
//                    new BigDecimal("10.00"), new BigDecimal("100000"),
//                    new BigDecimal("2000000"), 84));
//
//            loanProductRepository.save(new LoanProduct("Education Loan",
//                    new BigDecimal("9.50"), new BigDecimal("100000"),
//                    new BigDecimal("3000000"), 120));
//
//            System.out.println("✅ Sample loan products seeded.");
//        }
//    }
//}
