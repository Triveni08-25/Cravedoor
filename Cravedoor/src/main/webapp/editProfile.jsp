<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.tap.model.User" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Cravedoor - Edit Profile</title>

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
    background-color: white;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 60px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.08);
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
}

/* Container */

.edit-container {
    width: 90%;
    max-width: 600px;
    margin: 45px auto;
}

.edit-container h1 {
    text-align: center;
    color: #e23744;
    margin-bottom: 30px;
}

/* Card */

.edit-card {
    background-color: white;
    padding: 35px;
    border-radius: 12px;
    box-shadow: 0 3px 12px rgba(0,0,0,0.10);
}

/* Form */

.form-group {
    margin-bottom: 20px;
}

.form-group label {
    display: block;
    margin-bottom: 7px;
    font-weight: bold;
    color: #555;
}

.form-group input {
    width: 100%;
    padding: 12px;
    border: 1px solid #ddd;
    border-radius: 6px;
    font-size: 14px;
    outline: none;
}

.form-group input:focus {
    border-color: #e23744;
}

/* Buttons */

.button-container {
    text-align: center;
    margin-top: 25px;
}

.update-btn {
    padding: 12px 25px;
    border: none;
    border-radius: 6px;
    background-color: #e23744;
    color: white;
    font-size: 15px;
    font-weight: bold;
    cursor: pointer;
}

.update-btn:hover {
    background-color: #c91f2d;
}

.cancel-btn {
    display: inline-block;
    margin-left: 10px;
    padding: 11px 25px;
    border-radius: 6px;
    background-color: #555;
    color: white;
    text-decoration: none;
    font-size: 15px;
    font-weight: bold;
}

.cancel-btn:hover {
    background-color: #333;
}

/* Message */

.message {
    text-align: center;
    color: #e23744;
    margin-bottom: 15px;
}

/* Responsive */

@media (max-width: 600px) {

    .navbar {
        padding: 0 20px;
    }

    .nav-links {
        gap: 12px;
    }

    .nav-links a {
        font-size: 13px;
    }

    .edit-container {
        width: 94%;
    }

    .edit-card {
        padding: 25px;
    }
}

</style>

</head>

<body>

<%
    User loggedInUser = (User) session.getAttribute("LoggedInuser");
%>

<!-- Navbar -->

<div class="navbar">

    <div class="logo">
        Cravedoor
    </div>

    <div class="nav-links">

        <a href="restaurant">Restaurants</a>

        <a href="cart.jsp">Cart</a>

        <a href="orders">Orders</a>

        <a href="profile.jsp" class="profile-icon" title="My Profile">
            👤
        </a>

    </div>

</div>


<!-- Edit Profile -->

<div class="edit-container">

    <h1>Edit Profile</h1>

<%
    if (loggedInUser != null) {
%>

    <div class="edit-card">

        <form action="editProfile" method="post">

            <input type="hidden"
                   name="userId"
                   value="<%= loggedInUser.getUserId() %>">


            <div class="form-group">

                <label>Username</label>

                <input type="text"
                       name="username"
                       value="<%= loggedInUser.getUsername() %>"
                       required>

            </div>


            <div class="form-group">

                <label>Email</label>

                <input type="email"
                       name="email"
                       value="<%= loggedInUser.getEmail() %>"
                       required>

            </div>


            <div class="form-group">

                <label>Phone</label>

                <input type="text"
                       name="phone"
                       value="<%= loggedInUser.getPhone() %>"
                       required>

            </div>


            <div class="form-group">

                <label>Address</label>

                <input type="text"
                       name="address"
                       value="<%= loggedInUser.getAddress() %>"
                       required>

            </div>


            <div class="form-group">

                <label>Password</label>

                <input type="password"
                       name="password"
                       value="<%= loggedInUser.getPassword() %>"
                       required>

            </div>


            <div class="button-container">

                <button type="submit" class="update-btn">
                    Update Profile
                </button>

                <a href="profile.jsp" class="cancel-btn">
                    Cancel
                </a>

            </div>

        </form>

    </div>

<%
    } else {
%>

    <div class="edit-card">

        <p class="message">
            Please login to edit your profile.
        </p>

        <div class="button-container">

            <a href="login.jsp" class="update-btn">
                Login
            </a>

        </div>

    </div>

<%
    }
%>

</div>

</body>
</html>