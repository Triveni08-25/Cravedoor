<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.tap.model.Order" %>
<%@ page import="com.tap.model.Restaurant" %>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Cravedoor - My Orders</title>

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


        /* Header */

        .header {
            background-color: white;
            padding: 18px 60px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        }

        .header-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            color: #e23744;
            font-size: 28px;
            font-weight: bold;
        }

        .home-link {
            text-decoration: none;
            color: #555;
            font-weight: bold;
        }

        .home-link:hover {
            color: #e23744;
        }


        /* Container */

        .container {
            width: 90%;
            max-width: 900px;
            margin: 40px auto;
        }


        .page-title {
            margin-bottom: 25px;
        }

        .page-title h2 {
            font-size: 28px;
            color: #222;
        }

        .page-title p {
            margin-top: 6px;
            color: #777;
        }


        /* Order card */

        .order-card {
            background-color: white;
            border-radius: 12px;
            padding: 24px;
            margin-bottom: 18px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.08);
        }


        .order-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-bottom: 15px;
            border-bottom: 1px solid #eeeeee;
            margin-bottom: 18px;
        }


        .order-id {
            font-size: 19px;
            font-weight: bold;
            color: #222;
        }


        .status {
            background-color: #fff3cd;
            color: #856404;
            padding: 6px 13px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: bold;
        }


        /* Restaurant */

        .restaurant-name {
            font-size: 20px;
            font-weight: bold;
            color: #222;
            margin-bottom: 5px;
        }

        .restaurant-address {
            color: #777;
            font-size: 14px;
            margin-bottom: 18px;
        }


        /* Details */

        .details {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
        }


        .detail-box {
            background-color: #fafafa;
            padding: 13px;
            border-radius: 7px;
        }


        .label {
            display: block;
            color: #888;
            font-size: 13px;
            margin-bottom: 5px;
        }


        .value {
            color: #222;
            font-weight: bold;
            font-size: 14px;
        }


        .amount {
            color: #e23744;
            font-size: 18px;
        }


        /* Button */

        .details-button {
            display: inline-block;
            margin-top: 20px;
            padding: 11px 20px;
            background-color: #e23744;
            color: white;
            text-decoration: none;
            border-radius: 7px;
            font-size: 14px;
            font-weight: bold;
        }


        .details-button:hover {
            background-color: #c91f2d;
        }


        /* Empty */

        .empty-box {
            background-color: white;
            padding: 50px;
            border-radius: 12px;
            text-align: center;
            box-shadow: 0 3px 12px rgba(0,0,0,0.08);
        }

        .empty-box h3 {
            color: #555;
            margin-bottom: 10px;
        }

        .empty-box p {
            color: #777;
        }


        /* Mobile */

        @media (max-width: 600px) {

            .header {
                padding: 18px 20px;
            }

            .container {
                width: 94%;
                margin: 25px auto;
            }

            .order-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 10px;
            }

            .details {
                grid-template-columns: 1fr;
            }

        }

    </style>

</head>


<body>


<%
    List<Order> orders =
            (List<Order>) request.getAttribute("orders");

    List<Restaurant> restaurants =
            (List<Restaurant>) request.getAttribute("restaurants");
%>


<!-- Header -->

<div class="header">

    <div class="header-content">

        <div class="logo">
            Cravedoor
        </div>

        <a href="restaurant"
           class="home-link">
            Restaurants
        </a>

    </div>

</div>


<!-- Main -->

<div class="container">


    <div class="page-title">

        <h2>
            My Orders
        </h2>

        <p>
            View your previous orders and their details
        </p>

    </div>


<%
    if (orders != null && !orders.isEmpty()) {

        for (int i = 0;
             i < orders.size();
             i++) {

            Order order =
                    orders.get(i);

            Restaurant restaurant = null;

            if (restaurants != null &&
                i < restaurants.size()) {

                restaurant =
                        restaurants.get(i);
            }
%>


    <!-- Order Card -->

    <div class="order-card">


        <div class="order-header">

            <div class="order-id">

                Order #<%= order.getOrderId() %>

            </div>


            <div class="status">

                <%= order.getStatus() %>

            </div>

        </div>


        <!-- Restaurant -->

        <div class="restaurant-name">

            <% if (restaurant != null) { %>

                <%= restaurant.getName() %>

            <% } else { %>

                Restaurant

            <% } %>

        </div>


        <div class="restaurant-address">

            📍

            <% if (restaurant != null) { %>

                <%= restaurant.getAddress() %>

            <% } else { %>

                Address not available

            <% } %>

        </div>


        <!-- Details -->

        <div class="details">


            <div class="detail-box">

                <span class="label">
                    Order Date
                </span>

                <span class="value">

                    <%= order.getOrderDate() %>

                </span>

            </div>


            <div class="detail-box">

                <span class="label">
                    Payment
                </span>

                <span class="value">

                    <%= order.getPaymentMode() %>

                </span>

            </div>


            <div class="detail-box">

                <span class="label">
                    Total Amount
                </span>

                <span class="value amount">

                    ₹<%= String.format(
                            "%.2f",
                            order.getTotalAmount()) %>

                </span>

            </div>


        </div>


        <!-- View Details -->

        <a href="orderDetails?orderId=<%= order.getOrderId() %>"
           class="details-button">

            View Order Details →

        </a>


    </div>


<%
        }

    } else {
%>


    <div class="empty-box">

        <h3>
            No Orders Yet
        </h3>

        <p>
            Your placed orders will appear here.
        </p>

    </div>


<%
    }
%>


</div>


</body>

</html>