package com.tap.controller;

import java.io.IOException;
import java.util.List;

import com.tap.model.Order;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/confirmation")
public class ConfirmationController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
                request.getSession(false);

        if (session == null) {
            response.sendRedirect(
                    request.getContextPath() +
                    "/login.jsp"
            );
            return;
        }


        User loggedInUser =
                (User) session.getAttribute(
                        "LoggedInuser"
                );

        if (loggedInUser == null) {
            response.sendRedirect(
                    request.getContextPath() +
                    "/login.jsp"
            );
            return;
        }


        // Get newly created orders
        List<Order> newOrders =
                (List<Order>) session.getAttribute(
                        "newOrders"
                );


        if (newOrders == null || newOrders.isEmpty()) {

            response.sendRedirect(
                    request.getContextPath() +
                    "/orders"
            );

            return;
        }


        request.setAttribute(
                "orders",
                newOrders
        );


        request.getRequestDispatcher(
                "/confirmation.jsp"
        ).forward(request, response);
    }
}