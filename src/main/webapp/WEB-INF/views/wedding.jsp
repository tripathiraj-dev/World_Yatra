<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
<head>
    <meta charset="UTF-8">
    <title>Welcome to World Yatra | Wedding Packages</title>
    <jsp:include page="common/mylinks.jsp" />
    
    <!-- Font Awesome CDN -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>
        body {
            margin: 0;
            padding: 0;
            overflow-x: hidden;
            font-family: 'Segoe UI Emoji', 'Segoe UI Symbol', 'Apple Color Emoji', 'Noto Color Emoji', 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f9fd;
        }

        .card {
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            border-radius: 12px;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            margin: 15px;
        }

        .card:hover {
            transform: translateY(-8px);
            box-shadow: 0 10px 18px rgba(0, 0, 0, 0.15);
        }

        .card-img-top {
            height: 200px;
            object-fit: cover;
            border-top-left-radius: 12px;
            border-top-right-radius: 12px;
        }

        .card-body {
            padding: 1.25rem;
            background-color: #ffffff;
            border-bottom-left-radius: 12px;
            border-bottom-right-radius: 12px;
        }

        .card-title {
            font-size: 1.2rem;
            font-weight: 600;
            color: #2c3e50;
            margin-bottom: 0.5rem;
        }

        .card p {
            font-size: 0.95rem;
            margin-bottom: 0.4rem;
            color: #34495e;
        }

        .package-price {
            color: #d35400;
            font-weight: bold;
        }

        .btn-warning {
            background-color: #f39c12;
            border: none;
            color: #fff;
            font-weight: 600;
            transition: background-color 0.3s ease;
        }

        .btn-warning:hover {
            background-color: #e67e22;
        }

        .card del {
            color: #7f8c8d;
            margin-right: 6px;
        }

        .section-heading {
            font-size: 2.2rem;
            font-weight: 700;
            color: #154360;
            text-align: center;
            margin: 40px 0 20px;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            background: linear-gradient(to right, #f9e79f, #fad7a0);
            display: inline-block;
            padding: 10px 30px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }

        .icon-group i {
            margin-right: 6px;
            color: #2c3e50;
        }
    </style>
</head>
<body>

<div class="container-fluid" style="padding:0; margin:0;">
    <jsp:include page="common/general_header.jsp" />

    <div class="row" style="margin:0; padding:20px; background-color:white;">
        <center><div class="section-heading">💍 Wedding Packages 💍</div></center>
        
        <div class="container py-5">
            <h2 class="text-center mb-4"><b>Wedding Moments Gallery</b></h2>
            <div class="row g-4">
                <div class="col-md-4">
                    <img src="resources/images/wedding.avif" class="img-fluid rounded shadow-sm" alt="Gallery Image 1">
                </div>
                <div class="col-md-4">
                    <img src="resources/images/wedding.avif" class="img-fluid rounded shadow-sm" alt="Gallery Image 2">
                </div>
                <div class="col-md-4">
                    <img src="resources/images/wedding.avif" class="img-fluid rounded shadow-sm" alt="Gallery Image 3">
                </div>
                <div class="col-md-4">
                    <img src="resources/images/wedding.avif" class="img-fluid rounded shadow-sm" alt="Gallery Image 4">
                </div>
                <div class="col-md-4">
                    <img src="resources/images/wedding.avif" class="img-fluid rounded shadow-sm" alt="Gallery Image 5">
                </div>
                <div class="col-md-4">
                    <img src="resources/images/wedding.avif" class="img-fluid rounded shadow-sm" alt="Gallery Image 6">
                </div>
            </div>
        </div>

        <div class="d-flex flex-wrap justify-content-center">
            <div class="card" style="width: 22rem;">
                <img src="resources/images/wedding.jpg" class="card-img-top" alt="Goa Wedding">
                <div class="card-body">
                    <h5 class="card-title">Beach Wedding in Goa</h5>
                    <p><i class="fa-solid fa-champagne-glasses"></i> Sea-view resort ceremony</p>
                    <p><i class="fa-solid fa-music"></i> Live DJ & Entertainment</p>
                    <p class="package-price">₹1,20,000 <del>₹1,50,000</del></p>
                    <a href="login" class="btn btn-warning w-100">Book Now</a>
                </div>
            </div>
            <div class="card" style="width: 22rem;">
                <img src="resources/images/wedding.jpg" class="card-img-top" alt="Udaipur Wedding">
                <div class="card-body">
                    <h5 class="card-title">Royal Palace Wedding, Udaipur</h5>
                    <p><i class="fa-solid fa-crown"></i> Historic palace venue</p>
                    <p><i class="fa-solid fa-hands-holding"></i> Traditional rituals</p>
                    <p class="package-price">₹2,50,000 <del>₹3,00,000</del></p>
                    <a href="login" class="btn btn-warning w-100">Book Now</a>
                </div>
            </div>
            <div class="card" style="width: 22rem;">
                <img src="resources/images/wedding.jpg" class="card-img-top" alt="Maldives Wedding">
                <div class="card-body">
                    <h5 class="card-title">Island Wedding in Maldives</h5>
                    <p><i class="fa-solid fa-umbrella-beach"></i> Overwater villas</p>
                    <p><i class="fa-solid fa-ring"></i> Intimate couple ceremony</p>
                    <p class="package-price">₹3,00,000 <del>₹3,50,000</del></p>
                    <a href="login" class="btn btn-warning w-100">Book Now</a>
                </div>
            </div>
            <div class="card" style="width: 22rem;">
                <img src="resources/images/wedding.jpg" class="card-img-top" alt="Jaipur Wedding">
                <div class="card-body">
                    <h5 class="card-title">Royal Wedding in Jaipur</h5>
                    <p><i class="fa-solid fa-gopuram"></i> Fort ceremony experience</p>
                    <p><i class="fa-solid fa-drum"></i> Rajputana traditions</p>
                    <p class="package-price">₹2,80,000 <del>₹3,30,000</del></p>
                    <a href="login" class="btn btn-warning w-100">Book Now</a>
                </div>
            </div>
            <div class="card" style="width: 22rem;">
                <img src="resources/images/manali.jpg" class="card-img-top" alt="Manali Wedding">
                <div class="card-body">
                    <h5 class="card-title">Snowy Wedding in Manali</h5>
                    <p><i class="fa-solid fa-snowflake"></i> Snow backdrop vows</p>
                    <p><i class="fa-solid fa-bell-concierge"></i> Cosy mountain stay</p>
                    <p class="package-price">₹1,90,000 <del>₹2,30,000</del></p>
                    <a href="login" class="btn btn-warning w-100">Book Now</a>
                </div>
            </div>
            <div class="card" style="width: 22rem;">
                <img src="resources/images/wedding.jpg" class="card-img-top" alt="Rishikesh Wedding">
                <div class="card-body">
                    <h5 class="card-title">Spiritual Wedding in Rishikesh</h5>
                    <p><i class="fa-solid fa-om"></i> Ganga aarti & blessings</p>
                    <p><i class="fa-solid fa-tent"></i> Eco wedding setup</p>
                    <p class="package-price">₹1,60,000 <del>₹2,00,000</del></p>
                    <a href="login" class="btn btn-warning w-100">Book Now</a>
                </div>
            </div>
            <div class="card" style="width: 22rem;">
                <img src="resources/images/wedding.jpg" class="card-img-top" alt="Shimla Wedding">
                <div class="card-body">
                    <h5 class="card-title">Elegant Wedding in Shimla</h5>
                    <p><i class="fa-solid fa-tree"></i> Pine view banquet</p>
                    <p><i class="fa-solid fa-gift"></i> Welcome hampers</p>
                    <p class="package-price">₹1,70,000 <del>₹2,20,000</del></p>
                    <a href="login" class="btn btn-warning w-100">Book Now</a>
                </div>
            </div>
            <div class="card" style="width: 22rem;">
                <img src="resources/images/wedding.jpg" class="card-img-top" alt="Andaman Wedding">
                <div class="card-body">
                    <h5 class="card-title">Tropical Wedding in Andaman</h5>
                    <p><i class="fa-solid fa-fish"></i> Beachside vows</p>
                    <p><i class="fa-solid fa-cake-candles"></i> Romantic candle dinner</p>
                    <p class="package-price">₹2,10,000 <del>₹2,60,000</del></p>
                    <a href="login" class="btn btn-warning w-100">Book Now</a>
                </div>
            </div>
            
            <!-- Card 13 -->
<div class="card" style="width: 22rem; margin:15px;">
    <img src="resources/images/wedding.jpg" class="card-img-top" alt="Udaipur Wedding">
    <div class="card-body">
        <h5 class="card-title">Udaipur Royal Wedding</h5>
        <p>4N City Palace | 2N Lake Pichola</p>
        <p class="icon-group">🏰 🎻 🌸</p>
        <p><del>₹1,50,000</del> <span class="package-price">₹1,25,000</span></p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>

<!-- Card 14 -->
<div class="card" style="width: 22rem; margin:15px;">
    <img src="resources/images/wedding.jpg" class="card-img-top" alt="Kerala Wedding">
    <div class="card-body">
        <h5 class="card-title">Backwater Wedding Bliss</h5>
        <p>3N Alleppey | 2N Kumarakom</p>
        <p class="icon-group">🚤 🌴 💍</p>
        <p><del>₹1,20,000</del> <span class="package-price">₹98,000</span></p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>

<!-- Card 15 -->
<div class="card" style="width: 22rem; margin:15px;">
    <img src="resources/images/wedding.jpg" class="card-img-top" alt="Rishikesh Wedding">
    <div class="card-body">
        <h5 class="card-title">Sacred Ganges Wedding</h5>
        <p>2N Rishikesh | 2N Haridwar</p>
        <p class="icon-group">🕉️ 🏞️ 🔔</p>
        <p><del>₹90,000</del> <span class="package-price">₹75,000</span></p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>

<!-- Card 16 -->
<div class="card" style="width: 22rem; margin:15px;">
    <img src="resources/images/wedding.jpg" class="card-img-top" alt="Goa Wedding">
    <div class="card-body">
        <h5 class="card-title">Beachside Goa Wedding</h5>
        <p>3N South Goa | 2N North Goa</p>
        <p class="icon-group">🏖️ 🍹 💑</p>
        <p><del>₹1,10,000</del> <span class="package-price">₹89,000</span></p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>
            
        </div>
    </div>

    <jsp:include page="common/general_footer.jsp" />
</div>
</body>
</html>
