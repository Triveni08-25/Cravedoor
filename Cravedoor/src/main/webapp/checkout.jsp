<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.Map" %>
<%@ page import="java.util.List" %>
<%@ page import="com.tap.model.Cart" %>
<%@ page import="com.tap.model.CartItem" %>
<%@ page import="com.tap.model.Restaurant" %>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <title>Cravedoor - Checkout</title>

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
            font-size: 15px;
        }

        .nav a:hover {
            text-decoration: underline;
        }

        /* Main */

        .container {
            width: 90%;
            max-width: 1000px;
            margin: 40px auto;
        }

        .page-title {
            font-size: 30px;
            margin-bottom: 25px;
            font-weight: bold;
        }

        /* Restaurant Card */

        .restaurant-card {
            background: white;
            border-radius: 12px;
            padding: 25px;
            margin-bottom: 25px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.08);
        }

        .restaurant-name {
            font-size: 22px;
            font-weight: bold;
            color: #e23744;
            margin-bottom: 5px;
        }

        .restaurant-address {
            color: #777;
            margin-bottom: 20px;
        }

        /* Items */

        .item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid #eee;
            padding: 15px 0;
        }

        .item:last-child {
            border-bottom: none;
        }

        .item-name {
            font-size: 17px;
            font-weight: bold;
        }

        .item-details {
            color: #777;
            margin-top: 5px;
            font-size: 14px;
        }

        .item-total {
            font-weight: bold;
            font-size: 16px;
        }

        .restaurant-total {
            text-align: right;
            margin-top: 20px;
            font-size: 18px;
            font-weight: bold;
        }

        /* Summary */

        .summary {
            background: white;
            border-radius: 12px;
            padding: 25px;
            margin-top: 30px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.08);
        }

        .summary-title {
            font-size: 22px;
            font-weight: bold;
            margin-bottom: 20px;
        }

        .summary-row {
            display: flex;
            justify-content: space-between;
            padding: 12px 0;
            border-bottom: 1px solid #eee;
        }

        .summary-row:last-child {
            border-bottom: none;
        }

        .grand-total {
            font-size: 22px;
            font-weight: bold;
            color: #e23744;
            margin-top: 10px;
        }

        /* Payment */

        .payment-section {
            background: white;
            border-radius: 12px;
            padding: 25px;
            margin-top: 25px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.08);
        }

        .payment-title {
            font-size: 22px;
            font-weight: bold;
            margin-bottom: 20px;
        }

        .payment-option {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 15px;
            border: 1px solid #ddd;
            border-radius: 8px;
            margin-bottom: 12px;
            cursor: pointer;
        }

        .payment-option:hover {
            border-color: #e23744;
        }

        .payment-option input {
            width: auto;
            cursor: pointer;
        }

        .payment-option span {
            font-size: 16px;
        }

        /* Buttons */

        .place-order-btn {
            width: 100%;
            background: #e23744;
            color: white;
            border: none;
            padding: 16px;
            margin-top: 25px;
            border-radius: 8px;
            font-size: 18px;
            font-weight: bold;
            cursor: pointer;
        }

        .place-order-btn:hover {
            background: #c82333;
        }

        .back-btn {
            display: block;
            text-align: center;
            margin-top: 15px;
            color: #e23744;
            text-decoration: none;
            font-weight: bold;
        }

        .back-btn:hover {
            text-decoration: underline;
        }

        /* Empty Cart */

        .empty-message {
            background: white;
            padding: 40px;
            text-align: center;
            border-radius: 12px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.08);
        }

        /* Responsive */

        @media (max-width: 700px) {

            .header {
                padding: 18px 20px;
            }

            .nav a {
                margin-left: 10px;
            }

            .container {
                width: 94%;
            }

            .item {
                flex-direction: column;
                align-items: flex-start;
                gap: 8px;
            }

            .item-total {
                align-self: flex-end;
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
                Orders
            </a>

        </div>

    </div>


    <div class="container">

        <div class="page-title">
            Order Summary
        </div>


        <%
            Cart cart =
                (Cart) request.getAttribute("cart");

            Map<Integer, Restaurant> restaurants =
                (Map<Integer, Restaurant>)
                request.getAttribute("restaurants");

            int totalItems = 0;

            if (cart != null) {

                for (CartItem cartItem :
                        cart.getItems()) {

                    totalItems +=
                        cartItem.getQuantity();
                }
            }
        %>


        <% if (cart == null ||
               cart.getItems().isEmpty()) { %>


            <div class="empty-message">

                <h2>Your cart is empty</h2>

                <p>
                    Please add some delicious food
                    before proceeding to checkout.
                </p>

                <a href="restaurant"
                   class="back-btn">
                    Browse Restaurants
                </a>

            </div>


        <% } else { %>


            <!-- Restaurant-wise Orders -->

            <%
                for (Map.Entry<Integer, Restaurant> entry :
                        restaurants.entrySet()) {

                    int restaurantId =
                        entry.getKey();

                    Restaurant restaurant =
                        entry.getValue();

                    double restaurantTotal = 0;
            %>


            <div class="restaurant-card">

                <div class="restaurant-name">

                    <%= restaurant.getName() %>

                </div>

                <div class="restaurant-address">

                    <%= restaurant.getAddress() %>

                </div>


                <%
                    for (CartItem cartItem :
                            cart.getItems()) {

                        if (cartItem.getMenu()
                                .getRestaurantId()
                                == restaurantId) {

                            restaurantTotal +=
                                cartItem.getSubtotal();
                %>


                <div class="item">

                    <div>

                        <div class="item-name">

                            <%= cartItem.getMenu()
                                    .getItemName() %>

                        </div>

                        <div class="item-details">

                            ₹<%= cartItem.getMenu()
                                    .getPrice() %>
                            ×
                            <%= cartItem.getQuantity() %>

                        </div>

                    </div>


                    <div class="item-total">

                        ₹<%= String.format(
                                "%.2f",
                                cartItem.getSubtotal()
                            ) %>

                    </div>

                </div>


                <%
                        }
                    }
                %>


                <div class="restaurant-total">

                    Restaurant Total:
                    ₹<%= String.format(
                            "%.2f",
                            restaurantTotal
                        ) %>

                </div>

            </div>


            <%
                }
            %>


            <!-- Order Summary -->

            <div class="summary">

                <div class="summary-title">
                    Order Summary
                </div>


                <div class="summary-row">

                    <span>
                        Total Items
                    </span>

                    <span>
                        <%= totalItems %>
                    </span>

                </div>


                <div class="summary-row">

                    <span>
                        Number of Restaurants
                    </span>

                    <span>
                        <%= restaurants.size() %>
                    </span>

                </div>


                <div class="summary-row grand-total">

                    <span>
                        Grand Total
                    </span>

                    <span>
                        ₹<%= String.format(
                                "%.2f",
                                cart.getTotal()
                            ) %>
                    </span>

                </div>

            </div>


            <!-- Payment Method -->

            <div class="payment-section">

                <div class="payment-title">
                    Payment Method
                </div>


                <label class="payment-option">

                    <input type="radio"
                           name="selectedPaymentMode"
                           value="Cash on Delivery"
                           checked>

                    <span>
                        💵 Cash on Delivery
                    </span>

                </label>


                <label class="payment-option">

                    <input type="radio"
                           name="selectedPaymentMode"
                           value="Online Payment">

                    <span>
                        💳 Pay Online
                    </span>

                </label>

            </div>


            <!-- Place Order -->

            <form action="checkout"
                  method="post">

                <input type="hidden"
                       name="action"
                       value="placeOrder">


                <input type="hidden"
                       name="paymentMode"
                       id="paymentMode">


                <button type="submit"
                        class="place-order-btn">

                    Place Order

                </button>

            </form>


            <a href="cart"
               class="back-btn">

                ← Back to Cart

            </a>


        <% } %>

    </div>


    <!-- Payment JavaScript -->

    <script>

        const paymentOptions =
            document.querySelectorAll(
                'input[name="selectedPaymentMode"]'
            );

        const paymentModeInput =
            document.getElementById(
                "paymentMode"
            );


        function updatePaymentMode() {

            paymentOptions.forEach(
                function(option) {

                    if (option.checked) {

                        paymentModeInput.value =
                            option.value;
                    }

                }
            );
        }


        updatePaymentMode();


        paymentOptions.forEach(
            function(option) {

                option.addEventListener(
                    "change",
                    updatePaymentMode
                );

            }
        );

    </script>


</body>
</html>