<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
<head>
    <meta charset="UTF-8">
    <title>Welcome to World Yatra | Honeymoon Packages</title>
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
        <center><div class="section-heading">💖 Honeymoon Packages 💖</div></center>
        
        <div class="container py-5">
    <h2 class="text-center mb-4"><b>Honeymoon Memories Gallery</b></h2>
    <div class="row g-4">
        <div class="col-md-4">
            <img src="resources/images/kerla.jpg" class="img-fluid rounded shadow-sm" alt="Gallery Image 1">
        </div>
        <div class="col-md-4">
            <img src="resources/images/kerla.jpg" class="img-fluid rounded shadow-sm" alt="Gallery Image 2">
        </div>
        <div class="col-md-4">
            <img src="resources/images/kerla.jpg" class="img-fluid rounded shadow-sm" alt="Gallery Image 3">
        </div>
        <div class="col-md-4">
            <img src="resources/images/kerla.jpg" class="img-fluid rounded shadow-sm" alt="Gallery Image 4">
        </div>
        <div class="col-md-4">
            <img src="resources/images/kerla.jpg" class="img-fluid rounded shadow-sm" alt="Gallery Image 5">
        </div>
        <div class="col-md-4">
            <img src="resources/images/kerla.jpg" class="img-fluid rounded shadow-sm" alt="Gallery Image 6">
        </div>
    </div>
</div>
        
        <div class="d-flex flex-wrap justify-content-center">

            <!-- Card 1 -->
            <div class="card m-3" style="width: 22rem;">
                <img src="images/maldives.jpg" class="card-img-top" alt="Maldives">
                <div class="card-body">
                    <h5 class="card-title">Romantic Maldives Escape</h5>
                    <p>4N Maldives | Overwater Villa</p>
                    <p><i class="fas fa-spa"></i> <i class="fas fa-wine-glass"></i> <i class="fas fa-water"></i> <i class="fas fa-heart"></i></p>
                    <p class="package-price">₹1,25,000 <del>₹1,45,000</del></p>
                    <a href="login" class="btn btn-warning">Book Now</a>
                </div>
            </div>

            <!-- Card 2 -->
            <div class="card m-3" style="width: 22rem;">
                <img src="images/goa.jpg" class="card-img-top" alt="Goa">
                <div class="card-body">
                    <h5 class="card-title">Goa Beach Romance</h5>
                    <p>3N North Goa | 2N South Goa</p>
                    <p><i class="fas fa-umbrella-beach"></i> <i class="fas fa-music"></i> <i class="fas fa-cocktail"></i> <i class="fas fa-heart"></i></p>
                    <p class="package-price">₹55,000 <del>₹65,000</del></p>
                    <a href="login" class="btn btn-warning">Book Now</a>
                </div>
            </div>

            <!-- Card 3 -->
            <div class="card m-3" style="width: 22rem;">
                <img src="images/udaipur.jpg" class="card-img-top" alt="Udaipur">
                <div class="card-body">
                    <h5 class="card-title">Royal Udaipur Retreat</h5>
                    <p>3N Udaipur | Lake View Room</p>
                    <p><i class="fas fa-mug-hot"></i> <i class="fas fa-hotel"></i> <i class="fas fa-crown"></i> <i class="fas fa-heart"></i></p>
                    <p class="package-price">₹45,000 <del>₹55,000</del></p>
                    <a href="login" class="btn btn-warning">Book Now</a>
                </div>
            </div>

            <!-- Card 4 -->
            <div class="card m-3" style="width: 22rem;">
                <img src="images/kerala.jpg" class="card-img-top" alt="Kerala">
                <div class="card-body">
                    <h5 class="card-title">Kerala Backwater Bliss</h5>
                    <p>2N Munnar | 2N Alleppey</p>
                    <p><i class="fas fa-ship"></i> <i class="fas fa-seedling"></i> <i class="fas fa-spa"></i> <i class="fas fa-heart"></i></p>
                    <p class="package-price">₹60,000 <del>₹70,000</del></p>
                    <a href="login" class="btn btn-warning">Book Now</a>
                </div>
            </div>

            <!-- Card 5 -->
            <div class="card m-3" style="width: 22rem;">
                <img src="images/shimla.jpg" class="card-img-top" alt="Shimla">
                <div class="card-body">
                    <h5 class="card-title">Snowy Shimla Getaway</h5>
                    <p>3N Shimla | 1N Kufri</p>
                    <p><i class="fas fa-snowflake"></i> <i class="fas fa-mountain"></i> <i class="fas fa-champagne-glasses"></i> <i class="fas fa-heart"></i></p>
                    <p class="package-price">₹40,000 <del>₹50,000</del></p>
                    <a href="login" class="btn btn-warning">Book Now</a>
                </div>
            </div>

            <!-- Card 6 -->
            <div class="card m-3" style="width: 22rem;">
                <img src="images/paris.jpg" class="card-img-top" alt="Paris">
                <div class="card-body">
                    <h5 class="card-title">Paris Romance Tour</h5>
                    <p>3N Paris | Eiffel Tower Dinner</p>
                    <p><i class="fas fa-wine-glass"></i> <i class="fas fa-building"></i> <i class="fas fa-camera"></i> <i class="fas fa-heart"></i></p>
                    <p class="package-price">₹1,85,000 <del>₹2,10,000</del></p>
                    <a href="login" class="btn btn-warning">Book Now</a>
                </div>
            </div>

            <!-- Card 7 -->
            <div class="card m-3" style="width: 22rem;">
                <img src="images/swiss.jpg" class="card-img-top" alt="Switzerland">
                <div class="card-body">
                    <h5 class="card-title">Swiss Alps Romance</h5>
                    <p>2N Interlaken | 2N Lucerne</p>
                    <p><i class="fas fa-train"></i> <i class="fas fa-mountain"></i> <i class="fas fa-heart"></i></p>
                    <p class="package-price">₹2,20,000 <del>₹2,50,000</del></p>
                    <a href="login" class="btn btn-warning">Book Now</a>
                </div>
            </div>

            <!-- Card 8 -->
            <div class="card m-3" style="width: 22rem;">
                <img src="images/srilanka.jpg" class="card-img-top" alt="Sri Lanka">
                <div class="card-body">
                    <h5 class="card-title">Sri Lanka Coastal Charm</h5>
                    <p>2N Bentota | 2N Nuwara Eliya</p>
                    <p><i class="fas fa-water"></i> <i class="fas fa-mug-hot"></i> <i class="fas fa-heart"></i></p>
                    <p class="package-price">₹75,000 <del>₹85,000</del></p>
                    <a href="login" class="btn btn-warning">Book Now</a>
                </div>
            </div>

            <!-- Card 9 -->
            <div class="card m-3" style="width: 22rem;">
                <img src="images/dubai.jpg" class="card-img-top" alt="Dubai">
                <div class="card-body">
                    <h5 class="card-title">Dubai Luxury Honeymoon</h5>
                    <p>3N Dubai | Desert Safari</p>
                    <p><i class="fas fa-building"></i> <i class="fas fa-sun"></i> <i class="fas fa-heart"></i></p>
                    <p class="package-price">₹1,15,000 <del>₹1,35,000</del></p>
                    <a href="login" class="btn btn-warning">Book Now</a>
                </div>
            </div>

            <!-- Card 10 -->
            <div class="card m-3" style="width: 22rem;">
                <img src="images/andaman.jpg" class="card-img-top" alt="Andaman">
                <div class="card-body">
                    <h5 class="card-title">Andaman Island Romance</h5>
                    <p>3N Havelock | 1N Port Blair</p>
                    <p><i class="fas fa-water"></i> <i class="fas fa-ship"></i> <i class="fas fa-heart"></i></p>
                    <p class="package-price">₹65,000 <del>₹75,000</del></p>
                    <a href="login" class="btn btn-warning">Book Now</a>
                </div>
            </div>
            
            <!-- Card: Kashmir Snowy Honeymoon -->
<div class="card m-3" style="width: 22rem;">
    <img src="images/kashmir.jpg" class="card-img-top" alt="Kashmir">
    <div class="card-body">
        <h5 class="card-title">Kashmir Snowy Honeymoon</h5>
        <p>3N Srinagar | 1N Gulmarg</p>
        <p><i class="fas fa-snowflake"></i> <i class="fas fa-mountain"></i> <i class="fas fa-heart"></i> <i class="fas fa-hot-tub"></i></p>
        <p class="package-price">₹65,000 <del>₹75,000</del></p>
        <a href="login" class="btn btn-warning">Book Now</a>
    </div>
</div>

<!-- Card: Paris Romantic Escape -->
<div class="card m-3" style="width: 22rem;">
    <img src="images/paris.jpg" class="card-img-top" alt="Paris">
    <div class="card-body">
        <h5 class="card-title">Paris Romantic Escape</h5>
        <p>4N Paris | Eiffel View Hotel</p>
        <p><i class="fas fa-wine-glass-alt"></i> <i class="fas fa-kiss-wink-heart"></i> <i class="fas fa-heart"></i> <i class="fas fa-plane"></i></p>
        <p class="package-price">₹1,75,000 <del>₹1,95,000</del></p>
        <a href="login" class="btn btn-warning">Book Now</a>
    </div>
</div>
            

        </div>
    </div>

    <jsp:include page="common/general_footer.jsp" />
</div>
</body>
</html>
