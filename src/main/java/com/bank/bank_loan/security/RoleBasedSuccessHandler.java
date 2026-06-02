package com.bank.bank_loan.security;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.web.authentication.AuthenticationSuccessHandler;

import java.io.IOException;

public class RoleBasedSuccessHandler implements AuthenticationSuccessHandler {

    @Override
    public void onAuthenticationSuccess(HttpServletRequest request,
                                        HttpServletResponse response,
                                        Authentication authentication) throws IOException {
        String role = authentication.getAuthorities().stream()
                .map(GrantedAuthority::getAuthority)
                .findFirst()
                .orElse("ROLE_CUSTOMER");

        switch (role) {
            case "ROLE_ADMIN"    -> response.sendRedirect(request.getContextPath() + "/admin/dashboard");
            case "ROLE_EMPLOYEE" -> response.sendRedirect(request.getContextPath() + "/employee/dashboard");
            case "ROLE_CUSTOMER" -> response.sendRedirect(request.getContextPath() + "/my-loans/dashboard");
            default              -> response.sendRedirect(request.getContextPath() + "/login");
        }
    }
}
