package com.bank.bank_loan.controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.boot.web.servlet.error.ErrorController;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import java.time.LocalDateTime;

@Controller
public class CustomErrorController implements ErrorController {

    @RequestMapping("/error")
    public String handleError(HttpServletRequest request, Model model) {

        Object statusCode = request.getAttribute(RequestDispatcher.ERROR_STATUS_CODE);
        Object errorMessage = request.getAttribute(RequestDispatcher.ERROR_MESSAGE);
        Object requestUri = request.getAttribute(RequestDispatcher.ERROR_REQUEST_URI);

        int status = 500;

        if (statusCode != null) {
            status = Integer.parseInt(statusCode.toString());
        }

        model.addAttribute("status", status);
        model.addAttribute("path", requestUri != null ? requestUri.toString() : request.getRequestURI());
        model.addAttribute("timestamp", LocalDateTime.now());

        if (status == 404) {
            model.addAttribute("error", "Page Not Found");
            model.addAttribute("message", "The page you are looking for does not exist.");
            return "error/404";
        }

        if (status == 403) {
            model.addAttribute("error", "Access Denied");
            model.addAttribute("message", "You do not have permission to access this page.");
            return "error/403";
        }

        if (status == 400) {
            model.addAttribute("error", "Bad Request");
            model.addAttribute("message", "The request could not be processed.");
            return "error/error";
        }

        model.addAttribute("error", "Internal Server Error");
        model.addAttribute("message",
                errorMessage != null && !errorMessage.toString().isBlank()
                        ? errorMessage.toString()
                        : "Something went wrong. Please try again later.");

        return "error/500";
    }
}