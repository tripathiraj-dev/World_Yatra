<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Welcome to World Yatra | Home</title>
    <jsp:include page="common/mylinks.jsp" />
        <style>
        body {
            margin: 0;
            padding: 0;
            overflow-x: hidden;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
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
    </style>

</head>
<body style="margin:0; padding:0; overflow-x:hidden;">

    <div class="container-fluid" style="padding:0; margin:0;">
        
        <jsp:include page="common/general_header.jsp" />
       

        <div class="row" style="margin:0; padding:20px; background-color:white;">
             <center><div class="section-heading">✨ Holistic Travel Packages ✨</div></center>
                   <div class="container py-5">
    <h2 class="text-center mb-4"> <b>Holistic Memories Gallery</b></h2>
    <div class="row g-4">
        <div class="col-md-4">
            <img src="resources/images/package/ayodhya.jpeg" class="img-fluid rounded shadow-sm" alt="Gallery Image 1">
        </div>
        <div class="col-md-4">
            <img src="resources/images/package/ayodhya.jpeg" class="img-fluid rounded shadow-sm" alt="Gallery Image 2">
        </div>
        <div class="col-md-4">
            <img src="resources/images/package/ayodhya.jpeg" class="img-fluid rounded shadow-sm" alt="Gallery Image 3">
        </div>
        <div class="col-md-4">
            <img src="resources/images/package/ayodhya.jpeg" class="img-fluid rounded shadow-sm" alt="Gallery Image 4">
        </div>
        <div class="col-md-4">
            <img src="resources/images/package/ayodhya.jpeg" class="img-fluid rounded shadow-sm" alt="Gallery Image 5">
        </div>
        <div class="col-md-4">
            <img src="resources/images/package/ayodhya.jpeg" class="img-fluid rounded shadow-sm" alt="Gallery Image 6">
        </div>
    </div>
</div>
            <!-- Cards Wrapper -->
            <div class="d-flex flex-wrap justify-content-center">
            <div class="d-flex flex-wrap justify-content-center">

    <!-- Card 1 -->
    <div class="card m-3" style="width: 22rem;">
        <img src="resources/images/blogs/rishikesh.jpg" class="card-img-top" alt="Rishikesh">
        <div class="card-body">
            <h5 class="card-title">Rishikesh Serenity & Thrill</h5>
            <p>2N Rishikesh | 1N Haridwar</p>
            <p>🌊 🧘‍♂️ 🚣‍♂️ 🌄<br>✔ River Rafting, Ganga Aarti, Neelkanth Mahadev</p>
            <p><del>₹17,999</del> <strong class="package-price">₹13,999</strong></p>
            <p>💳 Easy EMI: ₹2,333/month</p>
            <a href="login" class="btn btn-warning w-100">Book Now</a>
        </div>
    </div>

    <!-- Card 2 -->
    <div class="card m-3" style="width: 22rem;">
        <img src="resources/images/package/kashi.jpeg" class="card-img-top" alt="Varanasi">
        <div class="card-body">
            <h5 class="card-title">Sacred Varanasi Experience</h5>
            <p>3N Varanasi | 1N Sarnath</p>
            <p>🛕 🔥 🚕 📷<br>✔ Ganga Aarti, Kashi Vishwanath, Sarnath Stupa</p>
            <p><del>₹20,499</del> <strong class="package-price">₹15,499</strong></p>
            <p>💳 Easy EMI: ₹2,583/month</p>
            <a href="login" class="btn btn-warning w-100">Book Now</a>
        </div>
    </div>

    <!-- Card 3 -->
 <div class="card m-3" style="width: 22rem;">
    <img src="resources/images/kedarnath.jpg" class="card-img-top" alt="Kedarnath">
    <div class="card-body">
        <h5 class="card-title">Kedarnath Spiritual Retreat</h5>
        <p>2N Guptkashi | 1N Kedarnath | 1N Rishikesh</p>
        <p>🛕 🚶‍♂️ 🌄 🌿<br>✔ Kedarnath Temple, Bhairavnath, Ganga Aarti</p>
        <p><del>₹28,999</del> <strong class="package-price">₹22,999</strong></p>
        <p>💳 Easy EMI: ₹3,833/month</p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>
 

    <!-- Card 4 -->
  <div class="card m-3" style="width: 22rem;">
    <img src="resources/images/package/badrinath.jpeg" class="card-img-top" alt="Badrinath">
    <div class="card-body">
        <h5 class="card-title">Badrinath Sacred Journey</h5>
        <p>2N Joshimath | 1N Badrinath | 1N Haridwar</p>
        <p>🛕 🏞️ 🔔 🌄<br>✔ Badrinath Temple, Mana Village, Ganga Aarti</p>
        <p><del>₹26,999</del> <strong class="package-price">₹20,999</strong></p>
        <p>💳 Easy EMI: ₹3,499/month</p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>
  
<!-- Card 5 -->
<div class="card m-3" style="width: 22rem;">
    <img src="resources/images/package/ayodhya.jpeg" class="card-img-top" alt="Ayodhya">
    <div class="card-body">
        <h5 class="card-title">Ayodhya Spiritual Journey</h5>
        <p>2N Ayodhya</p>
        <p>🛕 🔔 🌸 🙏<br>✔ Ram Mandir, Saryu Aarti, Hanuman Garhi</p>
        <p><del>₹16,499</del> <strong class="package-price">₹12,499</strong></p>
        <p>💳 Easy EMI: ₹2,083/month</p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>


    <!-- Card 6 -->
  <div class="card m-3" style="width: 22rem;">
    <img src="resources/images/prayagraj.jpg" class="card-img-top" alt="Prayagraj Sangam">
    <div class="card-body">
        <h5 class="card-title">Prayagraj Sangam Pilgrimage</h5>
        <p>2N Prayagraj | 1N Varanasi</p>
        <p>🌊 🕉️ 🔱 📿<br>✔ Triveni Sangam, Akshayavat, Kumbh Snan</p>
        <p><del>₹14,999</del> <strong class="package-price">₹11,999</strong></p>
        <p>💳 Easy EMI: ₹1,999/month</p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>
  

    <!-- Card 7 -->
 <div class="card m-3" style="width: 22rem;">
    <img src="resources/images/package/rameswar.webp" class="card-img-top" alt="Rameswaram">
    <div class="card-body">
        <h5 class="card-title">Sacred Shores – Rameswaram</h5>
        <p>2N Rameswaram | 1N Madurai</p>
        <p>🛕 🌊 🚂 🔱<br>✔ Ramanathaswamy Temple, Dhanushkodi, Pamban Bridge</p>
        <p><del>₹25,999</del> <strong class="package-price">₹19,499</strong></p>
        <p>💳 Easy EMI: ₹3,249/month</p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>
 
    <!-- Card 8 -->
 <div class="card m-3" style="width: 22rem;">
    <img src="resources/images/package/dwarka.jpeg" class="card-img-top" alt="Dwarka and Somnath">
    <div class="card-body">
        <h5 class="card-title">Divine Gujarat – Dwarka & Somnath</h5>
        <p>2N Dwarka | 1N Somnath</p>
        <p>🛕 🌊 🚩 🚆<br>✔ Dwarkadhish Temple, Somnath Jyotirlinga, Triveni Sangam</p>
        <p><del>₹22,499</del> <strong class="package-price">₹17,999</strong></p>
        <p>💳 Easy EMI: ₹2,999/month</p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>
 

<!-- Card 9 -->
<div class="card m-3" style="width: 22rem;">
    <img src="resources/images/blogs/rishikesh.jpg" class="card-img-top" alt="Amritsar">
    <div class="card-body">
        <h5 class="card-title">Amritsar – Golden Path Retreat</h5>
        <p>2N Amritsar | 1N Wagah Border</p>
        <p>🙏 🛕 ✨ 🇮🇳<br>✔ Golden Temple, Wagah Ceremony, Jallianwala Bagh</p>
        <p><del>₹19,999</del> <strong class="package-price">₹15,499</strong></p>
        <p>💳 Easy EMI: ₹2,583/month</p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>

<!-- Card 10 -->
<div class="card m-3" style="width: 22rem;">
    <img src="resources/images/prayagraj.jpg" class="card-img-top" alt="Bodh Gaya">
    <div class="card-body">
        <h5 class="card-title">Bodh Gaya – Path of Enlightenment</h5>
        <p>2N Bodh Gaya | 1N Nalanda</p>
        <p>🧘‍♂️ 🌳 🔔 🕊️<br>✔ Mahabodhi Temple, Bodhi Tree, Nalanda University</p>
        <p><del>₹22,999</del> <strong class="package-price">₹17,999</strong></p>
        <p>💳 Easy EMI: ₹2,999/month</p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>

<!-- Card 11 -->
<div class="card m-3" style="width: 22rem;">
    <img src="resources/images/blogs/rishikesh.jpg" class="card-img-top" alt="Haridwar & Rishikesh">
    <div class="card-body">
        <h5 class="card-title">Haridwar & Rishikesh Serenity</h5>
        <p>2N Haridwar | 1N Rishikesh</p>
        <p>🕉️ 🌊 🔔 🧘‍♂️<br>✔ Ganga Aarti, Laxman Jhula, Triveni Ghat</p>
        <p><del>₹21,999</del> <strong class="package-price">₹17,499</strong></p>
        <p>💳 Easy EMI: ₹2,916/month</p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>

<!-- Card 12 -->
<div class="card m-3" style="width: 22rem;">
    <img src="resources/images/package/mahakalehswar.jpg" class="card-img-top" alt="Mahakaleshwar">
    <div class="card-body">
        <h5 class="card-title">Ujjain Mahakaleshwar Yatra</h5>
        <p>2N Ujjain</p>
        <p>🛕 🔱 🙏 🕉️<br>✔ Mahakaleshwar Jyotirlinga, Ram Ghat, Kal Bhairav Temple</p>
        <p><del>₹22,999</del> <strong class="package-price">₹17,999</strong></p>
        <p>💳 Easy EMI: ₹2,999/month</p>
        <a href="login" class="btn btn-warning w-100">Book Now</a>
    </div>
</div>
</div>
 </div>
</div>

        <jsp:include page="common/general_footer.jsp" />
        
    </div>

</body>
</html>
