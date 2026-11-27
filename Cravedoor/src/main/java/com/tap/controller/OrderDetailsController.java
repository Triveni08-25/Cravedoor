package com.tap.controller;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.tap.DaoImpl.MenuDaoImpl;
import com.tap.DaoImpl.OrderDaoImpl;
import com.tap.DaoImpl.OrderItemDaoImpl;
import com.tap.DaoImpl.RestaurantDaoImpl;
import com.tap.model.Menu;
import com.tap.model.Order;
import com.tap.model.OrderItem;
import com.tap.model.Restaurant;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/orderDetails")
public class OrderDetailsController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // Get existing session
        HttpSession session =
                request.getSession(false);

        // If session does not exist
        if (session == null) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.jsp"
            );

            return;
        }

        // Get logged-in user
        User loggedInUser =
                (User) session.getAttribute(
                        "LoggedInuser"
                );

        // If user is not logged in
        if (loggedInUser == null) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.jsp"
            );

            return;
        }

        // Get orderId from URL
        String orderIdParameter =
                request.getParameter("orderId");

        // Check orderId
        if (orderIdParameter == null ||
            orderIdParameter.isEmpty()) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/orders"
            );

            return;
        }

        int orderId;

        try {

            orderId =
                    Integer.parseInt(orderIdParameter);

        } catch (NumberFormatException e) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/orders"
            );

            return;
        }

        // Get order
        OrderDaoImpl orderDao =
                new OrderDaoImpl();

        Order order =
                orderDao.getOrder(orderId);

        // Check order and user
        if (order == null ||
            order.getUserId()
            != loggedInUser.getUserId()) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/orders"
            );

            return;
        }

        // Get restaurant
        RestaurantDaoImpl restaurantDao =
                new RestaurantDaoImpl();

        Restaurant restaurant =
                restaurantDao.getRestaurant(
                        order.getRestaurantId()
                );

        // Get order items
        OrderItemDaoImpl orderItemDao =
                new OrderItemDaoImpl();

        List<OrderItem> orderItems =
                orderItemDao
                .getOrderItemsByOrderId(orderId);

        // Get menu details
        MenuDaoImpl menuDao =
                new MenuDaoImpl();

        Map<Integer, Menu> menus =
                new HashMap<>();

        for (OrderItem orderItem : orderItems) {

            Menu menu =
                    menuDao.getMenu(
                            orderItem.getMenuId()
                    );

            if (menu != null) {

                menus.put(
                        menu.getMenuId(),
                        menu
                );
            }
        }

        // Send data to JSP
        request.setAttribute(
                "order",
                order
        );

        request.setAttribute(
                "restaurant",
                restaurant
        );

        request.setAttribute(
                "orderItems",
                orderItems
        );

        request.setAttribute(
                "menus",
                menus
        );

        // Forward to JSP
        request.getRequestDispatcher(
                "/orderDetails.jsp"
        ).forward(request, response);
    }
}