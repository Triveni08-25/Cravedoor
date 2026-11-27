<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.tap.model.User" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Cravedoor - Profile</title>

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
    background-color: #fff;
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

/* Profile Container */

.profile-container {
    width: 90%;
    max-width: 700px;
    margin: 50px auto;
}

/* Heading */

.profile-container h1 {
    text-align: center;
    color: #e23744;
    margin-bottom: 30px;
}

/* Profile Card */

.profile-card {
    background-color: white;
    padding: 35px;
    border-radius: 12px;
    box-shadow: 0 3px 12px rgba(0,0,0,0.10);
}

/* Profile Image */

.profile-image {
    width: 90px;
    height: 90px;
    border-radius: 50%;
    background-color: #e23744;
    color: white;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 42px;
    margin: 0 auto 25px;
}

/* Details */

.profile-details {
    margin-top: 10px;
}

.detail-row {
    display: flex;
    justify-content: space-between;
    padding: 16px 5px;
    border-bottom: 1px solid #eee;
}

.detail-label {
    font-weight: bold;
    color: #555;
}

.detail-value {
    color: #333;
}

/* Buttons */

.button-container {
    text-align: center;
    margin-top: 30px;
}

.edit-btn,
.logout-btn {
    display: inline-block;
    padding: 11px 22px;
    border-radius: 6px;
    text-decoration: none;
    font-size: 14px;
    font-weight: bold;
    margin: 5px;
}

.edit-btn {
    background-color: #e23744;
    color: white;
}

.edit-btn:hover {
    background-color: #c91f2d;
}

.logout-btn {
    background-color: #333;
    color: white;
}

.logout-btn:hover {
    background-color: #555;
}

/* Not Logged In */

.login-message {
    background-color: white;
    padding: 40px;
    text-align: center;
    border-radius: 12px;
    box-shadow: 0 3px 12px rgba(0,0,0,0.10);
}

.login-message p {
    margin-bottom: 20px;
    color: #777;
}

.login-btn {
    display: inline-block;
    padding: 10px 20px;
    background-color: #e23744;
    color: white;
    text-decoration: none;
    border-radius: 6px;
    font-weight: bold;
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

    .profile-container {
        width: 94%;
    }

    .profile-card {
        padding: 25px;
    }

    .detail-row {
        flex-direction: column;
        gap: 5px;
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


<!-- Profile -->

<div class="profile-container">

    <h1>My Profile</h1>

<%
    if (loggedInUser != null) {
%>

    <div class="profile-card">

        <div class="profile-image">
            👤
        </div>

        <div class="profile-details">

            <div class="detail-row">
                <span class="detail-label">Username</span>
                <span class="detail-value">
                    <%= loggedInUser.getUsername() %>
                </span>
            </div>

            <div class="detail-row">
                <span class="detail-label">Email</span>
                <span class="detail-value">
                    <%= loggedInUser.getEmail() %>
                </span>
            </div>

            <div class="detail-row">
                <span class="detail-label">Phone</span>
                <span class="detail-value">
                    <%= loggedInUser.getPhone() %>
                </span>
            </div>

            <div class="detail-row">
                <span class="detail-label">Address</span>
                <span class="detail-value">
                    <%= loggedInUser.getAddress() %>
                </span>
            </div>

            <div class="detail-row">
                <span class="detail-label">Role</span>
                <span class="detail-value">
                    <%= loggedInUser.getRole() %>
                </span>
            </div>

        </div>

        <div class="button-container">

            <a href="editProfile.jsp" class="edit-btn">
                Edit Profile
            </a>

            <a href="logout" class="logout-btn">
                Logout
            </a>

        </div>

    </div>

<%
    } else {
%>

    <div class="login-message">

        <p>Please login to view your profile.</p>

        <a href="login.jsp" class="login-btn">
            Login
        </a>

    </div>

<%
    }
%>

</div>

</body>
</html>