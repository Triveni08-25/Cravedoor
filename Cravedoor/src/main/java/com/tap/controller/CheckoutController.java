package com.tap.controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import com.tap.DaoImpl.OrderDaoImpl;
import com.tap.DaoImpl.OrderItemDaoImpl;
import com.tap.DaoImpl.RestaurantDaoImpl;
import com.tap.model.Cart;
import com.tap.model.CartItem;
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

@WebServlet("/checkout")
public class CheckoutController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session =
                req.getSession(false);

        if (session == null) {

            resp.sendRedirect(
                    req.getContextPath() +
                    "/login.jsp"
            );

            return;
        }

        User loggedInUser =
                (User) session.getAttribute(
                        "LoggedInuser"
                );

        if (loggedInUser == null) {

            resp.sendRedirect(
                    req.getContextPath() +
                    "/login.jsp"
            );

            return;
        }

        Cart cart =
                (Cart) session.getAttribute("cart");

        if (cart == null ||
            cart.getItems().isEmpty()) {

            resp.sendRedirect(
                    req.getContextPath() +
                    "/restaurant"
            );

            return;
        }

        /*
         * Check if this request is coming
         * after successful online payment.
         */
        String action =
                req.getParameter("action");

        if ("completeOnlinePayment".equals(action)) {

            String paymentStatus =
                    (String) session.getAttribute(
                            "paymentStatus"
                    );

            if ("Payment Successful".equals(
                    paymentStatus)) {

                createOrders(
                        req,
                        resp,
                        session,
                        loggedInUser,
                        cart,
                        "Online Payment"
                );

                return;
            }

            resp.sendRedirect(
                    req.getContextPath() +
                    "/payment"
            );

            return;
        }

        /*
         * Normal checkout page
         */

        RestaurantDaoImpl restaurantDao =
                new RestaurantDaoImpl();

        Map<Integer, Restaurant> restaurants =
                new LinkedHashMap<>();

        for (CartItem cartItem :
                cart.getItems()) {

            int restaurantId =
                    cartItem.getMenu()
                            .getRestaurantId();

            if (!restaurants.containsKey(
                    restaurantId)) {

                Restaurant restaurant =
                        restaurantDao.getRestaurant(
                                restaurantId
                        );

                if (restaurant != null) {

                    restaurants.put(
                            restaurantId,
                            restaurant
                    );
                }
            }
        }

        req.setAttribute(
                "cart",
                cart
        );

        req.setAttribute(
                "restaurants",
                restaurants
        );

        req.getRequestDispatcher(
                "/checkout.jsp"
        ).forward(req, resp);
    }


    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        String action =
                req.getParameter("action");

        if (!"placeOrder".equals(action)) {

            resp.sendRedirect(
                    req.getContextPath() +
                    "/checkout"
            );

            return;
        }

        HttpSession session =
                req.getSession(false);

        if (session == null) {

            resp.sendRedirect(
                    req.getContextPath() +
                    "/login.jsp"
            );

            return;
        }

        User loggedInUser =
                (User) session.getAttribute(
                        "LoggedInuser"
                );

        if (loggedInUser == null) {

            resp.sendRedirect(
                    req.getContextPath() +
                    "/login.jsp"
            );

            return;
        }

        Cart cart =
                (Cart) session.getAttribute("cart");

        if (cart == null ||
            cart.getItems().isEmpty()) {

            resp.sendRedirect(
                    req.getContextPath() +
                    "/restaurant"
            );

            return;
        }

        /*
         * Get selected payment mode
         */
        String paymentMode =
                req.getParameter("paymentMode");

        if (paymentMode == null ||
            paymentMode.trim().isEmpty()) {

            paymentMode =
                    "Cash on Delivery";
        }

        /*
         * CASH ON DELIVERY
         */
        if ("Cash on Delivery".equals(
                paymentMode)) {

            createOrders(
                    req,
                    resp,
                    session,
                    loggedInUser,
                    cart,
                    "Cash on Delivery"
            );

            return;
        }

        /*
         * ONLINE PAYMENT
         *
         * Send user to payment page.
         */
        if ("Online Payment".equals(
                paymentMode)) {

            resp.sendRedirect(
                    req.getContextPath() +
                    "/payment"
            );

            return;
        }

        /*
         * Invalid payment method
         */
        resp.sendRedirect(
                req.getContextPath() +
                "/checkout"
        );
    }


    /*
     * Create Orders and OrderItems
     */
    private void createOrders(
            HttpServletRequest req,
            HttpServletResponse resp,
            HttpSession session,
            User loggedInUser,
            Cart cart,
            String paymentMode)
            throws IOException {

        /*
         * Group cart items by restaurant
         */
        Map<Integer, List<CartItem>>
                restaurantItems =
                new LinkedHashMap<>();

        for (CartItem cartItem :
                cart.getItems()) {

            int restaurantId =
                    cartItem.getMenu()
                            .getRestaurantId();

            if (!restaurantItems.containsKey(
                    restaurantId)) {

                restaurantItems.put(
                        restaurantId,
                        new ArrayList<CartItem>()
                );
            }

            restaurantItems
                    .get(restaurantId)
                    .add(cartItem);
        }


        OrderDaoImpl orderDao =
                new OrderDaoImpl();

        OrderItemDaoImpl orderItemDao =
                new OrderItemDaoImpl();


        /*
         * Store all newly created orders
         */
        List<Order> newOrders =
                new ArrayList<>();


        /*
         * Create one Order
         * for each restaurant
         */
        for (Map.Entry<Integer, List<CartItem>> entry
                : restaurantItems.entrySet()) {

            int restaurantId =
                    entry.getKey();

            List<CartItem> items =
                    entry.getValue();


            /*
             * Calculate restaurant total
             */
            double restaurantTotal = 0;

            for (CartItem cartItem :
                    items) {

                restaurantTotal +=
                        cartItem.getSubtotal();
            }


            /*
             * Create Order
             */
            Order order =
                    new Order();

            order.setUserId(
                    loggedInUser.getUserId()
            );

            order.setRestaurantId(
                    restaurantId
            );

            order.setTotalAmount(
                    restaurantTotal
            );

            order.setStatus(
                    "Preparing"
            );

            order.setPaymentMode(
                    paymentMode
            );


            /*
             * Save Order
             */
            orderDao.addOrder(order);


            /*
             * Get generated Order ID
             */
            int orderId =
                    order.getOrderId();


            /*
             * Create OrderItems
             */
            for (CartItem cartItem :
                    items) {

                OrderItem orderItem =
                        new OrderItem();

                orderItem.setOrderId(
                        orderId
                );

                orderItem.setMenuId(
                        cartItem.getMenu()
                                .getMenuId()
                );

                orderItem.setQuantity(
                        cartItem.getQuantity()
                );

                orderItem.setItemTotal(
                        cartItem.getSubtotal()
                );


                /*
                 * Save OrderItem
                 */
                orderItemDao.addOrderItem(
                        orderItem
                );
            }


            /*
             * Store created order
             */
            newOrders.add(order);
        }


        /*
         * Store new orders
         * for confirmation.jsp
         */
        session.setAttribute(
                "newOrders",
                newOrders
        );


        /*
         * Clear cart
         */
        cart.clear();

        session.setAttribute(
                "cart",
                cart
        );


        /*
         * Clear payment information
         */
        session.removeAttribute(
                "paymentStatus"
        );

        session.removeAttribute(
                "paymentMode"
        );


        /*
         * Go to confirmation
         */
        resp.sendRedirect(
                req.getContextPath() +
                "/confirmation"
        );
    }
}