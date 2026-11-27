package com.tap.controller;

import java.io.IOException;
import java.util.List;

import com.tap.DaoImpl.OrderDaoImpl;
import com.tap.DaoImpl.RestaurantDaoImpl;
import com.tap.model.Order;
import com.tap.model.Restaurant;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/adminOrders")
public class AdminOrderController extends HttpServlet {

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

        /*
         * Check admin role
         */
        if (!"admin".equalsIgnoreCase(
                loggedInUser.getRole())) {

            response.sendRedirect(
                    request.getContextPath() +
                    "/restaurant"
            );

            return;
        }

        OrderDaoImpl orderDao =
                new OrderDaoImpl();

        List<Order> orders =
                orderDao.getAllOrders();

        RestaurantDaoImpl restaurantDao =
                new RestaurantDaoImpl();

        request.setAttribute(
                "orders",
                orders
        );

        request.setAttribute(
                "restaurantDao",
                restaurantDao
        );

        request.getRequestDispatcher(
                "/adminOrders.jsp"
        ).forward(request, response);
    }


    @Override
    protected void doPost(HttpServletRequest request,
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

        if (loggedInUser == null ||
            !"admin".equalsIgnoreCase(
                    loggedInUser.getRole())) {

            response.sendRedirect(
                    request.getContextPath() +
                    "/restaurant"
            );

            return;
        }


        String orderIdParameter =
                request.getParameter("orderId");

        String status =
                request.getParameter("status");


        if (orderIdParameter == null ||
            status == null) {

            response.sendRedirect(
                    request.getContextPath() +
                    "/adminOrders"
            );

            return;
        }


        try {

            int orderId =
                    Integer.parseInt(
                            orderIdParameter
                    );

            /*
             * Allowed statuses
             */
            if (!status.equals("Preparing") &&
                !status.equals("Out for Delivery") &&
                !status.equals("Delivered")) {

                response.sendRedirect(
                        request.getContextPath() +
                        "/adminOrders"
                );

                return;
            }


            OrderDaoImpl orderDao =
                    new OrderDaoImpl();

            Order order =
                    orderDao.getOrder(orderId);


            if (order != null) {

                order.setStatus(status);

                orderDao.updateOrder(order);
            }


        } catch (NumberFormatException e) {

            e.printStackTrace();
        }


        response.sendRedirect(
                request.getContextPath() +
                "/adminOrders"
        );
    }
}