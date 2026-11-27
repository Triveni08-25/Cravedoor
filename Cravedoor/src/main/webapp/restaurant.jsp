<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="java.util.LinkedHashSet" %>
<%@ page import="java.util.Set" %>

<%@ page import="com.tap.model.Restaurant" %>
<%@ page import="com.tap.model.User" %>

<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <title>Cravedoor - Restaurants</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background-color: #f5f5f5;
            color: #333;
        }


        /* Navbar */

        .navbar {

            height: 70px;

            background-color: #ffffff;

            display: flex;

            align-items: center;

            justify-content: space-between;

            padding: 0 60px;

            box-shadow:
                0 2px 8px rgba(0, 0, 0, 0.08);

            position: sticky;

            top: 0;

            z-index: 1000;
        }


        .logo {

            color: #e23744;

            font-size: 28px;

            font-weight: bold;
        }


        .nav-links {

            display: flex;

            align-items: center;

            gap: 28px;
        }


        .nav-links a {

            text-decoration: none;

            color: #333;

            font-size: 15px;

            font-weight: 600;
        }


        .nav-links a:hover {

            color: #e23744;
        }


        /* Profile Icon */

        .profile-icon {

            width: 40px;

            height: 40px;

            border-radius: 50%;

            background-color: #e23744;

            color: white !important;

            display: flex;

            align-items: center;

            justify-content: center;

            font-size: 20px !important;

            text-decoration: none;
        }


        .profile-icon:hover {

            background-color: #c91f2d;

            color: white !important;
        }


        /* Page Header */

        .page-header {

            background-color: #ffffff;

            padding: 25px 60px;

            box-shadow:
                0 2px 8px rgba(0, 0, 0, 0.05);
        }


        .page-header h1 {

            color: #e23744;

            font-size: 28px;
        }


        .page-header p {

            margin-top: 5px;

            color: #777;
        }


        /* Search Section */

        .search-section {

            width: 90%;

            max-width: 1200px;

            margin: 25px auto 0;

            background-color: white;

            padding: 20px;

            border-radius: 10px;

            box-shadow:
                0 2px 8px rgba(0, 0, 0, 0.08);
        }


        .search-form {

            display: flex;

            gap: 12px;

            align-items: center;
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


        .cuisine-select {

            padding: 12px 15px;

            border: 1px solid #ddd;

            border-radius: 7px;

            font-size: 14px;

            background-color: white;

            outline: none;

            min-width: 170px;
        }


        .search-btn {

            padding: 12px 22px;

            background-color: #e23744;

            color: white;

            border: none;

            border-radius: 7px;

            font-size: 14px;

            font-weight: bold;

            cursor: pointer;
        }


        .search-btn:hover {

            background-color: #c91f2d;
        }


        .clear-btn {

            padding: 12px 18px;

            background-color: #555;

            color: white;

            text-decoration: none;

            border-radius: 7px;

            font-size: 14px;

            font-weight: bold;
        }


        .clear-btn:hover {

            background-color: #333;
        }


        /* Container */

        .container {

            width: 90%;

            max-width: 1200px;

            margin: 35px auto;
        }


        /* Restaurant Grid */

        .restaurant-grid {

            display: grid;

            grid-template-columns:
                repeat(3, 1fr);

            gap: 25px;
        }


        /* Restaurant Card */

        .restaurant-card {

            background-color: white;

            border-radius: 12px;

            overflow: hidden;

            box-shadow:
                0 3px 12px rgba(0, 0, 0, 0.10);

            transition: 0.3s;
        }


        .restaurant-card:hover {

            transform: translateY(-5px);

            box-shadow:
                0 7px 18px rgba(0, 0, 0, 0.15);
        }


        .restaurant-image {

            width: 100%;

            height: 210px;

            object-fit: cover;

            display: block;
        }


        .restaurant-details {

            padding: 18px;
        }


        .restaurant-name {

            font-size: 21px;

            font-weight: bold;

            margin-bottom: 8px;

            color: #222;
        }


        .cuisine {

            color: #777;

            font-size: 14px;

            margin-bottom: 12px;
        }


        .info {

            display: flex;

            justify-content: space-between;

            align-items: center;

            margin: 10px 0;
        }


        .rating {

            background-color: #24963f;

            color: white;

            padding: 5px 9px;

            border-radius: 5px;

            font-size: 13px;

            font-weight: bold;
        }


        .delivery {

            color: #555;

            font-size: 14px;
        }


        .address {

            color: #666;

            font-size: 14px;

            margin-top: 10px;
        }


        /* Status */

        .status {

            display: inline-block;

            margin-top: 12px;

            padding: 5px 10px;

            border-radius: 15px;

            font-size: 12px;

            font-weight: bold;
        }


        .active {

            background-color: #e6f7eb;

            color: #24963f;
        }


        .inactive {

            background-color: #fde8e8;

            color: #d93025;
        }


        /* View Menu Button */

        .view-menu-btn {

            display: inline-block;

            margin-top: 12px;

            padding: 9px 16px;

            background-color: #e23744;

            color: white;

            text-decoration: none;

            border-radius: 6px;

            font-size: 14px;

            font-weight: bold;
        }


        .view-menu-btn:hover {

            background-color: #c91f2d;
        }


        /* Empty Message */

        .empty-message {

            background-color: white;

            text-align: center;

            padding: 50px;

            color: #777;

            font-size: 18px;

            border-radius: 10px;
        }


        /* Responsive */

        @media (max-width: 900px) {

            .restaurant-grid {

                grid-template-columns:
                    repeat(2, 1fr);
            }


            .navbar {

                padding: 0 25px;
            }


            .nav-links {

                gap: 15px;
            }


            .search-form {

                flex-wrap: wrap;
            }


            .search-input {

                min-width: 200px;
            }
        }


        @media (max-width: 600px) {

            .restaurant-grid {

                grid-template-columns: 1fr;
            }


            .navbar {

                padding: 0 15px;
            }


            .logo {

                font-size: 22px;
            }


            .nav-links {

                gap: 10px;
            }


            .nav-links a {

                font-size: 13px;
            }


            .page-header {

                padding: 20px;
            }


            .container {

                width: 94%;
            }


            .search-section {

                width: 94%;
            }


            .search-form {

                flex-direction: column;

                align-items: stretch;
            }


            .search-input,
            .cuisine-select,
            .search-btn,
            .clear-btn {

                width: 100%;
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

    List<Restaurant> restaurants =
            (List<Restaurant>)
            request.getAttribute("restaurants");

    String search =
            (String) request.getAttribute("search");

    String selectedCuisine =
            (String)
            request.getAttribute("selectedCuisine");


    /*
     * Create unique cuisine list
     */
    Set<String> cuisines =
            new LinkedHashSet<>();

    if (restaurants != null) {

        for (Restaurant restaurant :
                restaurants) {

            if (restaurant.getCuisineType() != null &&
                !restaurant.getCuisineType().isEmpty()) {

                cuisines.add(
                        restaurant.getCuisineType()
                );
            }
        }
    }

%>


<!-- Navbar -->

<div class="navbar">

    <div class="logo">

        Cravedoor

    </div>


    <div class="nav-links">

        <a href="index.jsp">

            Home

        </a>


        <a href="restaurant">

            Restaurants

        </a>


        <a href="cart">

            Cart

        </a>


        <a href="orders">

            Orders

        </a>


        <% if (loggedInUser == null) { %>

            <a href="login.jsp">

                Login

            </a>

        <% } else { %>

            <a href="profile.jsp"
               class="profile-icon"
               title="My Profile">

                👤

            </a>

        <% } %>

    </div>

</div>


<!-- Page Header -->

<div class="page-header">

    <h1>

        Restaurants

    </h1>


    <p>

        Discover the best restaurants near you

    </p>

</div>


<!-- Search -->

<div class="search-section">

    <form action="restaurant"
          method="get"
          class="search-form">


        <input type="text"
               name="search"
               class="search-input"
               placeholder="Search restaurant..."
               value="<%= search != null ? search : "" %>">


        <select name="cuisine"
                class="cuisine-select">

            <option value="All">

                All Cuisines

            </option>


            <%
                for (String cuisineName :
                        cuisines) {
            %>

                <option value="<%= cuisineName %>"
                    <%= cuisineName.equalsIgnoreCase(
                            selectedCuisine != null
                            ? selectedCuisine
                            : ""
                       )
                       ? "selected"
                       : "" %>>

                    <%= cuisineName %>

                </option>

            <%
                }
            %>

        </select>


        <button type="submit"
                class="search-btn">

            Search

        </button>


        <a href="restaurant"
           class="clear-btn">

            Clear

        </a>

    </form>

</div>


<!-- Restaurant Container -->

<div class="container">


<%

    if (restaurants != null &&
        !restaurants.isEmpty()) {

%>


    <div class="restaurant-grid">


<%

        for (Restaurant restaurant :
                restaurants) {

%>


        <!-- Restaurant Card -->

        <div class="restaurant-card">


            <img
                class="restaurant-image"
                src="<%= restaurant.getImagePath() %>"
                alt="<%= restaurant.getName() %>"
            >


            <div class="restaurant-details">


                <div class="restaurant-name">

                    <%= restaurant.getName() %>

                </div>


                <div class="cuisine">

                    <%= restaurant.getCuisineType() %>

                </div>


                <div class="info">


                    <span class="rating">

                        ★ <%= restaurant.getRating() %>

                    </span>


                    <span class="delivery">

                        🕒
                        <%= restaurant.getDeliveryTime() %>
                        mins

                    </span>


                </div>


                <div class="address">

                    📍
                    <%= restaurant.getAddress() %>

                </div>


                <% if (restaurant.isActive()) { %>

                    <span class="status active">

                        Open

                    </span>

                <% } else { %>

                    <span class="status inactive">

                        Closed

                    </span>

                <% } %>


                <br>


                <% if (restaurant.isActive()) { %>

                    <a
                        href="menu?restaurantId=<%= restaurant.getRestaurantId() %>"
                        class="view-menu-btn">

                        View Menu

                    </a>

                <% } else { %>

                    <span
                        style="
                            display:inline-block;
                            margin-top:12px;
                            padding:9px 16px;
                            background:#ccc;
                            color:#666;
                            border-radius:6px;
                            font-size:14px;
                            font-weight:bold;
                        ">

                        Currently Closed

                    </span>

                <% } %>


            </div>

        </div>


<%

        }

%>


    </div>


<%

    } else {

%>


    <div class="empty-message">

        No restaurants found.

    </div>


<%

    }

%>


</div>


</body>

</html>