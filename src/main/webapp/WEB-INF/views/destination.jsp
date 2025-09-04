<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
<head>
    <meta charset="UTF-8">
    <title>Welcome to World Yatra | Destination Packages</title>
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
        <center><div class="section-heading">🌍 Destination Packages 🌍</div></center>
              <div class="container py-5">
    <h2 class="text-center mb-4"><b>Destination Memories Gallery</b></h2>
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
    <img src="resources/images/blogs/goa.jpeg" class="card-img-top" alt="Goa">
    <div class="card-body">
        <h5 class="card-title">Goa Beach Vibes</h5>
        <p>3N North Goa | 1N South Goa</p>
        <p class="icon-group"><i class="fas fa-umbrella-beach"></i><i class="fas fa-cocktail"></i><i class="fas fa-water"></i><i class="fas fa-music"></i></p>
        <p><del>₹24,999</del> <strong class="package-price">₹19,499</strong></p>
        <p>💳 Easy EMI: ₹3,249/month</p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>

<!-- Card 2 -->
<div class="card m-3" style="width: 22rem;">
    <img src="resources/images/blogs/shimla.jpg" class="card-img-top" alt="Manali">
    <div class="card-body">
        <h5 class="card-title">Manali Hillside Escape</h5>
        <p>3N Manali | 1N Solang</p>
        <p class="icon-group"><i class="fas fa-mountain"></i><i class="fas fa-snowflake"></i><i class="fas fa-cable-car"></i><i class="fas fa-sleigh"></i></p>
        <p><del>₹21,999</del> <strong class="package-price">₹17,499</strong></p>
        <p>💳 Easy EMI: ₹2,916/month</p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>

<!-- Card 3 -->
<div class="card m-3" style="width: 22rem;">
    <img src="resources/images/blogs/jaipurthepinkcity.jpeg" class="card-img-top" alt="Jaipur">
    <div class="card-body">
        <h5 class="card-title">Royal Jaipur Heritage Tour</h5>
        <p>3N Jaipur</p>
        <p class="icon-group"><i class="fas fa-fort-awesome"></i><i class="fas fa-chess-rook"></i><i class="fas fa-camera-retro"></i><i class="fas fa-landmark"></i></p>
        <p><del>₹19,999</del> <strong class="package-price">₹15,499</strong></p>
        <p>💳 Easy EMI: ₹2,583/month</p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>

<!-- Card 4 -->
<div class="card m-3" style="width: 22rem;">
    <img src="resources/images/kerla.jpg" class="card-img-top" alt="Kerala">
    <div class="card-body">
        <h5 class="card-title">Kerala Backwater Escape</h5>
        <p>2N Alleppey | 2N Munnar</p>
        <p class="icon-group"><i class="fas fa-ship"></i><i class="fas fa-tree"></i><i class="fas fa-mountain"></i><i class="fas fa-spa"></i></p>
        <p><del>₹23,499</del> <strong class="package-price">₹18,499</strong></p>
        <p>💳 Easy EMI: ₹3,083/month</p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>

<!-- Card 5 -->
<div class="card m-3" style="width: 22rem;">
    <img src="resources/images/blogs/andmanisland.avif" class="card-img-top" alt="Andaman">
    <div class="card-body">
        <h5 class="card-title">Andaman Island Explorer</h5>
        <p>2N Port Blair | 2N Havelock</p>
        <p class="icon-group"><i class="fas fa-water"></i><i class="fas fa-fish"></i><i class="fas fa-ship"></i><i class="fas fa-anchor"></i></p>
        <p><del>₹29,999</del> <strong class="package-price">₹23,999</strong></p>
        <p>💳 Easy EMI: ₹3,999/month</p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>

<!-- Card 6 -->
<div class="card m-3" style="width: 22rem;">
    <img src="resources/images/blogs/kasmir.webp" class="card-img-top" alt="Ladakh">
    <div class="card-body">
        <h5 class="card-title">Ladakh Adventure Trail</h5>
        <p>2N Leh | 1N Nubra | 1N Pangong</p>
        <p class="icon-group"><i class="fas fa-mountain"></i><i class="fas fa-motorcycle"></i><i class="fas fa-campground"></i><i class="fas fa-camera"></i></p>
        <p><del>₹34,999</del> <strong class="package-price">₹27,999</strong></p>
        <p>💳 Easy EMI: ₹4,666/month</p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>

<!-- Card 7: Darjeeling -->
<div class="card m-3" style="width: 22rem;">
    <img src="resources/images/blogs/tag.jpg" class="card-img-top" alt="Darjeeling">
    <div class="card-body">
        <h5 class="card-title">Darjeeling Tea & Trains</h5>
        <p>3N Darjeeling</p>
        <p>🚂 🌄 🍵 📷<br>✔ Toy Train Ride, Tiger Hill Sunrise, Tea Gardens</p>
        <p><del>₹18,999</del> <strong class="package-price">₹14,499</strong></p>
        <p>💳 Easy EMI: ₹2,416/month</p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>

<!-- Card 8: Rann of Kutch -->
<div class="card m-3" style="width: 22rem;">
    <img src="resources/images/blogs/coorg.webp" class="card-img-top" alt="Rann of Kutch">
    <div class="card-body">
        <h5 class="card-title">Rann of Kutch White Desert</h5>
        <p>2N Bhuj | 1N Tent City</p>
        <p>🏜️ 🎪 🌕 🐪<br>✔ White Desert Festival, Camel Ride, Kutchi Craft</p>
        <p><del>₹22,999</del> <strong class="package-price">₹17,499</strong></p>
        <p>💳 Easy EMI: ₹2,916/month</p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>

<!-- Card 9: Mumbai -->
<div class="card m-3" style="width: 22rem;">
    <img src="resources/images/blogs/udaipur.jpg" class="card-img-top" alt="Mumbai">
    <div class="card-body">
        <h5 class="card-title">Mumbai City Lights</h5>
        <p>3N Mumbai</p>
        <p>🌆 🌊 🏙️ 🎬<br>✔ Marine Drive, Gateway of India, Bollywood Tour</p>
        <p><del>₹17,999</del> <strong class="package-price">₹13,999</strong></p>
        <p>💳 Easy EMI: ₹2,333/month</p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>

<!-- Card 10: Sikkim -->
<div class="card m-3" style="width: 22rem;">
    <img src="resources/images/blogs/sikkim.jpg" class="card-img-top" alt="Sikkim">
    <div class="card-body">
        <h5 class="card-title">Sikkim Nature Escape</h5>
        <p>2N Gangtok | 2N Pelling</p>
        <p>🏞️ 🌸 🏔️ 🕉️<br>✔ Tsomgo Lake, Buddha Park, Yumthang Valley</p>
        <p><del>₹25,499</del> <strong class="package-price">₹20,499</strong></p>
        <p>💳 Easy EMI: ₹3,416/month</p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>

<!-- Card 11: Ooty & Kodaikanal -->
<div class="card m-3" style="width: 22rem;">
    <img src="resources/images/blogs/bali.jpg" class="card-img-top" alt="Ooty">
    <div class="card-body">
        <h5 class="card-title">Ooty & Kodaikanal Retreat</h5>
        <p>2N Ooty | 2N Kodaikanal</p>
        <p>🌺 🚂 🌄 🚣‍♀️<br>✔ Botanical Garden, Boating, Toy Train, Pine Forest</p>
        <p><del>₹23,999</del> <strong class="package-price">₹18,999</strong></p>
        <p>💳 Easy EMI: ₹3,166/month</p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>

<!-- Card 12: Mysore & Coorg -->
<div class="card m-3" style="width: 22rem;">
    <img src="resources/images/blogs/coorg.webp" class="card-img-top" alt="Coorg">
    <div class="card-body">
        <h5 class="card-title">Mysore & Coorg Explorer</h5>
        <p>2N Mysore | 2N Coorg</p>
        <p>🌿 🏰 ☕ 📷<br>✔ Mysore Palace, Abbey Falls, Coffee Plantations</p>
        <p><del>₹22,999</del> <strong class="package-price">₹17,999</strong></p>
        <p>💳 Easy EMI: ₹2,999/month</p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>
              

            </div>
        </div>

        <jsp:include page="common/general_footer.jsp" />
    </div>
</body>
</html>
