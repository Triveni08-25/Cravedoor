<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.tap.model.User" %>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Cravedoor - Home</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #ffffff;
            color: #222;
            overflow-x: hidden;
        }


        /* ================= HEADER ================= */

        .header {
            background: #e23744;
            height: 75px;
            padding: 0 9%;
            display: flex;
            align-items: center;
            color: white;
        }

        .nav {
            width: 100%;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .logo {
            font-size: 31px;
            font-weight: bold;
            color: white;
            font-style: italic;
        }

        .nav-links {
            display: flex;
            align-items: center;
            gap: 35px;
        }

        .nav-links a {
            color: white;
            text-decoration: none;
            font-size: 16px;
            font-weight: bold;
        }

        .nav-links a:hover {
            opacity: 0.8;
        }

        .active {
            border-bottom: 3px solid white;
            padding-bottom: 8px;
        }

        .login-btn {
            border: 2px solid white;
            padding: 9px 20px;
            border-radius: 25px;
        }


        /* ================= HERO ================= */

        .hero {
            min-height: 485px;
            position: relative;
            overflow: hidden;

            background:
                linear-gradient(
                    110deg,
                    #fff8ef,
                    #fff4e8,
                    #fff
                );

            display: flex;
            align-items: center;

            padding: 45px 9%;
        }


        /* Background circles */

        .circle-one {
            position: absolute;
            width: 350px;
            height: 350px;
            background: rgba(226,55,68,0.07);
            border-radius: 50%;
            top: -170px;
            left: -100px;
        }

        .circle-two {
            position: absolute;
            width: 450px;
            height: 450px;
            background: rgba(255,170,70,0.08);
            border-radius: 50%;
            bottom: -300px;
            right: 100px;
        }


        /* ================= HERO TEXT ================= */

        .hero-content {
            width: 44%;
            position: relative;
            z-index: 10;

            animation: slideLeft 1s ease;
        }

        .small-title {
            color: #e23744;
            font-size: 16px;
            font-weight: bold;
            letter-spacing: 2px;
            margin-bottom: 12px;
        }

        .hero h1 {
            font-size: 58px;
            line-height: 1.08;
            margin-bottom: 20px;
            color: #202b36;
        }

        .hero h1 span {
            color: #e23744;
        }

        .hero-text {
            color: #555;
            font-size: 18px;
            line-height: 1.6;
            margin-bottom: 25px;
            max-width: 480px;
        }


        /* ================= SEARCH ================= */

        .search-box {
            width: 500px;
            max-width: 100%;
            height: 55px;
            background: white;
            border-radius: 30px;
            display: flex;
            align-items: center;
            overflow: hidden;
            box-shadow: 0 5px 20px rgba(0,0,0,0.12);
        }

        .search-box input {
            flex: 1;
            border: none;
            outline: none;
            padding: 0 20px;
            font-size: 15px;
        }

        .search-button {
            height: 100%;
            width: 120px;
            border: none;
            background: #e23744;
            color: white;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
        }

        .search-button:hover {
            background: #c91f2d;
        }


        /* ================= HERO FOOD AREA ================= */

        .food-area {
            position: absolute;
            right: 4%;
            width: 54%;
            height: 100%;
            top: 0;
        }


        /* Main Biryani */

        .main-food {
            position: absolute;
            width: 360px;
            height: 360px;
            object-fit: cover;
            border-radius: 50%;

            right: 22%;
            top: 65px;

            border: 10px solid rgba(255,255,255,0.8);

            box-shadow:
                0 15px 35px rgba(0,0,0,0.2);

            animation: mainFoodFloat 4s ease-in-out infinite;
        }


        /* Floating food */

        .floating-food {
            position: absolute;
            object-fit: cover;
            border-radius: 50%;

            border: 7px solid white;

            box-shadow:
                0 10px 25px rgba(0,0,0,0.18);
        }


        /* Pizza */

        .pizza {
            width: 150px;
            height: 150px;

            top: 25px;
            left: 3%;

            animation:
                floatOne 4s ease-in-out infinite;
        }


        /* Burger */

        .burger {
            width: 150px;
            height: 150px;

            top: 30px;
            right: 3%;

            animation:
                floatTwo 4.5s ease-in-out infinite;
        }


        /* Fries */

        .fries {
            width: 130px;
            height: 130px;

            bottom: 30px;
            right: 3%;

            animation:
                floatThree 4s ease-in-out infinite;
        }


        /* Salad */

        .salad {
            width: 120px;
            height: 120px;

            bottom: 25px;
            left: 8%;

            animation:
                floatFour 4.5s ease-in-out infinite;
        }


        /* Decorative ingredients */

        .leaf {
            position: absolute;
            font-size: 30px;
            animation: leafFloat 5s ease-in-out infinite;
        }

        .leaf-one {
            top: 100px;
            right: 45%;
        }

        .leaf-two {
            top: 250px;
            right: 7%;
        }

        .leaf-three {
            bottom: 80px;
            right: 42%;
        }


        /* ================= CATEGORIES ================= */

        .popular {
            width: 82%;
            margin: 30px auto 0;
            padding: 10px 0 40px;
        }

        .popular-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 22px;
        }

        .popular-header h2 {
            font-size: 29px;
            color: #202b36;
        }

        .popular-header p {
            color: #777;
            margin-top: 5px;
        }

        .view-all {
            color: #e23744;
            text-decoration: none;
            font-weight: bold;
        }


        .categories {
            display: grid;
            grid-template-columns:
                repeat(6, 1fr);

            gap: 25px;
            margin-bottom: 35px;
        }

        .category {
            text-align: center;
            cursor: pointer;
            transition: 0.3s;
        }

        .category:hover {
            transform: translateY(-7px);
        }

        .category-icon {
            width: 70px;
            height: 70px;
            margin: auto;

            border-radius: 50%;

            display: flex;
            justify-content: center;
            align-items: center;

            background: #fff0f0;

            font-size: 32px;

            color: #e23744;
        }

        .category-name {
            margin-top: 10px;
            font-weight: bold;
            font-size: 14px;
        }


        /* ================= RESTAURANTS ================= */

        .restaurant-grid {
            display: grid;

            grid-template-columns:
                repeat(5, 1fr);

            gap: 20px;
        }

        .restaurant-card {
            background: white;

            border-radius: 12px;

            overflow: hidden;

            box-shadow:
                0 3px 12px rgba(0,0,0,0.10);

            transition: 0.3s;

            cursor: pointer;
        }

        .restaurant-card:hover {
            transform: translateY(-8px);

            box-shadow:
                0 10px 25px rgba(0,0,0,0.15);
        }

        .restaurant-image {
            width: 100%;
            height: 145px;
            object-fit: cover;
        }

        .restaurant-content {
            padding: 13px;
        }

        .restaurant-name {
            font-size: 15px;
            font-weight: bold;
            margin-bottom: 7px;
        }

        .restaurant-info {
            font-size: 13px;
            color: #777;
            margin-bottom: 8px;
        }

        .rating {
            color: #e99a00;
            font-weight: bold;
        }

        .delivery {
            font-size: 12px;
            color: #666;
        }


        /* ================= FEATURES ================= */

        .features {
            width: 82%;
            margin: 20px auto 50px;
        }

        .features-title {
            text-align: center;
            margin-bottom: 25px;
        }

        .features-title h2 {
            font-size: 29px;
        }

        .features-title p {
            color: #777;
            margin-top: 8px;
        }

        .feature-container {
            display: grid;
            grid-template-columns: repeat(3,1fr);
            gap: 20px;
        }

        .feature-card {
            padding: 25px;
            text-align: center;
            background: #fff;
            border-radius: 12px;

            box-shadow:
                0 3px 12px rgba(0,0,0,0.07);

            transition: 0.3s;
        }

        .feature-card:hover {
            transform: translateY(-6px);
        }

        .feature-icon {
            font-size: 38px;
            margin-bottom: 12px;
        }

        .feature-card h3 {
            margin-bottom: 8px;
        }

        .feature-card p {
            color: #777;
            font-size: 14px;
            line-height: 1.5;
        }


        /* ================= FOOTER ================= */

        .footer {
            background: #222;
            color: white;
            text-align: center;
            padding: 28px;
        }

        .footer h3 {
            color: #e23744;
            margin-bottom: 8px;
        }

        .footer p {
            color: #aaa;
            font-size: 14px;
        }


        /* ================= ANIMATIONS ================= */

        @keyframes slideLeft {

            from {
                opacity: 0;
                transform: translateX(-60px);
            }

            to {
                opacity: 1;
                transform: translateX(0);
            }
        }


        @keyframes mainFoodFloat {

            0%,100% {
                transform:
                    translateY(0)
                    rotate(0deg);
            }

            50% {
                transform:
                    translateY(-15px)
                    rotate(2deg);
            }
        }


        @keyframes floatOne {

            0%,100% {
                transform:
                    translateY(0)
                    rotate(-5deg);
            }

            50% {
                transform:
                    translateY(-22px)
                    rotate(6deg);
            }
        }


        @keyframes floatTwo {

            0%,100% {
                transform:
                    translateY(0)
                    rotate(5deg);
            }

            50% {
                transform:
                    translateY(25px)
                    rotate(-5deg);
            }
        }


        @keyframes floatThree {

            0%,100% {
                transform:
                    translateY(0)
                    rotate(-4deg);
            }

            50% {
                transform:
                    translateY(-20px)
                    rotate(5deg);
            }
        }


        @keyframes floatFour {

            0%,100% {
                transform:
                    translateY(0)
                    rotate(4deg);
            }

            50% {
                transform:
                    translateY(20px)
                    rotate(-4deg);
            }
        }


        @keyframes leafFloat {

            0%,100% {
                transform:
                    translateY(0)
                    rotate(0deg);
            }

            50% {
                transform:
                    translateY(-20px)
                    rotate(20deg);
            }
        }


        /* ================= RESPONSIVE ================= */

        @media (max-width: 1100px) {

            .header {
                padding: 0 5%;
            }

            .hero {
                padding: 40px 5%;
            }

            .hero h1 {
                font-size: 48px;
            }

            .main-food {
                width: 280px;
                height: 280px;
            }

            .floating-food {
                width: 110px;
                height: 110px;
            }

            .categories {
                grid-template-columns: repeat(3,1fr);
            }

            .restaurant-grid {
                grid-template-columns: repeat(3,1fr);
            }
        }


        @media (max-width: 800px) {

            .header {
                height: auto;
                padding: 18px 20px;
            }

            .nav {
                flex-direction: column;
                gap: 15px;
            }

            .nav-links {
                gap: 15px;
                flex-wrap: wrap;
                justify-content: center;
            }

            .hero {
                min-height: 700px;
                justify-content: center;
                text-align: center;
            }

            .hero-content {
                width: 100%;
                margin-top: 280px;
            }

            .hero h1 {
                font-size: 40px;
            }

            .hero-text {
                margin-left: auto;
                margin-right: auto;
            }

            .search-box {
                margin: auto;
            }

            .food-area {
                width: 100%;
                right: 0;
            }

            .main-food {
                width: 220px;
                height: 220px;
                right: calc(50% - 110px);
                top: 30px;
            }

            .pizza {
                width: 85px;
                height: 85px;
                left: 5%;
            }

            .burger {
                width: 85px;
                height: 85px;
                right: 5%;
            }

            .fries,
            .salad {
                display: none;
            }

            .popular,
            .features {
                width: 92%;
            }

            .restaurant-grid {
                grid-template-columns: repeat(2,1fr);
            }

            .feature-container {
                grid-template-columns: 1fr;
            }
        }


        @media (max-width: 500px) {

            .hero h1 {
                font-size: 34px;
            }

            .search-box {
                width: 100%;
            }

            .search-button {
                width: 100px;
            }

            .categories {
                grid-template-columns: repeat(2,1fr);
            }

            .restaurant-grid {
                grid-template-columns: 1fr;
            }

            .popular-header {
                align-items: flex-start;
            }
        }

    </style>

</head>


<body>


<%

    User loggedInUser =
        (User) session.getAttribute("LoggedInuser");

%>


<!-- ================= HEADER ================= -->

<header class="header">

    <div class="nav">

        <div class="logo">
            🍴 Cravedoor
        </div>


        <div class="nav-links">

            <a href="index.jsp"
               class="active">
                Home
            </a>

            <a href="restaurant">
                Restaurants
            </a>

            <a href="cart">
                🛒 Cart
            </a>


            <% if (loggedInUser != null) { %>

                <a href="orders">
                    My Orders
                </a>

                <a href="profile">
                    Profile
                </a>

                <a href="logout">
                    Logout
                </a>

            <% } else { %>

                <a href="login.jsp"
                   class="login-btn">
                    Login / Register
                </a>

            <% } %>

        </div>

    </div>

</header>


<!-- ================= HERO ================= -->

<section class="hero">


    <div class="circle-one"></div>

    <div class="circle-two"></div>


    <!-- Text -->

    <div class="hero-content">

        <div class="small-title">
            GOOD FOOD &nbsp; • &nbsp; GREAT MOOD
        </div>


        <h1>

            Delicious Food

            <span>
                Delivered To You
            </span>

        </h1>


        <p class="hero-text">

            Order from your favorite restaurants
            and get your food delivered hot and fresh.

        </p>


        <div class="search-box">

            <input
                type="text"
                placeholder="Search for restaurants or food...">

            <button
                class="search-button"
                onclick="searchRestaurant()">

                🔍 Search

            </button>

        </div>

    </div>


    <!-- ================= FOOD IMAGES ================= -->

    <div class="food-area">


        <!-- Main Food -->

        <img
            class="main-food"
            src="https://images.unsplash.com/photo-1563379926898-05f4575a45d8?auto=format&fit=crop&w=700&q=85"
            alt="Biryani">


        <!-- Pizza -->

        <img
            class="floating-food pizza"
            src="https://images.unsplash.com/photo-1574071318508-1cdbab80d002?auto=format&fit=crop&w=500&q=85"
            alt="Pizza">


        <!-- Burger -->

        <img
            class="floating-food burger"
            src="https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=500&q=85"
            alt="Burger">


        <!-- Fries -->

        <img
            class="floating-food fries"
            src="https://images.unsplash.com/photo-1573080496219-bb080dd4f877?auto=format&fit=crop&w=500&q=85"
            alt="Fries">


        <!-- Salad -->

        <img
            class="floating-food salad"
            src="https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=500&q=85"
            alt="Salad">


        <div class="leaf leaf-one">
            🌿
        </div>

        <div class="leaf leaf-two">
            🍅
        </div>

        <div class="leaf leaf-three">
            🌿
        </div>

    </div>

</section>


<!-- ================= POPULAR RESTAURANTS ================= -->

<section class="popular">


    <div class="popular-header">

        <div>

            <h2>
                Popular Restaurants
            </h2>

            <p>
                Discover the best restaurants near you
            </p>

        </div>


        <a href="restaurant"
           class="view-all">

            View All →
            
        </a>

    </div>


    <!-- Categories -->

    <div class="categories">


        <div class="category">

            <div class="category-icon">
                🍔
            </div>

            <div class="category-name">
                Burgers
            </div>

        </div>


        <div class="category">

            <div class="category-icon">
                🍕
            </div>

            <div class="category-name">
                Pizza
            </div>

        </div>


        <div class="category">

            <div class="category-icon">
                🍜
            </div>

            <div class="category-name">
                Chinese
            </div>

        </div>


        <div class="category">

            <div class="category-icon">
                🍛
            </div>

            <div class="category-name">
                Indian
            </div>

        </div>


        <div class="category">

            <div class="category-icon">
                🥤
            </div>

            <div class="category-name">
                Beverages
            </div>

        </div>


        <div class="category">

            <div class="category-icon">
                🍰
            </div>

            <div class="category-name">
                Desserts
            </div>

        </div>


    </div>


    <!-- Restaurant Cards -->

    <div class="restaurant-grid">


        <div class="restaurant-card">

            <img
                class="restaurant-image"
                src="https://images.unsplash.com/photo-1574071318508-1cdbab80d002?auto=format&fit=crop&w=600&q=80"
                alt="Pizza">

            <div class="restaurant-content">

                <div class="restaurant-name">
                    Domino's Pizza
                </div>

                <div class="restaurant-info">
                    Pizza, Italian
                </div>

                <div class="rating">
                    ⭐ 4.5
                </div>

                <div class="delivery">
                    🕒 30-40 mins
                </div>

            </div>

        </div>


        <div class="restaurant-card">

            <img
                class="restaurant-image"
                src="https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=600&q=80"
                alt="Burger">

            <div class="restaurant-content">

                <div class="restaurant-name">
                    Burger King
                </div>

                <div class="restaurant-info">
                    Burgers, Fast Food
                </div>

                <div class="rating">
                    ⭐ 4.3
                </div>

                <div class="delivery">
                    🕒 25-35 mins
                </div>

            </div>

        </div>


        <div class="restaurant-card">

            <img
                class="restaurant-image"
                src="https://images.unsplash.com/photo-1555939594-58d7cb561ad1?auto=format&fit=crop&w=600&q=80"
                alt="Chicken">

            <div class="restaurant-content">

                <div class="restaurant-name">
                    KFC
                </div>

                <div class="restaurant-info">
                    Chicken, Fast Food
                </div>

                <div class="rating">
                    ⭐ 4.4
                </div>

                <div class="delivery">
                    🕒 25-40 mins
                </div>

            </div>

        </div>


        <div class="restaurant-card">

            <img
                class="restaurant-image"
                src="https://images.unsplash.com/photo-1563379926898-05f4575a45d8?auto=format&fit=crop&w=600&q=80"
                alt="Chinese">

            <div class="restaurant-content">

                <div class="restaurant-name">
                    Chinese Wok
                </div>

                <div class="restaurant-info">
                    Chinese, Asian
                </div>

                <div class="rating">
                    ⭐ 4.2
                </div>

                <div class="delivery">
                    🕒 30-45 mins
                </div>

            </div>

        </div>


        <div class="restaurant-card">

            <img
                class="restaurant-image"
                src="https://images.unsplash.com/photo-1574071318508-1cdbab80d002?auto=format&fit=crop&w=600&q=80"
                alt="Pizza">

            <div class="restaurant-content">

                <div class="restaurant-name">
                    Pizza Hut
                </div>

                <div class="restaurant-info">
                    Pizza, Italian
                </div>

                <div class="rating">
                    ⭐ 4.5
                </div>

                <div class="delivery">
                    🕒 30-50 mins
                </div>

            </div>

        </div>


    </div>

</section>


<!-- ================= FEATURES ================= -->

<section class="features">


    <div class="features-title">

        <h2>
            Why Choose Cravedoor?
        </h2>

        <p>
            Everything you need for a simple
            and enjoyable food ordering experience.
        </p>

    </div>


    <div class="feature-container">


        <div class="feature-card">

            <div class="feature-icon">
                🍽️
            </div>

            <h3>
                Variety of Restaurants
            </h3>

            <p>
                Explore different restaurants
                and cuisines available in your area.
            </p>

        </div>


        <div class="feature-card">

            <div class="feature-icon">
                🛒
            </div>

            <h3>
                Easy Ordering
            </h3>

            <p>
                Select your favorite dishes,
                add them to your cart, and order easily.
            </p>

        </div>


        <div class="feature-card">

            <div class="feature-icon">
                🚚
            </div>

            <h3>
                Quick Delivery
            </h3>

            <p>
                Enjoy your favorite food without
                the hassle of visiting a restaurant.
            </p>

        </div>


    </div>

</section>


<!-- ================= FOOTER ================= -->

<footer class="footer">

    <h3>
        Cravedoor
    </h3>

    <p>
        Delicious food at your fingertips.
    </p>

</footer>


<script>

    function searchRestaurant() {

        const search =
            document.querySelector(
                ".search-box input"
            ).value.trim();

        if (search !== "") {

            window.location.href =
                "restaurant?search="
                + encodeURIComponent(search);

        } else {

            window.location.href =
                "restaurant";
        }
    }

</script>


</body>

</html>