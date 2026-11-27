package com.tap.controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import com.tap.DaoImpl.RestaurantDaoImpl;
import com.tap.model.Restaurant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/restaurant")
public class RestaurantController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        RestaurantDaoImpl restaurantDao =
                new RestaurantDaoImpl();

        List<Restaurant> allRestaurants =
                restaurantDao.getAllRestaurants();

        String search =
                req.getParameter("search");

        String cuisine =
                req.getParameter("cuisine");

        List<Restaurant> filteredRestaurants =
                new ArrayList<>();

        for (Restaurant restaurant : allRestaurants) {

            boolean matchesSearch = true;
            boolean matchesCuisine = true;

            // Search by restaurant name
            if (search != null &&
                !search.trim().isEmpty()) {

                matchesSearch =
                        restaurant.getName()
                        .toLowerCase()
                        .contains(
                            search.trim().toLowerCase()
                        );
            }

            // Filter by cuisine
            if (cuisine != null &&
                !cuisine.trim().isEmpty() &&
                !cuisine.equalsIgnoreCase("All")) {

                matchesCuisine =
                        restaurant.getCuisineType()
                        .equalsIgnoreCase(
                            cuisine.trim()
                        );
            }

            if (matchesSearch && matchesCuisine) {

                filteredRestaurants.add(
                        restaurant
                );
            }
        }

        req.setAttribute(
                "restaurants",
                filteredRestaurants
        );

        req.setAttribute(
                "search",
                search
        );

        req.setAttribute(
                "selectedCuisine",
                cuisine
        );

        RequestDispatcher rd =
                req.getRequestDispatcher(
                        "restaurant.jsp"
                );

        rd.forward(req, resp);
    }
}