package com.bank.bank_loan.config;

import com.bank.bank_loan.entity.*;
import com.bank.bank_loan.repository.UserRepository;
import com.bank.bank_loan.repository.CustomerRepository;
import com.bank.bank_loan.repository.LoanApplicationRepository;
import com.bank.bank_loan.repository.LoanProductRepository;
import com.bank.bank_loan.repository.RepaymentRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;

@Component
public class DataSeeder implements CommandLineRunner {

    private final UserRepository userRepository;
    private final CustomerRepository customerRepository;
    private final LoanProductRepository loanProductRepository;
    private final LoanApplicationRepository loanApplicationRepository;
    private final RepaymentRepository repaymentRepository;
    private final PasswordEncoder passwordEncoder;

    public DataSeeder(
            UserRepository userRepository,
            CustomerRepository customerRepository,
            LoanProductRepository loanProductRepository,
            LoanApplicationRepository loanApplicationRepository,
            RepaymentRepository repaymentRepository,
            PasswordEncoder passwordEncoder
    ) {
        this.userRepository = userRepository;
        this.customerRepository = customerRepository;
        this.loanProductRepository = loanProductRepository;
        this.loanApplicationRepository = loanApplicationRepository;
        this.repaymentRepository = repaymentRepository;
        this.passwordEncoder = passwordEncoder;
    }

    @Override
    @Transactional
    public void run(String... args) {
        createAdmin();
        createEmployees();
        createCustomersWithLogin();
        createLoanProducts();
        createLoanApplicationsAndRepayments();

        System.out.println("Sample data inserted successfully into Neon DB.");
    }

    // =========================================================
    // Admin
    // =========================================================

    private void createAdmin() {
        if (!userRepository.existsByUsername("admin")) {
            User admin = new User();

            admin.setActive(true);
            admin.setEmail("admin@loanapp.com");
            admin.setFullName("Arvind Menon - System Administrator");
            admin.setUsername("admin");
            admin.setPassword(passwordEncoder.encode("admin123"));
            admin.setRole(Role.ADMIN);
            admin.setCustomer(null);

            userRepository.save(admin);
        }
    }

    // =========================================================
    // Employees
    // =========================================================

    private void createEmployees() {
        createEmployee("Rajesh Kumar", "rajesh.kumar@loanapp.com", "rajesh", "Loan Manager");
        createEmployee("Anita Sharma", "anita.sharma@loanapp.com", "anita", "Credit Analyst");
        createEmployee("Vignesh Raman", "vignesh.raman@loanapp.com", "vignesh", "KYC Verification Officer");
        createEmployee("Meera Nair", "meera.operations@loanapp.com", "meera", "Operations Executive");
        createEmployee("Sathish Reddy", "sathish.reddy@loanapp.com", "sathish", "Collections Officer");
        createEmployee("Farhan Ali", "farhan.ali@loanapp.com", "farhan", "Risk Assessment Officer");
        createEmployee("Lakshmi Priya", "lakshmi.priya@loanapp.com", "lakshmi", "Customer Support Executive");
        createEmployee("Naveen Joseph", "naveen.joseph@loanapp.com", "naveen", "Loan Sales Executive");
        createEmployee("Deepa Krishnan", "deepa.krishnan@loanapp.com", "deepa", "Loan Approval Officer");
        createEmployee("Karthik Narayanan", "karthik.narayanan@loanapp.com", "karthik", "Accounts Officer");
    }

    private void createEmployee(
            String fullName,
            String email,
            String username,
            String designation
    ) {
        if (!userRepository.existsByUsername(username)) {
            User employee = new User();

            employee.setActive(true);
            employee.setEmail(email);
            employee.setFullName(fullName + " - " + designation);
            employee.setUsername(username);
            employee.setPassword(passwordEncoder.encode("employee123"));
            employee.setRole(Role.EMPLOYEE);
            employee.setCustomer(null);

            userRepository.save(employee);
        }
    }

    // =========================================================
    // Customers and Customer Login Users
    // =========================================================

    private void createCustomersWithLogin() {
        createCustomerAndUser("Arun Kumar", "arun.kumar@example.com", "9876543201", "12, Anna Nagar, Chennai, Tamil Nadu", KycStatus.VERIFIED, "arun_kumar");
        createCustomerAndUser("Priya Sharma", "priya.sharma@example.com", "9876543202", "45, T Nagar, Chennai, Tamil Nadu", KycStatus.PENDING, "priya_sharma");
        createCustomerAndUser("Ravi Rajan", "ravi.rajan@example.com", "9876543203", "78, Velachery, Chennai, Tamil Nadu", KycStatus.VERIFIED, "ravi_rajan");
        createCustomerAndUser("Meena Devi", "meena.devi@example.com", "9876543204", "22, Adyar, Chennai, Tamil Nadu", KycStatus.VERIFIED, "meena_devi");
        createCustomerAndUser("Suresh Babu", "suresh.babu@example.com", "9876543205", "9, Tambaram, Chennai, Tamil Nadu", KycStatus.PENDING, "suresh_babu");

        createCustomerAndUser("Kavya Nair", "kavya.nair@example.com", "9876543206", "31, Guindy, Chennai, Tamil Nadu", KycStatus.VERIFIED, "kavya_nair");
        createCustomerAndUser("Vikram Singh", "vikram.singh@example.com", "9876543207", "66, Porur, Chennai, Tamil Nadu", KycStatus.PENDING, "vikram_singh");
        createCustomerAndUser("Anjali Rao", "anjali.rao@example.com", "9876543208", "19, Chromepet, Chennai, Tamil Nadu", KycStatus.VERIFIED, "anjali_rao");
        createCustomerAndUser("Manoj Krishnan", "manoj.krishnan@example.com", "9876543209", "41, Mylapore, Chennai, Tamil Nadu", KycStatus.VERIFIED, "manoj_krishnan");
        createCustomerAndUser("Divya Lakshmi", "divya.lakshmi@example.com", "9876543210", "53, Nungambakkam, Chennai, Tamil Nadu", KycStatus.PENDING, "divya_lakshmi");

        createCustomerAndUser("Karthik Rajan", "karthik.rajan@example.com", "9876543211", "11, Perungudi, Chennai, Tamil Nadu", KycStatus.VERIFIED, "karthik_rajan");
        createCustomerAndUser("Sneha Iyer", "sneha.iyer@example.com", "9876543212", "27, Besant Nagar, Chennai, Tamil Nadu", KycStatus.VERIFIED, "sneha_iyer");
        createCustomerAndUser("Rahul Menon", "rahul.menon@example.com", "9876543213", "72, OMR, Chennai, Tamil Nadu", KycStatus.PENDING, "rahul_menon");
        createCustomerAndUser("Pooja Krishnan", "pooja.krishnan@example.com", "9876543214", "88, Sholinganallur, Chennai, Tamil Nadu", KycStatus.VERIFIED, "pooja_krishnan");
        createCustomerAndUser("Naveen Joseph", "naveen.joseph.customer@example.com", "9876543215", "36, Medavakkam, Chennai, Tamil Nadu", KycStatus.PENDING, "naveen_joseph_customer");

        createCustomerAndUser("Aishwarya Das", "aishwarya.das@example.com", "9876543216", "29, Pallavaram, Chennai, Tamil Nadu", KycStatus.VERIFIED, "aishwarya_das");
        createCustomerAndUser("Harish Reddy", "harish.reddy@example.com", "9876543217", "63, Kodambakkam, Chennai, Tamil Nadu", KycStatus.VERIFIED, "harish_reddy");
        createCustomerAndUser("Swathi Prasad", "swathi.prasad@example.com", "9876543218", "14, Ashok Nagar, Chennai, Tamil Nadu", KycStatus.PENDING, "swathi_prasad");
        createCustomerAndUser("Bala Murugan", "bala.murugan@example.com", "9876543219", "7, Saidapet, Chennai, Tamil Nadu", KycStatus.VERIFIED, "bala_murugan");
        createCustomerAndUser("Neha Thomas", "neha.thomas@example.com", "9876543220", "95, Egmore, Chennai, Tamil Nadu", KycStatus.VERIFIED, "neha_thomas");
    }

    private void createCustomerAndUser(
            String name,
            String email,
            String phone,
            String address,
            KycStatus kycStatus,
            String username
    ) {
        if (userRepository.existsByUsername(username)) {
            return;
        }

        Customer customer = customerRepository.findByEmail(email)
                .orElseGet(() -> {
                    Customer newCustomer = new Customer();

                    newCustomer.setName(name);
                    newCustomer.setEmail(email);
                    newCustomer.setPhone(phone);
                    newCustomer.setAddress(address);
                    newCustomer.setKycStatus(kycStatus);

                    return customerRepository.save(newCustomer);
                });

        User user = new User();

        user.setActive(true);
        user.setEmail(email);
        user.setFullName(name);
        user.setUsername(username);
        user.setPassword(passwordEncoder.encode("customer123"));
        user.setRole(Role.CUSTOMER);
        user.setCustomer(customer);

        userRepository.save(user);
    }

    // =========================================================
    // Loan Products
    // =========================================================

    private void createLoanProducts() {
        createLoanProduct("Smart Personal Loan", "50000.00", "500000.00", "10.50", 36);
        createLoanProduct("Dream Home Loan", "200000.00", "5000000.00", "8.25", 180);
        createLoanProduct("Auto Drive Vehicle Loan", "30000.00", "1500000.00", "9.75", 60);
        createLoanProduct("Future Scholar Education Loan", "50000.00", "2500000.00", "7.50", 120);
        createLoanProduct("Business Growth Loan", "100000.00", "3000000.00", "11.25", 84);
        createLoanProduct("Instant Gold Loan", "10000.00", "1000000.00", "12.00", 24);
        createLoanProduct("Green Agriculture Loan", "25000.00", "1200000.00", "6.75", 72);
        createLoanProduct("Care Medical Loan", "20000.00", "800000.00", "9.25", 48);
        createLoanProduct("Holiday Travel Loan", "15000.00", "400000.00", "13.50", 36);
        createLoanProduct("Easy Two Wheeler Loan", "10000.00", "250000.00", "10.00", 36);
    }

    private void createLoanProduct(
            String productName,
            String minAmount,
            String maxAmount,
            String interestRate,
            int tenure
    ) {
        if (!loanProductRepository.existsByProductName(productName)) {
            LoanProduct product = new LoanProduct();

            product.setProductName(productName);
            product.setMinAmount(new BigDecimal(minAmount));
            product.setMaxAmount(new BigDecimal(maxAmount));
            product.setInterestRate(new BigDecimal(interestRate));
            product.setTenure(tenure);

            loanProductRepository.save(product);
        }
    }

    // =========================================================
    // Loan Applications and Repayments
    // =========================================================

    private void createLoanApplicationsAndRepayments() {
        if (loanApplicationRepository.count() > 0) {
            return;
        }

        List<Customer> customers = customerRepository.findAll();
        List<LoanProduct> products = loanProductRepository.findAll();

        if (customers.isEmpty() || products.isEmpty()) {
            return;
        }

        int totalApplications = Math.min(15, customers.size());

        for (int i = 0; i < totalApplications; i++) {
            Customer customer = customers.get(i);
            LoanProduct product = products.get(i % products.size());

            LoanApplication application = new LoanApplication();

            application.setApplicationDate(LocalDate.now().minusDays(i));
            application.setCustomer(customer);
            application.setLoanProduct(product);

            BigDecimal amount = product.getMinAmount().add(new BigDecimal("50000.00"));

            if (amount.compareTo(product.getMaxAmount()) > 0) {
                amount = product.getMinAmount();
            }

            application.setLoanAmount(amount);

            if (i % 3 == 0) {
                application.setApprovalStatus(ApprovalStatus.APPROVED);
            } else if (i % 3 == 1) {
                application.setApprovalStatus(ApprovalStatus.PENDING);
            } else {
                application.setApprovalStatus(ApprovalStatus.REJECTED);
            }

            LoanApplication savedApplication = loanApplicationRepository.save(application);

            if (savedApplication.getApprovalStatus() == ApprovalStatus.APPROVED) {
                createRepaymentsForApplication(savedApplication, i);
            }
        }
    }

    private void createRepaymentsForApplication(LoanApplication application, int index) {
        for (int i = 1; i <= 3; i++) {
            Repayment repayment = new Repayment();

            repayment.setApplication(application);
            repayment.setAmountDue(new BigDecimal("5000.00").add(new BigDecimal(index * 250L)));
            repayment.setDueDate(LocalDate.now().plusMonths(i));

            if (i == 1) {
                repayment.setPaymentStatus(PaymentStatus.COMPLETED);
                repayment.setPaymentDate(LocalDate.now().minusDays(2));
            } else {
                repayment.setPaymentStatus(PaymentStatus.PENDING);
                repayment.setPaymentDate(null);
            }

            repaymentRepository.save(repayment);
        }
    }
}