<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
<head>
    <meta charset="UTF-8">
    <title>World Yatra | Family Packages</title>
    <jsp:include page="common/mylinks.jsp" />

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>
        body {
            margin: 0;
            padding: 0;
            overflow-x: hidden;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f5f8fa;
        }

        .section-heading {
            font-size: 2.5rem;
            font-weight: 700;
            color: #ffffff;
            text-align: center;
            margin: 40px auto 30px;
            background: linear-gradient(to right, #2e86c1, #1abc9c);
            padding: 20px 60px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.2);
            width: fit-content;
        }

        .card {
            border-radius: 12px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .card:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 20px rgba(0, 0, 0, 0.2);
        }

        .card-img-top {
            height: 200px;
            object-fit: cover;
            border-top-left-radius: 12px;
            border-top-right-radius: 12px;
        }

        .card-body {
            background-color: #fff;
            padding: 20px;
            border-bottom-left-radius: 12px;
            border-bottom-right-radius: 12px;
        }

        .card-title {
            font-size: 1.3rem;
            font-weight: bold;
            color: #34495e;
            margin-bottom: 10px;
        }

        .package-price {
            color: #d35400;
            font-weight: bold;
        }

        .btn-primary {
            background-color: #2980b9;
            border: none;
            font-weight: bold;
        }

        .btn-primary:hover {
            background-color: #2471a3;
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
        <center><div class="section-heading">👪 Family Travel Packages</div></center>
        
         <h2 class="text-center mb-4"><b>Family Memories Gallery</b></h2>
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
            <!-- Family Package Card Example -->
            <div class="card m-3" style="width: 22rem;">
                <img src="images/family-goa.jpg" class="card-img-top" alt="Goa Family">
                <div class="card-body">
                    <h5 class="card-title">Goa Family Retreat</h5>
                    <p>4N Goa with Kids-Friendly Resorts</p>
                    <p class="icon-group"><i class="fas fa-swimmer"></i><i class="fas fa-umbrella-beach"></i><i class="fas fa-child"></i></p>
                    <p><del>₹24,999</del> <span class="package-price">₹19,999</span></p>
                    <a href="login" class="btn btn-primary w-100">Book Now</a>
                </div>
            </div>

            <div class="card m-3" style="width: 22rem;">
                <img src="images/family-shimla.jpg" class="card-img-top" alt="Shimla">
                <div class="card-body">
                    <h5 class="card-title">Shimla Family Snow Tour</h5>
                    <p>3N Shimla | Toy Train & Mall Road</p>
                    <p class="icon-group"><i class="fas fa-snowflake"></i><i class="fas fa-train"></i><i class="fas fa-tree"></i></p>
                    <p><del>₹22,999</del> <span class="package-price">₹18,499</span></p>
                    <a href="login" class="btn btn-primary w-100">Book Now</a>
                </div>
            </div>

            <div class="card m-3" style="width: 22rem;">
                <img src="images/family-rameshwaram.jpg" class="card-img-top" alt="Rameshwaram">
                <div class="card-body">
                    <h5 class="card-title">South India Temple Family Tour</h5>
                    <p>Madurai | Rameshwaram | Kanyakumari</p>
                    <p class="icon-group"><i class="fas fa-om"></i><i class="fas fa-place-of-worship"></i><i class="fas fa-sun"></i></p>
                    <p><del>₹25,999</del> <span class="package-price">₹21,499</span></p>
                    <a href="login" class="btn btn-primary w-100">Book Now</a>
                </div>
            </div>

            <div class="card m-3" style="width: 22rem;">
                <img src="images/family-himachal.jpg" class="card-img-top" alt="Himachal">
                <div class="card-body">
                    <h5 class="card-title">Himachal Heritage Family Vacation</h5>
                    <p>2N Manali | 2N Dharamshala | 1N Dalhousie</p>
                    <p class="icon-group"><i class="fas fa-mountain"></i><i class="fas fa-bus"></i><i class="fas fa-snowman"></i></p>
                    <p><del>₹28,999</del> <span class="package-price">₹23,999</span></p>
                    <a href="login" class="btn btn-primary w-100">Book Now</a>
                </div>
            </div>
            
            <div class="card m-3" style="width: 22rem;">
    <img src="images/family-kerala.jpg" class="card-img-top" alt="Kerala">
    <div class="card-body">
        <h5 class="card-title">Kerala Backwaters Delight</h5>
        <p>2N Munnar | 1N Thekkady | 1N Alleppey Houseboat</p>
        <p class="icon-group"><i class="fas fa-water"></i><i class="fas fa-leaf"></i><i class="fas fa-ship"></i></p>
        <p><del>₹26,999</del> <span class="package-price">₹21,999</span></p>
        <a href="login" class="btn btn-primary w-100">Book Now</a>
    </div>
</div>

<div class="card m-3" style="width: 22rem;">
    <img src="images/family-udaipur.jpg" class="card-img-top" alt="Udaipur">
    <div class="card-body">
        <h5 class="card-title">Royal Rajasthan Family Tour</h5>
        <p>2N Udaipur | 2N Jaipur | Forts & Lakes</p>
        <p class="icon-group"><i class="fas fa-crown"></i><i class="fas fa-fort-awesome"></i><i class="fas fa-water"></i></p>
        <p><del>₹23,499</del> <span class="package-price">₹19,999</span></p>
        <a href="login" class="btn btn-primary w-100">Book Now</a>
    </div>
</div>

<div class="card m-3" style="width: 22rem;">
    <img src="images/family-darjeeling.jpg" class="card-img-top" alt="Darjeeling">
    <div class="card-body">
        <h5 class="card-title">Darjeeling Himalayan Retreat</h5>
        <p>3N Darjeeling | Tea Gardens & Toy Train</p>
        <p class="icon-group"><i class="fas fa-train"></i><i class="fas fa-mug-hot"></i><i class="fas fa-mountain"></i></p>
        <p><del>₹20,999</del> <span class="package-price">₹17,499</span></p>
        <a href="login" class="btn btn-primary w-100">Book Now</a>
    </div>
</div>

<div class="card m-3" style="width: 22rem;">
    <img src="images/family-andaman.jpg" class="card-img-top" alt="Andaman">
    <div class="card-body">
        <h5 class="card-title">Andaman Island Family Adventure</h5>
        <p>Port Blair | Havelock | Water Sports</p>
        <p class="icon-group"><i class="fas fa-water"></i><i class="fas fa-ship"></i><i class="fas fa-fish"></i></p>
        <p><del>₹32,999</del> <span class="package-price">₹27,999</span></p>
        <a href="login" class="btn btn-primary w-100">Book Now</a>
    </div>
</div>
            
            <div class="card m-3" style="width: 22rem;">
    <img src="images/family-jaipur.jpg" class="card-img-top" alt="Jaipur">
    <div class="card-body">
        <h5 class="card-title">Royal Jaipur Family Trip</h5>
        <p>2N Jaipur | Elephant Ride & Forts</p>
        <p class="icon-group"><i class="fas fa-crown"></i><i class="fas fa-fort-awesome"></i><i class="fas fa-horse-head"></i></p>
        <p><del>₹20,999</del> <span class="package-price">₹16,499</span></p>
        <a href="login" class="btn btn-primary w-100">Book Now</a>
    </div>
</div>

<div class="card m-3" style="width: 22rem;">
    <img src="images/family-kerala.jpg" class="card-img-top" alt="Kerala">
    <div class="card-body">
        <h5 class="card-title">Kerala Backwaters & Family</h5>
        <p>3N Alleppey | 2N Munnar</p>
        <p class="icon-group"><i class="fas fa-ship"></i><i class="fas fa-leaf"></i><i class="fas fa-water"></i></p>
        <p><del>₹30,999</del> <span class="package-price">₹24,999</span></p>
        <a href="login" class="btn btn-primary w-100">Book Now</a>
    </div>
</div>

<div class="card m-3" style="width: 22rem;">
    <img src="images/family-ooty.jpg" class="card-img-top" alt="Ooty">
    <div class="card-body">
        <h5 class="card-title">Ooty & Coonoor Hills Family</h5>
        <p>2N Ooty | 1N Coonoor</p>
        <p class="icon-group"><i class="fas fa-tree"></i><i class="fas fa-train"></i><i class="fas fa-cloud"></i></p>
        <p><del>₹21,999</del> <span class="package-price">₹17,799</span></p>
        <a href="login" class="btn btn-primary w-100">Book Now</a>
    </div>
</div>

<div class="card m-3" style="width: 22rem;">
    <img src="images/family-andaman.jpg" class="card-img-top" alt="Andaman">
    <div class="card-body">
        <h5 class="card-title">Andaman Beach Family Escape</h5>
        <p>3N Port Blair | 1N Havelock</p>
        <p class="icon-group"><i class="fas fa-water"></i><i class="fas fa-ship"></i><i class="fas fa-umbrella-beach"></i></p>
        <p><del>₹34,999</del> <span class="package-price">₹28,499</span></p>
        <a href="login" class="btn btn-primary w-100">Book Now</a>
    </div>
</div>
            
        </div>
    </div>

    <jsp:include page="common/general_footer.jsp" />
</div>
</body>
</html>