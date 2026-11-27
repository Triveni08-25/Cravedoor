package com.tap.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/payment")
public class PaymentController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
                request.getSession(false);

        if (session == null ||
            session.getAttribute("LoggedInuser") == null) {

            response.sendRedirect(
                    request.getContextPath() +
                    "/login.jsp"
            );

            return;
        }

        response.sendRedirect(
                request.getContextPath() +
                "/payment.jsp"
        );
    }


    @Override
    protected void doPost(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
                request.getSession(false);

        if (session == null ||
            session.getAttribute("LoggedInuser") == null) {

            response.sendRedirect(
                    request.getContextPath() +
                    "/login.jsp"
            );

            return;
        }


        String upiId =
                request.getParameter("upiId");


        if (upiId == null ||
            upiId.trim().isEmpty()) {

            response.sendRedirect(
                    request.getContextPath() +
                    "/payment.jsp"
            );

            return;
        }


        /*
         * Simulate successful payment
         */
        session.setAttribute(
                "paymentStatus",
                "Payment Successful"
        );


        session.setAttribute(
                "paymentMode",
                "Online Payment"
        );


        /*
         * Go directly to CheckoutController
         * to create the order.
         */
        response.sendRedirect(
                request.getContextPath() +
                "/checkout?action=completeOnlinePayment"
        );
    }
}