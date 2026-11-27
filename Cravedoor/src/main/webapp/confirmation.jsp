<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.tap.model.Order" %>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Cravedoor - Order Confirmation</title>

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
            padding: 20px 60px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
        }

        .header h1 {
            color: #e23744;
            font-size: 28px;
        }

        .header p {
            margin-top: 5px;
            color: #777;
        }


        /* Main container */

        .container {
            width: 90%;
            max-width: 850px;
            margin: 45px auto;
        }


        /* Success box */

        .success-box {
            background-color: white;
            padding: 35px;
            border-radius: 12px;
            box-shadow: 0 3px 12px rgba(0, 0, 0, 0.10);
        }

        .success-section {
            text-align: center;
            padding-bottom: 30px;
            border-bottom: 1px solid #eeeeee;
        }

        .success-icon {
            font-size: 55px;
            margin-bottom: 10px;
        }

        .success-section h2 {
            color: #28a745;
            font-size: 28px;
            margin-bottom: 8px;
        }

        .success-section p {
            color: #777;
            font-size: 15px;
        }


        /* Orders */

        .orders-section {
            margin-top: 30px;
        }

        .orders-title {
            font-size: 21px;
            font-weight: bold;
            color: #222;
            margin-bottom: 18px;
        }


        /* Order card */

        .order-card {
            background-color: #fafafa;
            border: 1px solid #eeeeee;
            border-radius: 10px;
            padding: 22px;
            margin-bottom: 18px;
        }

        .order-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-bottom: 15px;
            border-bottom: 1px solid #eeeeee;
            margin-bottom: 15px;
        }

        .order-id {
            font-size: 19px;
            font-weight: bold;
            color: #222;
        }

        .status {
            background-color: #fff3cd;
            color: #856404;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: bold;
        }


        /* Order details */

        .detail-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 12px;
        }

        .detail-label {
            color: #777;
            font-size: 14px;
        }

        .detail-value {
            color: #222;
            font-size: 14px;
            font-weight: bold;
        }

        .amount {
            color: #e23744;
            font-size: 18px;
        }


        /* Buttons */

        .buttons {
            text-align: center;
            margin-top: 30px;
        }

        .btn {
            display: inline-block;
            padding: 12px 25px;
            margin: 5px;
            border-radius: 7px;
            text-decoration: none;
            font-size: 15px;
            font-weight: bold;
        }

        .restaurants-btn {
            background-color: #e23744;
            color: white;
        }

        .orders-btn {
            background-color: #333;
            color: white;
        }

        .restaurants-btn:hover {
            background-color: #c91f2d;
        }

        .orders-btn:hover {
            background-color: #111;
        }


        /* Empty */

        .empty-message {
            text-align: center;
            padding: 30px;
            color: #777;
        }


        /* Mobile */

        @media (max-width: 600px) {

            .header {
                padding: 20px;
            }

            .container {
                width: 94%;
                margin: 25px auto;
            }

            .success-box {
                padding: 22px;
            }

            .order-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 10px;
            }

            .detail-row {
                flex-direction: column;
                gap: 4px;
            }

        }

    </style>

</head>


<body>


<%
    List<Order> orders =
        (List<Order>) request.getAttribute("orders");
%>


<!-- Header -->

<div class="header">

    <h1>Cravedoor</h1>

    <p>Your food is on the way!</p>

</div>


<!-- Main -->

<div class="container">

    <div class="success-box">


        <!-- Success -->

        <div class="success-section">

            <div class="success-icon">
                ✅
            </div>

            <h2>Order Placed Successfully!</h2>

            <p>
                Thank you for ordering with Cravedoor.
            </p>

        </div>


<%
    if (orders != null && !orders.isEmpty()) {
%>


        <!-- Orders -->

        <div class="orders-section">

            <div class="orders-title">
                Your Orders
            </div>


<%
        for (Order order : orders) {
%>


            <div class="order-card">


                <!-- Order header -->

                <div class="order-header">

                    <div class="order-id">
                        Order #<%= order.getOrderId() %>
                    </div>

                    <div class="status">
                        <%= order.getStatus() %>
                    </div>

                </div>


                <!-- Restaurant -->

                <div class="detail-row">

                    <span class="detail-label">
                        Restaurant ID
                    </span>

                    <span class="detail-value">
                        <%= order.getRestaurantId() %>
                    </span>

                </div>


                <!-- Payment -->

                <div class="detail-row">

                    <span class="detail-label">
                        Payment Method
                    </span>

                    <span class="detail-value">
                        <%= order.getPaymentMode() %>
                    </span>

                </div>


                <!-- Date -->

                <div class="detail-row">

                    <span class="detail-label">
                        Order Date
                    </span>

                    <span class="detail-value">
                        <%= order.getOrderDate() %>
                    </span>

                </div>


                <!-- Total -->

                <div class="detail-row">

                    <span class="detail-label">
                        Total Amount
                    </span>

                    <span class="detail-value amount">
                        ₹<%= String.format("%.2f",
                                order.getTotalAmount()) %>
                    </span>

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

            <p>
                No order information available.
            </p>

        </div>


<%
    }
%>


        <!-- Buttons -->

        <div class="buttons">

            <a href="orders"
               class="btn orders-btn">
                View My Orders
            </a>

            <a href="restaurant"
               class="btn restaurants-btn">
                Continue Shopping
            </a>

        </div>


    </div>

</div>


</body>

</html>