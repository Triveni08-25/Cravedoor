<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>

<%@ page import="com.tap.model.Order" %>
<%@ page import="com.tap.model.OrderItem" %>
<%@ page import="com.tap.model.Menu" %>
<%@ page import="com.tap.model.Restaurant" %>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Cravedoor - Order Details</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f5f5f5;
            color: #333;
        }

        /* Header */

        .header {
            background: #e23744;
            color: white;
            padding: 18px 50px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            font-size: 28px;
            font-weight: bold;
        }

        .nav a {
            color: white;
            text-decoration: none;
            margin-left: 25px;
        }

        /* Container */

        .container {
            width: 92%;
            max-width: 1000px;
            margin: 40px auto;
        }

        .page-title {
            font-size: 30px;
            font-weight: bold;
            margin-bottom: 25px;
        }

        /* Order Card */

        .order-card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            margin-bottom: 25px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.08);
        }

        .restaurant-name {
            font-size: 24px;
            font-weight: bold;
            color: #e23744;
        }

        .restaurant-address {
            color: #777;
            margin-top: 5px;
        }

        /* Order Information */

        .order-info {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 15px;
            margin-top: 25px;
        }

        .info-box {
            background: #f8f8f8;
            padding: 15px;
            border-radius: 8px;
        }

        .info-label {
            color: #777;
            font-size: 13px;
            margin-bottom: 5px;
        }

        .info-value {
            font-weight: bold;
        }

        /* Tracking */

        .tracking {
            background: white;
            padding: 30px;
            border-radius: 12px;
            margin-bottom: 25px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.08);
        }

        .tracking-title {
            font-size: 22px;
            font-weight: bold;
            margin-bottom: 30px;
        }

        .timeline {
            display: flex;
            justify-content: space-between;
            position: relative;
        }

        .timeline::before {
            content: "";
            position: absolute;
            top: 20px;
            left: 8%;
            right: 8%;
            height: 4px;
            background: #ddd;
        }

        .step {
            position: relative;
            z-index: 1;
            text-align: center;
            width: 33%;
        }

        .circle {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: #ddd;
            margin: 0 auto 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
        }

        .step.active .circle {
            background: #e23744;
            color: white;
        }

        .step-name {
            font-size: 14px;
            font-weight: bold;
        }

        /* Items */

        .items-title {
            font-size: 22px;
            font-weight: bold;
            margin-bottom: 15px;
        }

        .item {
            display: flex;
            justify-content: space-between;
            padding: 15px 0;
            border-bottom: 1px solid #eee;
        }

        .item-name {
            font-weight: bold;
        }

        .item-details {
            color: #777;
            margin-top: 5px;
        }

        .item-total {
            font-weight: bold;
        }

        .total {
            display: flex;
            justify-content: space-between;
            margin-top: 20px;
            font-size: 22px;
            font-weight: bold;
            color: #e23744;
        }

        /* Buttons */

        .buttons {
            margin-top: 25px;
            display: flex;
            gap: 15px;
        }

        .button {
            padding: 12px 20px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: bold;
        }

        .primary {
            background: #e23744;
            color: white;
        }

        .secondary {
            border: 1px solid #e23744;
            color: #e23744;
            background: white;
        }

        /* Responsive */

        @media (max-width: 700px) {

            .header {
                padding: 18px 20px;
            }

            .nav a {
                margin-left: 10px;
            }

            .order-info {
                grid-template-columns: 1fr 1fr;
            }

            .timeline {
                flex-direction: column;
                gap: 25px;
            }

            .timeline::before {
                display: none;
            }

            .step {
                width: 100%;
            }

            .item {
                flex-direction: column;
                gap: 8px;
            }

        }

    </style>

</head>


<body>


    <!-- Header -->

    <div class="header">

        <div class="logo">
            Cravedoor
        </div>

        <div class="nav">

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
                My Orders
            </a>

        </div>

    </div>


    <div class="container">


        <div class="page-title">
            Order Details
        </div>


        <%

            Order order =
                (Order) request.getAttribute(
                    "order"
                );

            Restaurant restaurant =
                (Restaurant) request.getAttribute(
                    "restaurant"
                );

            List<OrderItem> orderItems =
                (List<OrderItem>)
                request.getAttribute(
                    "orderItems"
                );

            Map<Integer, Menu> menus =
                (Map<Integer, Menu>)
                request.getAttribute(
                    "menus"
                );

            String status =
                order.getStatus();

        %>


        <!-- Restaurant + Order Information -->

        <div class="order-card">

            <div class="restaurant-name">

                <%= restaurant != null
                    ? restaurant.getName()
                    : "Restaurant" %>

            </div>

            <div class="restaurant-address">

                <%= restaurant != null
                    ? restaurant.getAddress()
                    : "" %>

            </div>


            <div class="order-info">


                <div class="info-box">

                    <div class="info-label">
                        Order ID
                    </div>

                    <div class="info-value">
                        #<%= order.getOrderId() %>
                    </div>

                </div>


                <div class="info-box">

                    <div class="info-label">
                        Status
                    </div>

                    <div class="info-value">
                        <%= order.getStatus() %>
                    </div>

                </div>


                <div class="info-box">

                    <div class="info-label">
                        Payment
                    </div>

                    <div class="info-value">
                        <%= order.getPaymentMode() %>
                    </div>

                </div>


                <div class="info-box">

                    <div class="info-label">
                        Order Date
                    </div>

                    <div class="info-value">
                        <%= order.getOrderDate() %>
                    </div>

                </div>


            </div>

        </div>


        <!-- Order Tracking -->

        <div class="tracking">

            <div class="tracking-title">
                Order Tracking
            </div>


            <div class="timeline">


                <!-- Preparing -->

                <div class="step
                    <%= "Preparing".equals(status) ||
                        "Out for Delivery".equals(status) ||
                        "Delivered".equals(status)
                        ? "active"
                        : "" %>">

                    <div class="circle">
                        ✓
                    </div>

                    <div class="step-name">
                        Preparing
                    </div>

                </div>


                <!-- Out for Delivery -->

                <div class="step
                    <%= "Out for Delivery".equals(status) ||
                        "Delivered".equals(status)
                        ? "active"
                        : "" %>">

                    <div class="circle">
                        ✓
                    </div>

                    <div class="step-name">
                        Out for Delivery
                    </div>

                </div>


                <!-- Delivered -->

                <div class="step
                    <%= "Delivered".equals(status)
                        ? "active"
                        : "" %>">

                    <div class="circle">
                        ✓
                    </div>

                    <div class="step-name">
                        Delivered
                    </div>

                </div>


            </div>

        </div>


        <!-- Items -->

        <div class="order-card">

            <div class="items-title">
                Ordered Items
            </div>


            <%

                for (OrderItem orderItem :
                        orderItems) {

                    Menu menu =
                        menus.get(
                            orderItem.getMenuId()
                        );

            %>


            <div class="item">


                <div>

                    <div class="item-name">

                        <%= menu != null
                            ? menu.getItemName()
                            : "Menu Item" %>

                    </div>


                    <div class="item-details">

                        ₹<%= menu != null
                            ? menu.getPrice()
                            : 0 %>

                        ×

                        <%= orderItem.getQuantity() %>

                    </div>

                </div>


                <div class="item-total">

                    ₹<%= String.format(
                            "%.2f",
                            orderItem.getItemTotal()
                        ) %>

                </div>


            </div>


            <%

                }

            %>


            <div class="total">

                <span>
                    Total Amount
                </span>

                <span>
                    ₹<%= String.format(
                            "%.2f",
                            order.getTotalAmount()
                        ) %>
                </span>

            </div>


        </div>


        <!-- Buttons -->

        <div class="buttons">

            <a href="orders"
               class="button primary">

                My Orders

            </a>


            <a href="restaurant"
               class="button secondary">

                Order More

            </a>

        </div>


    </div>


</body>

</html>