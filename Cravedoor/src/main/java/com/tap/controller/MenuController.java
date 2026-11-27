package com.tap.controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import com.tap.DaoImpl.MenuDaoImpl;
import com.tap.DaoImpl.RestaurantDaoImpl;
import com.tap.model.Menu;
import com.tap.model.Restaurant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/menu")
public class MenuController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        String restaurantIdParameter =
                req.getParameter("restaurantId");

        if (restaurantIdParameter == null ||
            restaurantIdParameter.isEmpty()) {

            resp.sendRedirect(
                    req.getContextPath() + "/restaurant"
            );

            return;
        }

        int restaurantId;

        try {

            restaurantId =
                    Integer.parseInt(
                            restaurantIdParameter
                    );

        } catch (NumberFormatException e) {

            resp.sendRedirect(
                    req.getContextPath() + "/restaurant"
            );

            return;
        }

        MenuDaoImpl menuDao =
                new MenuDaoImpl();

        List<Menu> allMenus =
                menuDao.getAllMenusByRestaurantId(
                        restaurantId
                );

        String search =
                req.getParameter("search");

        List<Menu> filteredMenus =
                new ArrayList<>();

        for (Menu menu : allMenus) {

            if (search == null ||
                search.trim().isEmpty()) {

                filteredMenus.add(menu);

            } else {

                String searchText =
                        search.trim().toLowerCase();

                boolean nameMatches =
                        menu.getItemName()
                            .toLowerCase()
                            .contains(searchText);

                boolean descriptionMatches =
                        menu.getDescription() != null &&
                        menu.getDescription()
                            .toLowerCase()
                            .contains(searchText);

                if (nameMatches ||
                    descriptionMatches) {

                    filteredMenus.add(menu);
                }
            }
        }

        // Get restaurant details
        RestaurantDaoImpl restaurantDao =
                new RestaurantDaoImpl();

        Restaurant restaurant =
                restaurantDao.getRestaurant(
                        restaurantId
                );

        req.setAttribute(
                "allMenu",
                filteredMenus
        );

        req.setAttribute(
                "restaurant",
                restaurant
        );

        req.setAttribute(
                "search",
                search
        );

        RequestDispatcher rd =
                req.getRequestDispatcher(
                        "menu.jsp"
                );

        rd.forward(req, resp);
    }
}