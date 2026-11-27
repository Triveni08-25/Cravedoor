<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="java.util.Collection" %>

<%@ page import="com.tap.model.Menu" %>
<%@ page import="com.tap.model.Cart" %>
<%@ page import="com.tap.model.CartItem" %>
<%@ page import="com.tap.model.Restaurant" %>
<%@ page import="com.tap.model.User" %>


<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Cravedoor - Menu</title>


<style>

/* ==============================
   RESET
================================ */

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}


/* ==============================
   BODY
================================ */

body {

    font-family: Arial, Helvetica, sans-serif;

    background: #f7f7f7;

    color: #222;
}


/* ==============================
   HEADER
================================ */

.header {

    height: 70px;

    background: white;

    display: flex;

    align-items: center;

    justify-content: space-between;

    padding: 0 60px;

    border-bottom: 1px solid #eeeeee;

    position: sticky;

    top: 0;

    z-index: 1000;
}


/* LOGO */

.logo {

    font-size: 28px;

    font-weight: bold;

    color: #e23744;
}


/* ==============================
   NAVIGATION
================================ */

.nav {

    display: flex;

    gap: 25px;

    align-items: center;
}


.nav a {

    text-decoration: none;

    color: #333;

    font-size: 15px;

    font-weight: 600;

    transition: 0.3s;
}


.nav a:hover {

    color: #e23744;
}


/* ==============================
   PROFILE
================================ */

.profile-icon {

    width: 40px;

    height: 40px;

    border-radius: 50%;

    background: #e23744;

    color: white !important;

    display: flex;

    align-items: center;

    justify-content: center;

    font-size: 19px !important;
}


.profile-icon:hover {

    background: #c91f2d;

    color: white !important;
}


/* ==============================
   SEARCH SECTION
================================ */

.search-section {

    width: 95%;

    max-width: 1500px;

    margin: 25px auto 0;

    background: white;

    padding: 18px;

    border-radius: 10px;

    box-shadow:
        0 3px 10px rgba(0,0,0,0.06);
}


.search-form {

    display: flex;

    gap: 10px;
}


.search-input {

    flex: 1;

    padding: 12px 15px;

    border: 1px solid #ddd;

    border-radius: 7px;

    font-size: 14px;

    outline: none;
}


.search-input:focus {

    border-color: #e23744;
}


.search-btn {

    padding: 12px 25px;

    border: none;

    border-radius: 7px;

    background: #e23744;

    color: white;

    font-size: 14px;

    font-weight: bold;

    cursor: pointer;
}


.search-btn:hover {

    background: #c91f2d;
}


.clear-btn {

    padding: 12px 20px;

    border-radius: 7px;

    background: #555;

    color: white;

    text-decoration: none;

    font-size: 14px;

    font-weight: bold;

    display: flex;

    align-items: center;
}


.clear-btn:hover {

    background: #333;
}


/* ==============================
   MAIN CONTAINER
================================ */

.container {

    width: 95%;

    max-width: 1500px;

    margin: 35px auto;
}


/* ==============================
   RESTAURANT NAME
================================ */

.restaurant-heading {

    margin-bottom: 25px;
}


.restaurant-heading h1 {

    font-size: 32px;

    color: #222;

    margin-bottom: 8px;
}


.restaurant-heading p {

    color: #777;

    font-size: 15px;
}


/* ==============================
   MENU GRID
================================ */

.menu-grid {

    display: grid;

    grid-template-columns:
        repeat(4, 1fr);

    gap: 22px;
}


/* ==============================
   MENU CARD
================================ */

.menu-card {

    background: white;

    border-radius: 18px;

    overflow: hidden;

    box-shadow:
        0 4px 15px rgba(0,0,0,0.08);

    transition: 0.3s;

    display: flex;

    flex-direction: column;
}


.menu-card:hover {

    transform: translateY(-5px);

    box-shadow:
        0 10px 25px rgba(0,0,0,0.14);
}


/* ==============================
   IMAGE
================================ */

.image-container {

    position: relative;

    width: 100%;
}


.menu-image {

    width: 100%;

    height: 190px;

    object-fit: cover;

    display: block;
}


/* ==============================
   WISHLIST
================================ */

.wishlist-form {

    position: absolute;

    top: 10px;

    right: 10px;

    width: 40px;

    height: 40px;

    z-index: 10;
}


.wishlist-btn {

    width: 40px;

    height: 40px;

    border: none;

    background: transparent;

    color: white;

    font-size: 32px;

    line-height: 40px;

    display: flex;

    align-items: center;

    justify-content: center;

    cursor: pointer;

    text-shadow:
        0 1px 4px rgba(0,0,0,0.7);

    transition: 0.2s;
}


.wishlist-btn:hover {

    transform: scale(1.12);

    color: #ff3150;
}


/* ==============================
   AVAILABLE BADGE
================================ */

.available-badge {

    position: absolute;

    left: 12px;

    bottom: 12px;

    background: white;

    color: #168a3a;

    padding: 7px 12px;

    border-radius: 20px;

    font-size: 12px;

    font-weight: bold;

    box-shadow:
        0 2px 8px rgba(0,0,0,0.15);
}


/* ==============================
   UNAVAILABLE BADGE
================================ */

.unavailable-badge {

    position: absolute;

    left: 12px;

    bottom: 12px;

    background: white;

    color: #d32f2f;

    padding: 7px 12px;

    border-radius: 20px;

    font-size: 12px;

    font-weight: bold;

    box-shadow:
        0 2px 8px rgba(0,0,0,0.15);
}


/* ==============================
   CARD CONTENT
================================ */

.menu-content {

    padding: 16px;

    display: flex;

    flex-direction: column;

    flex: 1;
}


/* ==============================
   NAME + PRICE
================================ */

.name-price {

    display: flex;

    justify-content: space-between;

    align-items: center;

    gap: 15px;

    margin-bottom: 10px;
}


.menu-name {

    font-size: 19px;

    font-weight: bold;

    color: #222;

    line-height: 1.3;
}


.price {

    font-size: 18px;

    font-weight: bold;

    color: #168a3a;

    white-space: nowrap;
}


/* ==============================
   DESCRIPTION
================================ */

.menu-description {

    color: #777;

    font-size: 14px;

    line-height: 1.45;

    min-height: 40px;

    margin-bottom: 12px;
}


/* ==============================
   ADD TO CART
================================ */

.add-cart-form {

    margin: 0;
}


.add-cart-btn {

    width: 100%;

    padding: 12px;

    border: none;

    border-radius: 9px;

    background:
        linear-gradient(
            90deg,
            #ff3548 0%,
            #f7254f 45%,
            #c51a91 100%
        );

    color: white;

    font-size: 15px;

    font-weight: bold;

    cursor: pointer;

    transition: 0.3s;

    display: flex;

    align-items: center;

    justify-content: center;

    gap: 8px;
}


.add-cart-btn:hover {

    transform: translateY(-1px);
}


/* ==============================
   QUANTITY
================================ */

.quantity-form {

    display: flex;

    align-items: center;

    justify-content: center;

    gap: 22px;

    width: 100%;
}


.quantity-btn {

    width: 42px;

    height: 42px;

    border: none;

    background: #ffdce4;

    color: #f52d50;

    border-radius: 8px;

    font-size: 22px;

    font-weight: bold;

    cursor: pointer;

    display: flex;

    align-items: center;

    justify-content: center;
}


.quantity-btn:hover {

    background: #ff3150;

    color: white;
}


.quantity {

    min-width: 20px;

    text-align: center;

    font-size: 16px;

    font-weight: bold;
}


/* ==============================
   DISABLED
================================ */

.disabled-btn {

    width: 100%;

    padding: 12px;

    border: none;

    border-radius: 9px;

    background: #ddd;

    color: #777;

    font-size: 14px;

    font-weight: bold;

    cursor: not-allowed;
}


/* ==============================
   NO MENU
================================ */

.no-menu {

    text-align: center;

    padding: 60px 20px;

    background: white;

    border-radius: 10px;

    color: #777;

    font-size: 18px;
}


/* ==============================
   FLOATING CART
================================ */

.floating-cart {

    position: fixed;

    left: 50%;

    bottom: 18px;

    transform: translateX(-50%);

    width: 350px;

    min-height: 52px;

    background:
        linear-gradient(
            90deg,
            #5fc48a 0%,
            #83d75f 45%,
            #c8f21c 100%
        );

    color: #222;

    border-radius: 10px;

    display: flex;

    align-items: center;

    padding: 6px 10px;

    box-shadow:
        0 5px 15px rgba(0,0,0,0.18);

    z-index: 1000;
}


.cart-images {

    display: flex;

    align-items: center;

    margin-right: 12px;
}


.cart-image {

    width: 40px;

    height: 40px;

    object-fit: cover;

    border-radius: 8px;

    border: 2px solid white;

    margin-left: -7px;

    background: white;
}


.cart-image:first-child {

    margin-left: 0;
}


.cart-details {

    flex: 1;
}


.cart-count {

    font-size: 13px;

    font-weight: bold;
}


.cart-text {

    font-size: 10px;

    margin-top: 1px;
}


.cart-arrow {

    font-size: 30px;

    font-weight: bold;

    margin-left: 10px;
}


/* ==============================
   RESPONSIVE
================================ */

@media (max-width: 1200px) {

    .menu-grid {

        grid-template-columns:
            repeat(3, 1fr);
    }
}


@media (max-width: 900px) {

    .menu-grid {

        grid-template-columns:
            repeat(2, 1fr);
    }

    .header {

        padding: 0 25px;
    }
}


@media (max-width: 650px) {

    .header {

        padding: 0 15px;
    }

    .nav {

        gap: 10px;
    }

    .nav a {

        font-size: 12px;
    }

    .logo {

        font-size: 22px;
    }

    .container {

        width: 92%;
    }

    .menu-grid {

        grid-template-columns: 1fr;
    }

    .search-section {

        width: 92%;
    }

    .search-form {

        flex-direction: column;
    }

    .search-input,
    .search-btn,
    .clear-btn {

        width: 100%;
    }

    .clear-btn {

        justify-content: center;
    }

    .floating-cart {

        width: 92%;

        bottom: 15px;
    }
}

</style>

</head>


<body>


<%

    User loggedInUser =
            (User) session.getAttribute(
                    "LoggedInuser"
            );


    Restaurant restaurant =
            (Restaurant) request.getAttribute(
                    "restaurant"
            );


    String search =
            (String) request.getAttribute(
                    "search"
            );


    List<Menu> menuList =
            (List<Menu>) request.getAttribute(
                    "allMenu"
            );


    Cart cart =
            (Cart) session.getAttribute(
                    "cart"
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


        <a href="<%= request.getContextPath() %>/index.jsp">

            Home

        </a>


        <a href="<%= request.getContextPath() %>/restaurant">

            Restaurants

        </a>


        <a href="<%= request.getContextPath() %>/cart">

            Cart

        </a>


        <% if (loggedInUser != null) { %>


            <a href="<%= request.getContextPath() %>/orders">

                Orders

            </a>


            <a href="<%= request.getContextPath() %>/profile.jsp"
               class="profile-icon"
               title="My Profile">

                👤

            </a>


        <% } else { %>


            <a href="<%= request.getContextPath() %>/login.jsp">

                Login

            </a>


        <% } %>


    </div>

</div>


<!-- ==============================
     SEARCH
================================ -->

<div class="search-section">


    <form
        action="<%= request.getContextPath() %>/menu"
        method="get"
        class="search-form"
    >


        <input
            type="hidden"
            name="restaurantId"
            value="<%= restaurant != null
                    ? restaurant.getRestaurantId()
                    : "" %>"
        >


        <input
            type="text"
            name="search"
            class="search-input"
            placeholder="Search menu items..."
            value="<%= search != null ? search : "" %>"
        >


        <button
            type="submit"
            class="search-btn"
        >

            🔍 Search

        </button>


        <a
            href="<%= request.getContextPath() %>/menu?restaurantId=<%= restaurant != null ? restaurant.getRestaurantId() : "" %>"
            class="clear-btn"
        >

            Clear

        </a>


    </form>

</div>


<!-- ==============================
     MAIN CONTAINER
================================ -->

<div class="container">


    <!-- Restaurant Heading -->

    <div class="restaurant-heading">


        <% if (restaurant != null) { %>


            <h1>

                <%= restaurant.getName() %>

            </h1>


            <p>

                📍 <%= restaurant.getAddress() %>

            </p>


        <% } else { %>


            <h1>

                Our Menu

            </h1>


            <p>

                Choose your favorite dishes.

            </p>


        <% } %>


    </div>


    <!-- ==============================
         MENU GRID
    ================================= -->

    <div class="menu-grid">


<%

    if (menuList != null &&
        !menuList.isEmpty()) {


        for (Menu menu : menuList) {


            int cartQuantity = 0;


            if (cart != null) {


                Collection<CartItem> cartItems =
                        cart.getItems();


                for (CartItem cartItem :
                        cartItems) {


                    if (
                        cartItem.getMenu().getMenuId()
                        ==
                        menu.getMenuId()
                    ) {


                        cartQuantity =
                                cartItem.getQuantity();


                        break;
                    }
                }
            }

%>


        <!-- ==============================
             MENU CARD
        ================================= -->

        <div class="menu-card">


            <!-- IMAGE -->

            <div class="image-container">


                <img
                    src="<%= menu.getImagePath() %>"
                    alt="<%= menu.getItemName() %>"
                    class="menu-image"
                >


                <!-- ==============================
                     WISHLIST
                ================================= -->

                <% if (loggedInUser != null) { %>


                    <form
                        action="<%= request.getContextPath() %>/wishlist"
                        method="post"
                        class="wishlist-form"
                    >


                        <input
                            type="hidden"
                            name="action"
                            value="add"
                        >


                        <input
                            type="hidden"
                            name="userId"
                            value="<%= loggedInUser.getUserId() %>"
                        >


                        <input
                            type="hidden"
                            name="menuId"
                            value="<%= menu.getMenuId() %>"
                        >


                        <button
                            type="submit"
                            class="wishlist-btn"
                            title="Add to wishlist"
                        >

                            ♡

                        </button>


                    </form>


                <% } else { %>


                    <button
                        type="button"
                        class="wishlist-btn"
                        title="Login required"
                        onclick="alert('Please login to add items to your wishlist.')"
                    >

                        ♡

                    </button>


                <% } %>


                <!-- ==============================
                     AVAILABILITY
                ================================= -->

                <% if (menu.isAvailable()) { %>


                    <span class="available-badge">

                        ● Available

                    </span>


                <% } else { %>


                    <span class="unavailable-badge">

                        ● Unavailable

                    </span>


                <% } %>


            </div>


            <!-- ==============================
                 CARD CONTENT
            ================================= -->

            <div class="menu-content">


                <!-- NAME + PRICE -->

                <div class="name-price">


                    <div class="menu-name">

                        <%= menu.getItemName() %>

                    </div>


                    <div class="price">

                        ₹<%= String.format(
                                "%.2f",
                                menu.getPrice()
                            ) %>

                    </div>


                </div>


                <!-- DESCRIPTION -->

                <div class="menu-description">

                    <%= menu.getDescription() %>

                </div>


                <!-- ==============================
                     CART
                ================================= -->

                <% if (menu.isAvailable()) { %>


                    <% if (cartQuantity == 0) { %>


                        <!-- ADD TO CART -->

                        <form
                            action="<%= request.getContextPath() %>/cart"
                            method="post"
                            class="add-cart-form"
                        >


                            <input
                                type="hidden"
                                name="action"
                                value="add"
                            >


                            <input
                                type="hidden"
                                name="menuId"
                                value="<%= menu.getMenuId() %>"
                            >


                            <button
                                type="submit"
                                class="add-cart-btn"
                            >

                                🛒 Add to Cart

                            </button>


                        </form>


                    <% } else { %>


                        <!-- QUANTITY -->

                        <form
                            action="<%= request.getContextPath() %>/cart"
                            method="post"
                            class="quantity-form"
                        >


                            <input
                                type="hidden"
                                name="menuId"
                                value="<%= menu.getMenuId() %>"
                            >


                            <button
                                type="submit"
                                name="action"
                                value="decrease"
                                class="quantity-btn"
                            >

                                −

                            </button>


                            <span class="quantity">

                                <%= cartQuantity %>

                            </span>


                            <button
                                type="submit"
                                name="action"
                                value="increase"
                                class="quantity-btn"
                            >

                                +

                            </button>


                        </form>


                    <% } %>


                <% } else { %>


                    <!-- UNAVAILABLE -->

                    <button
                        type="button"
                        class="disabled-btn"
                        disabled
                    >

                        Currently Unavailable

                    </button>


                <% } %>


            </div>


        </div>


<%

        }

    } else {

%>


        <div class="no-menu">

            No menu items found.

        </div>


<%

    }

%>


    </div>

</div>


<!-- ==================================================
     FLOATING CART
================================================== -->

<%

Cart currentCart =
        (Cart) session.getAttribute("cart");


if (currentCart != null &&
    !currentCart.getItems().isEmpty()) {

%>


<a
    href="<%= request.getContextPath() %>/cart"
    style="text-decoration: none;"
>


    <div class="floating-cart">


        <!-- CART IMAGES -->

        <div class="cart-images">


            <%

            int imageCount = 0;


            for (CartItem cartItem :
                    currentCart.getItems()) {


                if (imageCount >= 3) {

                    break;
                }

            %>


                <img
                    src="<%= cartItem.getMenu().getImagePath() %>"
                    alt="<%= cartItem.getMenu().getItemName() %>"
                    class="cart-image"
                >


            <%

                imageCount++;

            }

            %>


        </div>


        <!-- CART DETAILS -->

        <div class="cart-details">


            <div class="cart-count">

                View Cart

            </div>


            <div class="cart-text">


                <%

                int totalCartItems = 0;


                for (CartItem cartItem :
                        currentCart.getItems()) {

                    totalCartItems +=
                            cartItem.getQuantity();
                }

                %>


                <%= totalCartItems %>

                items in your cart


            </div>


        </div>


        <div class="cart-arrow">

            →

        </div>


    </div>


</a>


<%

}

%>


</body>

</html>