package com.tap.controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import com.tap.DaoImpl.OrderDaoImpl;
import com.tap.DaoImpl.RestaurantDaoImpl;
import com.tap.model.Order;
import com.tap.model.Restaurant;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/orders")
public class OrderController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
                request.getSession(false);

        if (session == null) {

            response.sendRedirect(
                    request.getContextPath() +
                    "/login.jsp");

            return;
        }


        User loggedInUser =
                (User) session.getAttribute(
                        "LoggedInuser");


        if (loggedInUser == null) {

            response.sendRedirect(
                    request.getContextPath() +
                    "/login.jsp");

            return;
        }


        int userId =
                loggedInUser.getUserId();


        /*
         * Get user's orders
         */

        OrderDaoImpl orderDao =
                new OrderDaoImpl();

        List<Order> orders =
                orderDao.getOrdersByUserId(userId);


        /*
         * Get restaurant details
         */

        RestaurantDaoImpl restaurantDao =
                new RestaurantDaoImpl();


        List<Restaurant> restaurants =
                new ArrayList<>();


        for (Order order : orders) {

            Restaurant restaurant =
                    restaurantDao.getRestaurant(
                            order.getRestaurantId()
                    );

            restaurants.add(restaurant);
        }


        request.setAttribute(
                "orders",
                orders
        );

        request.setAttribute(
                "restaurants",
                restaurants
        );


        request.getRequestDispatcher(
                "/orders.jsp")
               .forward(request, response);
    }
}