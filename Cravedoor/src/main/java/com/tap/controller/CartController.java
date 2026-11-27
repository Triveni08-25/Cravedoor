package com.tap.controller;

import java.io.IOException;

import com.tap.Dao.MenuDao;
import com.tap.DaoImpl.MenuDaoImpl;
import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.Menu;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cart")
public class CartController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        Cart cart =
                (Cart) session.getAttribute("cart");

        req.setAttribute("cart", cart);

        req.getRequestDispatcher(
                "/cart.jsp"
        ).forward(req, resp);
    }


    @Override
    protected void doPost(HttpServletRequest req,
                           HttpServletResponse resp)
            throws ServletException, IOException {

        String action =
                req.getParameter("action");


        // ==============================
        // CHECKOUT
        // ==============================

        if ("checkout".equals(action)) {

            User loggedInUser =
                    (User) req.getSession()
                            .getAttribute("LoggedInuser");

            if (loggedInUser == null) {

                resp.sendRedirect(
                        req.getContextPath()
                        + "/login.jsp"
                );

                return;
            }

            resp.sendRedirect(
                    req.getContextPath()
                    + "/checkout"
            );

            return;
        }


        // ==============================
        // MENU ID CHECK
        // ==============================

        String menuIdParameter =
                req.getParameter("menuId");

        if (menuIdParameter == null ||
            menuIdParameter.isEmpty()) {

            resp.sendRedirect(
                    req.getContextPath() + "/cart"
            );

            return;
        }


        int menuId;

        try {

            menuId =
                    Integer.parseInt(
                            menuIdParameter
                    );

        } catch (NumberFormatException e) {

            resp.sendRedirect(
                    req.getContextPath() + "/cart"
            );

            return;
        }


        HttpSession session =
                req.getSession();


        Cart cart =
                (Cart) session.getAttribute("cart");


        if (cart == null) {

            cart = new Cart();

            session.setAttribute(
                    "cart",
                    cart
            );
        }


        // ==============================
        // ADD ITEM
        // ==============================

        if ("add".equals(action)) {

            MenuDao menuDao =
                    new MenuDaoImpl();

            Menu menu =
                    menuDao.getMenu(menuId);


            if (menu != null &&
                menu.isAvailable()) {

                cart.addItem(menu);
            }
        }


        // ==============================
        // INCREASE
        // ==============================

        else if ("increase".equals(action)) {

            for (CartItem cartItem :
                    cart.getItems()) {

                if (cartItem.getMenu()
                        .getMenuId()
                        == menuId) {

                    int quantity =
                            cartItem.getQuantity();

                    cart.updateQuantity(
                            menuId,
                            quantity + 1
                    );

                    break;
                }
            }
        }


        // ==============================
        // DECREASE
        // ==============================

        else if ("decrease".equals(action)) {

            for (CartItem cartItem :
                    cart.getItems()) {

                if (cartItem.getMenu()
                        .getMenuId()
                        == menuId) {

                    int quantity =
                            cartItem.getQuantity();

                    cart.updateQuantity(
                            menuId,
                            quantity - 1
                    );

                    break;
                }
            }
        }


        // ==============================
        // UPDATE
        // ==============================

        else if ("update".equals(action)) {

            String quantityParameter =
                    req.getParameter("quantity");


            if (quantityParameter != null &&
                !quantityParameter.isEmpty()) {

                try {

                    int quantity =
                            Integer.parseInt(
                                    quantityParameter
                            );

                    cart.updateQuantity(
                            menuId,
                            quantity
                    );

                } catch (NumberFormatException e) {

                    // Ignore invalid quantity
                }
            }
        }


        // ==============================
        // REMOVE
        // ==============================

        else if ("remove".equals(action)) {

            cart.removeItem(menuId);
        }


        session.setAttribute(
                "cart",
                cart
        );


        resp.sendRedirect(
                req.getContextPath() + "/cart"
        );
    }
}