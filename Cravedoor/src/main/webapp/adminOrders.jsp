<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.tap.model.Order" %>
<%@ page import="com.tap.model.Restaurant" %>
<%@ page import="com.tap.DaoImpl.RestaurantDaoImpl" %>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Cravedoor - Admin Orders</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f5f5f5;
        }

        .header {
            background: #e23744;
            color: white;
            padding: 20px 50px;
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

        .container {
            width: 92%;
            max-width: 1200px;
            margin: 40px auto;
        }

        h1 {
            margin-bottom: 25px;
        }

        .order-card {
            background: white;
            padding: 25px;
            margin-bottom: 20px;
            border-radius: 12px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.08);
        }

        .order-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
        }

        .order-id {
            font-size: 20px;
            font-weight: bold;
        }

        .restaurant {
            color: #e23744;
            font-weight: bold;
            font-size: 18px;
        }

        .details {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 15px;
            margin: 20px 0;
        }

        .detail-box {
            background: #f8f8f8;
            padding: 15px;
            border-radius: 8px;
        }

        .label {
            color: #777;
            font-size: 13px;
            margin-bottom: 5px;
        }

        .value {
            font-weight: bold;
        }

        .status-form {
            display: flex;
            gap: 10px;
            align-items: center;
        }

        select {
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 14px;
        }

        .update-btn {
            padding: 10px 18px;
            background: #e23744;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
        }

        .update-btn:hover {
            background: #c82333;
        }

        .empty {
            background: white;
            padding: 40px;
            text-align: center;
            border-radius: 12px;
        }

        @media (max-width: 800px) {

            .details {
                grid-template-columns: 1fr 1fr;
            }

            .header {
                padding: 20px;
            }

        }

    </style>

</head>

<body>


    <div class="header">

        <div class="logo">
            Cravedoor Admin
        </div>

        <div class="nav">

            <a href="restaurant">
                Restaurants
            </a>

            <a href="orders">
                My Orders
            </a>

            <a href="logout">
                Logout
            </a>

        </div>

    </div>


    <div class="container">

        <h1>
            Manage Orders
        </h1>


        <%
            List<Order> orders =
                (List<Order>) request.getAttribute(
                    "orders"
                );

            RestaurantDaoImpl restaurantDao =
                (RestaurantDaoImpl) request.getAttribute(
                    "restaurantDao"
                );
        %>


        <% if (orders == null ||
               orders.isEmpty()) { %>


            <div class="empty">

                <h2>No Orders Found</h2>

                <p>
                    There are no customer orders yet.
                </p>

            </div>


        <% } else { %>


            <% for (Order order : orders) {

                Restaurant restaurant =
                    restaurantDao.getRestaurant(
                        order.getRestaurantId()
                    );
            %>


            <div class="order-card">

                <div class="order-header">

                    <div class="order-id">

                        Order #<%= order.getOrderId() %>

                    </div>

                    <div class="restaurant">

                        <%= restaurant != null
                            ? restaurant.getName()
                            : "Restaurant" %>

                    </div>

                </div>


                <div class="details">


                    <div class="detail-box">

                        <div class="label">
                            User ID
                        </div>

                        <div class="value">

                            <%= order.getUserId() %>

                        </div>

                    </div>


                    <div class="detail-box">

                        <div class="label">
                            Order Date
                        </div>

                        <div class="value">

                            <%= order.getOrderDate() %>

                        </div>

                    </div>


                    <div class="detail-box">

                        <div class="label">
                            Payment
                        </div>

                        <div class="value">

                            <%= order.getPaymentMode() %>

                        </div>

                    </div>


                    <div class="detail-box">

                        <div class="label">
                            Total
                        </div>

                        <div class="value">

                            ₹<%= String.format(
                                "%.2f",
                                order.getTotalAmount()
                            ) %>

                        </div>

                    </div>


                </div>


                <!-- Update Status -->

                <form action="adminOrders"
                      method="post"
                      class="status-form">


                    <input type="hidden"
                           name="orderId"
                           value="<%= order.getOrderId() %>">


                    <select name="status">


                        <option value="Preparing"
                            <%= "Preparing".equals(
                                order.getStatus())
                                ? "selected"
                                : "" %>>

                            Preparing

                        </option>


                        <option value="Out for Delivery"
                            <%= "Out for Delivery".equals(
                                order.getStatus())
                                ? "selected"
                                : "" %>>

                            Out for Delivery

                        </option>


                        <option value="Delivered"
                            <%= "Delivered".equals(
                                order.getStatus())
                                ? "selected"
                                : "" %>>

                            Delivered

                        </option>


                    </select>


                    <button type="submit"
                            class="update-btn">

                        Update Status

                    </button>


                </form>


            </div>


            <% } %>


        <% } %>


    </div>

</body>

</html>