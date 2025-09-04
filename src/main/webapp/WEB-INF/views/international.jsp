<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
<head>
    <meta charset="UTF-8">
    <title>World Yatra | International Packages</title>
    <jsp:include page="common/mylinks.jsp" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>
        body {
            margin: 0;
            padding: 0;
            overflow-x: hidden;
            font-family: 'Segoe UI Emoji', 'Segoe UI Symbol', 'Segoe UI', sans-serif;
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
        <center><div class="section-heading">✈️ International Packages ✈️</div></center>
        
         <div class="container py-5">
    <h2 class="text-center mb-4"><b>International Memories Gallery</b></h2>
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
        <div class="container py-5">
            <div class="row g-4 justify-content-center">

<!-- All 6 International Travel Cards in One Page -->
<div class="card m-3" style="width: 22rem;">
    <img src="images/paris.jpg" class="card-img-top" alt="Paris">
    <div class="card-body">
        <h5 class="card-title">Paris Dream Escape</h5>
        <p>3N Paris | Eiffel Tower Visit</p>
        <p class="icon-group">🗼 🥐 🎨 🚇</p>
        <p class="package-price">
            <del>₹1,89,999</del> ₹1,59,999 <br> EMI from ₹6,499/month
        </p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>

<div class="card m-3" style="width: 22rem;">
    <img src="images/dubai.jpg" class="card-img-top" alt="Dubai">
    <div class="card-body">
        <h5 class="card-title">Dubai Desert Adventure</h5>
        <p>2N Dubai City | 2N Desert Camp</p>
        <p class="icon-group">🏙️ 🐫 🌅 🛍️</p>
        <p class="package-price">
            <del>₹1,49,999</del> ₹1,19,999 <br> EMI from ₹4,999/month
        </p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>

<div class="card m-3" style="width: 22rem;">
    <img src="images/bali.jpg" class="card-img-top" alt="Bali">
    <div class="card-body">
        <h5 class="card-title">Bali Beach Bliss</h5>
        <p>4N Bali | Kuta & Ubud</p>
        <p class="icon-group">🏖️ 🌋 🧘 🍹</p>
        <p class="package-price">
            <del>₹1,29,999</del> ₹99,999 <br> EMI from ₹4,199/month
        </p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>

<div class="card m-3" style="width: 22rem;">
    <img src="images/maldives.jpg" class="card-img-top" alt="Maldives">
    <div class="card-body">
        <h5 class="card-title">Maldives Overwater Delight</h5>
        <p>4N Maldives | Water Villa</p>
        <p class="icon-group">🌊 🐠 🌅 🏝️</p>
        <p class="package-price">
            <del>₹1,79,999</del> ₹1,49,999 <br> EMI from ₹6,199/month
        </p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>

<div class="card m-3" style="width: 22rem;">
    <img src="images/switzerland.jpg" class="card-img-top" alt="Switzerland">
    <div class="card-body">
        <h5 class="card-title">Swiss Alpine Tour</h5>
        <p>6N Switzerland | Zurich & Alps</p>
        <p class="icon-group">⛰️ 🚞 🧀 ❄️</p>
        <p class="package-price">
            <del>₹2,49,999</del> ₹2,09,999 <br> EMI from ₹8,499/month
        </p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>

<div class="card m-3" style="width: 22rem;">
    <img src="images/thailand.jpg" class="card-img-top" alt="Thailand">
    <div class="card-body">
        <h5 class="card-title">Thailand Tropical Escape</h5>
        <p>3N Bangkok | 3N Phuket</p>
        <p class="icon-group">🛕 🌴 🍜 🛥️</p>
        <p class="package-price">
            <del>₹1,29,999</del> ₹1,05,999 <br> EMI from ₹4,499/month
        </p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>

<!-- Card 7 -->
<div class="card m-3" style="width: 22rem;">
    <img src="images/japan.jpg" class="card-img-top" alt="Japan">
    <div class="card-body">
        <h5 class="card-title">Cherry Blossom Japan Tour</h5>
        <p>5N Tokyo | Mt. Fuji Day Trip</p>
        <p class="icon-group">🌸 🗼 🍣 🚅</p>
        <p class="package-price"><del>₹2,09,999</del> ₹1,79,999 <br> EMI from ₹7,499/month</p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>

<!-- Card 8 -->
<div class="card m-3" style="width: 22rem;">
    <img src="images/egypt.jpg" class="card-img-top" alt="Egypt">
    <div class="card-body">
        <h5 class="card-title">Mystical Egypt Expedition</h5>
        <p>4N Cairo | Pyramids Tour</p>
        <p class="icon-group">🏺 🐪 🏜️ 🏛️</p>
        <p class="package-price"><del>₹1,59,999</del> ₹1,29,999 <br> EMI from ₹5,399/month</p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>

<!-- Card 9 -->
<div class="card m-3" style="width: 22rem;">
    <img src="images/australia.jpg" class="card-img-top" alt="Australia">
    <div class="card-body">
        <h5 class="card-title">Australia Coastal Delight</h5>
        <p>3N Sydney | 3N Gold Coast</p>
        <p class="icon-group">🌊 🐨 🏄 🎡</p>
        <p class="package-price"><del>₹2,29,999</del> ₹1,89,999 <br> EMI from ₹7,999/month</p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>

<!-- Card 10 -->
<div class="card m-3" style="width: 22rem;">
    <img src="images/italy.jpg" class="card-img-top" alt="Italy">
    <div class="card-body">
        <h5 class="card-title">Romantic Italy Tour</h5>
        <p>2N Rome | 2N Venice | 2N Florence</p>
        <p class="icon-group">🍕 🎭 🏛️ 🚤</p>
        <p class="package-price"><del>₹2,39,999</del> ₹1,99,999 <br> EMI from ₹8,299/month</p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>

<!-- Card 11 -->
<div class="card m-3" style="width: 22rem;">
    <img src="images/singapore.jpg" class="card-img-top" alt="Singapore">
    <div class="card-body">
        <h5 class="card-title">Singapore City Escape</h5>
        <p>4N Singapore | Universal Studios</p>
        <p class="icon-group">🌇 🎢 🛍️ 🦁</p>
        <p class="package-price"><del>₹1,19,999</del> ₹99,999 <br> EMI from ₹4,199/month</p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>

<!-- Card 12 -->
<div class="card m-3" style="width: 22rem;">
    <img src="images/canada.jpg" class="card-img-top" alt="Canada">
    <div class="card-body">
        <h5 class="card-title">Niagara & Rockies Tour</h5>
        <p>6N Canada | Toronto & Banff</p>
        <p class="icon-group">🍁 🏞️ 🧳 🚞</p>
        <p class="package-price"><del>₹2,59,999</del> ₹2,19,999 <br> EMI from ₹9,199/month</p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>

            </div>
        </div>
        <jsp:include page="common/general_footer.jsp" />
    </div>
</div>
</body>
</html>
