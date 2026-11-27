<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.tap.model.Cart" %>
<%@ page import="com.tap.model.CartItem" %>
<%@ page import="com.tap.model.Restaurant" %>
<%@ page import="com.tap.model.User" %>
<%@ page import="com.tap.DaoImpl.RestaurantDaoImpl" %>
<%@ page import="java.util.Collection" %>
<%@ page import="java.util.HashMap" %>
<%@ page import="java.util.Map" %>


<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Cravedoor - Cart</title>


<style>

* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
    font-family: Arial, sans-serif;
}


body {
    background: #f5f5f5;
    color: #333;
}


/* ==============================
   HEADER
================================ */

.header {

    background: white;

    padding: 18px 50px;

    display: flex;

    justify-content: space-between;

    align-items: center;

    box-shadow:
        0 2px 8px rgba(0,0,0,0.1);
}


.logo {

    font-size: 28px;

    font-weight: bold;

    color: #e23744;
}


.nav {

    display: flex;

    align-items: center;

    gap: 25px;
}


.nav a {

    text-decoration: none;

    color: #333;

    font-size: 15px;

    font-weight: bold;
}


.nav a:hover {

    color: #e23744;
}


/* ==============================
   MAIN
================================ */

.container {

    width: 90%;

    max-width: 1100px;

    margin: 40px auto;
}


.title {

    font-size: 30px;

    margin-bottom: 25px;
}


/* ==============================
   EMPTY CART
================================ */

.empty-cart {

    background: white;

    padding: 60px 30px;

    text-align: center;

    border-radius: 12px;

    box-shadow:
        0 2px 10px rgba(0,0,0,0.08);
}


.empty-cart h2 {

    margin-bottom: 15px;
}


.empty-cart p {

    color: #777;
}


.browse-btn {

    display: inline-block;

    margin-top: 20px;

    background: #e23744;

    color: white;

    padding: 12px 25px;

    border-radius: 6px;

    text-decoration: none;

    font-weight: bold;
}


/* ==============================
   CART BOX
================================ */

.cart-box {

    background: white;

    border-radius: 12px;

    padding: 25px;

    box-shadow:
        0 2px 10px rgba(0,0,0,0.08);
}


.cart-item {

    display: flex;

    align-items: center;

    justify-content: space-between;

    padding: 20px 0;

    border-bottom: 1px solid #ddd;

    gap: 20px;
}


/* ==============================
   ITEM
================================ */

.item-details {

    flex: 1;
}


.item-name {

    font-size: 20px;

    font-weight: bold;

    margin-bottom: 8px;
}


.restaurant-name {

    color: #e23744;

    font-size: 14px;

    font-weight: bold;

    margin-bottom: 6px;
}


.restaurant-address {

    color: #777;

    font-size: 13px;

    margin-bottom: 6px;
}


.item-price {

    color: #666;

    font-size: 14px;
}


/* ==============================
   QUANTITY
================================ */

.quantity-form {

    display: flex;

    align-items: center;

    gap: 8px;
}


.quantity-input {

    width: 60px;

    padding: 8px;

    text-align: center;

    border: 1px solid #ccc;

    border-radius: 5px;
}


.update-btn {

    background: #e23744;

    color: white;

    border: none;

    padding: 8px 14px;

    border-radius: 5px;

    cursor: pointer;
}


.update-btn:hover {

    background: #c91f2c;
}


/* ==============================
   SUBTOTAL
================================ */

.subtotal {

    width: 120px;

    text-align: right;

    font-weight: bold;

    font-size: 17px;
}


/* ==============================
   REMOVE
================================ */

.remove-form {

    width: 70px;
}


.remove-btn {

    color: #e23744;

    background: none;

    border: none;

    font-weight: bold;

    cursor: pointer;

    font-size: 14px;
}


.remove-btn:hover {

    text-decoration: underline;
}


/* ==============================
   SUMMARY
================================ */

.cart-summary {

    margin-top: 25px;

    padding-top: 20px;

    border-top: 2px solid #eee;

    text-align: right;
}


.total-label {

    font-size: 20px;

    font-weight: bold;
}


.total-amount {

    font-size: 27px;

    color: #e23744;

    font-weight: bold;

    margin: 10px 0 20px;
}


/* ==============================
   CHECKOUT
================================ */

.checkout-form {

    margin: 0;
}


.checkout-btn {

    background: #e23744;

    color: white;

    padding: 14px 30px;

    border: none;

    border-radius: 6px;

    font-size: 17px;

    font-weight: bold;

    cursor: pointer;
}


.checkout-btn:hover {

    background: #c91f2c;
}


/* ==============================
   CONTINUE SHOPPING
================================ */

.continue-btn {

    display: inline-block;

    margin-top: 20px;

    color: #e23744;

    text-decoration: none;

    font-weight: bold;
}


/* ==============================
   RESPONSIVE
================================ */

@media (max-width: 700px) {

    .header {

        padding: 15px 20px;

        flex-direction: column;

        gap: 12px;
    }


    .container {

        width: 95%;
    }


    .cart-item {

        flex-direction: column;

        align-items: flex-start;
    }


    .subtotal {

        width: auto;

        text-align: left;
    }


    .cart-summary {

        text-align: left;
    }


    .remove-form {

        width: auto;
    }

}

</style>

</head>


<body>


<%

    Cart cart =
            (Cart) session.getAttribute("cart");


    User loggedInUser =
            (User) session.getAttribute(
                    "LoggedInuser"
            );

%>


<!-- ==============================
     HEADER
================================ -->

<div class="header">


    <div class="logo">

        Cravedoor

    </div>


    <div class="nav">


        <a href="<%= request.getContextPath() %>/restaurant">

            Restaurants

        </a>


        <% if (loggedInUser != null) { %>


            <a href="<%= request.getContextPath() %>/orders">

                Orders

            </a>


            <a href="<%= request.getContextPath() %>/profile.jsp">

                Profile

            </a>


        <% } else { %>


            <a href="<%= request.getContextPath() %>/login.jsp">

                Login

            </a>


        <% } %>


    </div>

</div>


<!-- ==============================
     MAIN
================================ -->

<div class="container">


    <div class="title">

        Your Cart

    </div>


<%

    if (cart == null ||
        cart.getItems().isEmpty()) {

%>


    <!-- EMPTY CART -->

    <div class="empty-cart">


        <h2>

            Your cart is empty 🛒

        </h2>


        <p>

            Add some delicious food to your cart!

        </p>


        <a
            href="<%= request.getContextPath() %>/restaurant"
            class="browse-btn"
        >

            Browse Restaurants

        </a>


    </div>


<%

    } else {

%>


    <!-- ==============================
         CART
    ================================= -->

    <div class="cart-box">


<%

        /*
         * Load restaurant details
         */

        RestaurantDaoImpl restaurantDao =
                new RestaurantDaoImpl();


        Map<Integer, Restaurant> restaurants =
                new HashMap<>();


        for (CartItem item :
                cart.getItems()) {


            int restaurantId =
                    item.getMenu()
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


        Collection<CartItem> cartItems =
                cart.getItems();


        for (CartItem item :
                cartItems) {


            int restaurantId =
                    item.getMenu()
                        .getRestaurantId();


            Restaurant restaurant =
                    restaurants.get(
                            restaurantId
                    );

%>


        <!-- ==============================
             CART ITEM
        ================================= -->

        <div class="cart-item">


            <!-- ITEM DETAILS -->

            <div class="item-details">


                <div class="item-name">

                    <%= item.getMenu().getItemName() %>

                </div>


                <div class="restaurant-name">

                    <% if (restaurant != null) { %>

                        <%= restaurant.getName() %>

                    <% } else { %>

                        Restaurant

                    <% } %>

                </div>


                <% if (restaurant != null) { %>


                    <div class="restaurant-address">

                        📍 <%= restaurant.getAddress() %>

                    </div>


                <% } %>


                <div class="item-price">

                    ₹<%= String.format(
                            "%.2f",
                            item.getMenu().getPrice()
                        ) %>

                    per item

                </div>


            </div>


            <!-- ==============================
                 QUANTITY
            ================================= -->

            <form
                action="<%= request.getContextPath() %>/cart"
                method="post"
                class="quantity-form"
            >


                <input
                    type="hidden"
                    name="action"
                    value="update"
                >


                <input
                    type="hidden"
                    name="menuId"
                    value="<%= item.getMenu().getMenuId() %>"
                >


                <input
                    type="number"
                    name="quantity"
                    value="<%= item.getQuantity() %>"
                    min="1"
                    class="quantity-input"
                >


                <button
                    type="submit"
                    class="update-btn"
                >

                    Update

                </button>


            </form>


            <!-- SUBTOTAL -->

            <div class="subtotal">

                ₹<%= String.format(
                        "%.2f",
                        item.getSubtotal()
                    ) %>

            </div>


            <!-- REMOVE -->

            <form
                action="<%= request.getContextPath() %>/cart"
                method="post"
                class="remove-form"
            >


                <input
                    type="hidden"
                    name="action"
                    value="remove"
                >


                <input
                    type="hidden"
                    name="menuId"
                    value="<%= item.getMenu().getMenuId() %>"
                >


                <button
                    type="submit"
                    class="remove-btn"
                >

                    Remove

                </button>


            </form>


        </div>


<%

        }

%>


        <!-- ==============================
             SUMMARY
        ================================= -->

        <div class="cart-summary">


            <div class="total-label">

                Total Amount

            </div>


            <div class="total-amount">

                ₹<%= String.format(
                        "%.2f",
                        cart.getTotal()
                    ) %>

            </div>


            <!-- CHECKOUT -->

            <form
                action="<%= request.getContextPath() %>/cart"
                method="post"
                class="checkout-form"
            >


                <input
                    type="hidden"
                    name="action"
                    value="checkout"
                >


                <button
                    type="submit"
                    class="checkout-btn"
                >

                    Proceed to Checkout

                </button>


            </form>


            <a
                href="<%= request.getContextPath() %>/restaurant"
                class="continue-btn"
            >

                ← Continue Shopping

            </a>


        </div>


    </div>


<%

    }

%>


</div>


</body>

</html>