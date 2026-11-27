<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <title>Cravedoor - Payment</title>

    <style>

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f5f5f5;
        }

        .header {
            background: #e23744;
            color: white;
            padding: 20px 50px;
            font-size: 28px;
            font-weight: bold;
        }

        .payment-container {
            width: 500px;
            margin: 50px auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
        }

        .payment-option {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
        }

        input {
            width: 100%;
            padding: 12px;
            box-sizing: border-box;
            border: 1px solid #ccc;
            border-radius: 6px;
        }

        .pay-button {
            width: 100%;
            padding: 14px;
            margin-top: 20px;
            background: #e23744;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 17px;
            font-weight: bold;
            cursor: pointer;
        }

        .pay-button:hover {
            background: #c82333;
        }

        .back-button {
            display: block;
            text-align: center;
            margin-top: 15px;
            color: #e23744;
            text-decoration: none;
        }

    </style>

</head>

<body>

    <div class="header">
        Cravedoor
    </div>

    <div class="payment-container">

        <h2>Online Payment</h2>

        <form action="payment" method="post">

            <div class="payment-option">

                <label>UPI ID</label>

                <input type="text"
                       name="upiId"
                       placeholder="example@upi"
                       required>

            </div>

            <button type="submit"
                    class="pay-button">
                Pay Now
            </button>

        </form>

        <a href="checkout"
           class="back-button">
            ← Back to Checkout
        </a>

    </div>

</body>
</html>