<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Welcome to World Yatra | Home</title>
        <jsp:include page="common/mylinks.jsp"></jsp:include>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        
        <style>
        body{
        overflow-x:hidden;
        }
      
.card-body i {
  font-size: 18px;
  color: #007bff;
  transition: transform 0.3s;
}
.card-body i:hover {
  transform: scale(1.2);
  color: #ff6600;
}


.card h6 {
  font-size: 1rem;
}

.card:hover {
  background-color: orange;
  box-shadow: rgba(0, 0, 0, 0.35) 0 5px 15px;
}


.bottom-nav {
  background-color: #FFEDD4;
  padding: 15px 30px;
  box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.3);
}


.bottom-nav .nav-btn {
  border: 2px solid black;
  background: transparent;
  color: black;
  font-weight: bold;
  margin-left: 15px;
  padding: 8px 20px;
  border-radius: 30px;
  transition: all 0.3s ease-in-out;
}

.bottom-nav .nav-btn:hover {
  background-color: orange;
  color: #0f2027;
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(255, 255, 255, 0.3);
}

.scrolling-cards {
  display: flex;
  overflow-x: auto;
  gap: 1rem;
  padding: 1rem;
  scroll-behavior: smooth;
}


.scrolling-cards::-webkit-scrollbar {
  height: 8px;
}
.scrolling-cards::-webkit-scrollbar-thumb {
  background: #888;
  border-radius: 4px;
}
.scrolling-cards::-webkit-scrollbar-track {
  background: #f1f1f1;
}


.scroll-card {
  flex: 0 0 auto;
  width: 250px;
  height: 420px;
}


.scroll-card img {
  height: 240px ;
  object-fit: cover;
  border-top-left-radius: 10px;
  border-top-right-radius: 10px;
}


.card-title {
  font-size: 1.3rem;
  font-weight: bold;
}

.card-text {
  font-size: 1rem;
}

.home-container {
  padding: 60px 20px;
  background: #fff;
}


.home-content {
  display: flex;
  flex-wrap: wrap;
  justify-content: space-between;
  max-width: 1200px;
  margin: auto;
  gap: 30px;
}


.about-box,
.choose-box {
  flex: 1 1 45%;
}


.about-box h3,
.choose-box h3 {
  font-weight: bold;
  margin-bottom: 20px;
}


.about-box p {
  margin-bottom: 12px;
  color: #555;
}


.btn-enquiry {
  background: #007bff;
  color: white;
  border: none;
  padding: 10px 25px;
  border-radius: 30px;
  font-weight: bold;
  transition: 0.3s ease;
  box-shadow: 0 8px 20px rgba(0, 123, 255, 0.2);
}

.btn-enquiry:hover {
  background: #0056b3;
  box-shadow: 0 10px 25px rgba(0, 123, 255, 0.3);
}


.choose-box ul {
  list-style: none;
  padding-left: 0;
}

.choose-box ul li {
  margin-bottom: 12px;
  font-size: 16px;
}

.choose-box ul li::before {
  content: "✔";
  color: green;
  margin-right: 10px;
}


@media (max-width: 768px) {
  .scroll-card {
    width: 80%;
  }
  .home-content {
    flex-direction: column;
    align-items: center;
  }
  .about-box,
  .choose-box {
    flex: 1 1 100%;
  }
}
       
</style>
  
      
    </head>
    <body>
      <div class="container-fluid">
        <jsp:include page="common/general_header.jsp"></jsp:include>
        <!-- notification start -->
        <%@page import="java.sql.ResultSet"%>
        <div class="row " style="min-height:40px; background-color:white;">
        <div class="col-sm-2  text-white text-center pt-2 "style="background-color:orange;">Important Info</div>
        <div class="col-sm-10 pt-2">
        <marquee direction="left" onmouseover="stop()" onmouseout="start()">
        <%
          if(request.getAttribute("noti")!=null)
          {
        	  ResultSet rs=(ResultSet)request.getAttribute("noti");
        	  int x=1;
        	  while(rs.next())
        	  {
        		  String nmsg=rs.getString("notification"); //coll namein table on db
        		  out.print("<span style='margin-left:10px; margin-right:5px;'><i class='bi bi-circle-fill' style='color:navy;margin:4px;font-size:11px;'></i>"+nmsg+"</span>");
        		  if(x==1)
        		  {
        			  out.print("<img src='resources/images/new1.gif' style='width:50px;height:35px;'/>");
        		      x++;
        		  }
        		  out.print("<i class='bi bi-arrows-vertical' style='color:gray;'></i>");
        	  }
          }
        %>
        </marquee>
        </div>
        </div>
        <!-- notification end -->
        <div class="row main" style="min-height:600px; background-color:azure">
        <!-- slider -->
        <div id="carouselExampleCaptions" class="carousel slide">
  <div class="carousel-indicators">
    <button type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide-to="0" class="active" aria-current="true" aria-label="Slide 1"></button>
    <button type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide-to="1" aria-label="Slide 2"></button>
    <button type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide-to="2" aria-label="Slide 3"></button>
  </div>
  <div class="carousel-inner" >
    <div class="carousel-item active" style="width:100%; height:500px;">
      <img src="${pageContext.request.contextPath}/resources/images/hy.png" class="d-block w-100" alt="...">
      <div class="carousel-caption d-none d-md-block">
        <h5 class="text-warning">Beauty Of Nature</h5>
        <p class="text-warning">Camp under a million stars in untouched valleys.</p>
      </div>
    </div>
    <div class="carousel-item" style="width:100%; height:500px;">
      <img src="${pageContext.request.contextPath}/resources/images/ban.png" class="d-block w-100" alt="...">
      <div class="carousel-caption d-none d-md-block">
        <h5 class="text-warning">Explore the Spiritual Soul of India</h5>
        <p class="text-warning">A journey through colors, culture, and calm.</p>
      </div>
    </div>
    <div class="carousel-item" style="width:100%; height:500px;">
      <img src="${pageContext.request.contextPath}/resources/images/wordyatrabanner.png" class="d-block w-100" alt="...">
      <div class="carousel-caption d-none d-md-block">
        <h5 class="text-warning"> Breathe by the Ocean</h5>
        <p class="text-warning">Where time slows down with every wave.</p>
      </div>
    </div>
  </div>
  <button class="carousel-control-prev" type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide="prev">
    <span class="carousel-control-prev-icon" aria-hidden="true"></span>
    <span class="visually-hidden">Previous</span>
  </button>
  <button class="carousel-control-next" type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide="next">
    <span class="carousel-control-next-icon" aria-hidden="true"></span>
    <span class="visually-hidden">Next</span>
  </button>
</div>
<br><br><br>
<!-- slider end -->
<!-- card start -->
<div class="col-sm-12 our"><h2>Our Packages:-</h2></div>
<div class="scrolling-cards bg-light">

  <!-- Card 1 -->
  <div class="card scroll-card">
    <img src="${pageContext.request.contextPath}/resources/images/wedding.jpg" class="card-img-top" alt="...">
    <div class="card-body text-center">
      <h5 class="card-title">Wedding Package</h5>
      <p class="card-text">Celebrate love with elegance and charm.</p>
      <div class="d-flex justify-content-center gap-3 my-2">
        <i class="fas fa-taxi" title="Taxi Included"></i>
        <i class="fas fa-plane" title="Flight Included"></i>
        <i class="fas fa-hotel" title="Hotel Stay"></i>
      </div>
      <h6 class="text-danger fw-bold mb-2">₹12,500 / Person</h6>
      <a href="wedding" class="btn btn-sm btn-outline-primary">Book Now</a>
    </div>
  </div>

  <!-- Card 2 -->
  <div class="card scroll-card">
    <img src="${pageContext.request.contextPath}/resources/images/tour.jpg" class="card-img-top" alt="...">
    <div class="card-body text-center">
      <h5 class="card-title">Destination Package</h5>
      <p class="card-text">Explore stunning locations around the world.</p>
      <div class="d-flex justify-content-center gap-3 my-2">
        <i class="fas fa-taxi"></i>
        <i class="fas fa-plane"></i>
        <i class="fas fa-hotel"></i>
      </div>
      <h6 class="text-danger fw-bold mb-2">₹18,000 / Person</h6>
      <a href="destination" class="btn btn-sm btn-outline-primary">Book Now</a>
    </div>
  </div>

  <!-- Card 3 -->
  <div class="card scroll-card">
    <img src="${pageContext.request.contextPath}/resources/images/honeymoon1.jpg" class="card-img-top " alt="...">
    <div class="card-body text-center">
      <h5 class="card-title">Honeymoon Package</h5>
      <p class="card-text">Romantic getaways to cherish forever.</p>
      <div class="d-flex justify-content-center gap-3 my-2">
        <i class="fas fa-taxi"></i>
        <i class="fas fa-plane"></i>
        <i class="fas fa-hotel"></i>
      </div>
      <h6 class="text-danger fw-bold mb-2">₹22,000 / Couple</h6>
      <a href="honeymoon" class="btn btn-sm btn-outline-primary">Book Now</a>
    </div>
  </div>

  <!-- Card 4 -->
  <div class="card scroll-card">
    <img src="${pageContext.request.contextPath}/resources/images/family.jpg" class="card-img-top" alt="...">
    <div class="card-body text-center">
      <h5 class="card-title">Family Package</h5>
      <p class="card-text">Fun-filled adventures for the whole family.</p>
      <div class="d-flex justify-content-center gap-3 my-2">
        <i class="fas fa-taxi"></i>
        <i class="fas fa-plane"></i>
        <i class="fas fa-hotel"></i>
      </div>
      <h6 class="text-danger fw-bold mb-2">₹15,000 / Member</h6>
      <a href="family" class="btn btn-sm btn-outline-primary">Book Now</a>
    </div>
  </div>

  <!-- Card 5 -->
  <div class="card scroll-card">
    <img src="${pageContext.request.contextPath}/resources/images/sadhu.jpg" class="card-img-top" alt="...">
    <div class="card-body text-center">
      <h5 class="card-title">Holistic Package</h5>
      <p class="card-text">Rejuvenate with yoga, meditation & nature.</p>
      <div class="d-flex justify-content-center gap-3 my-2">
        <i class="fas fa-taxi"></i>
        <i class="fas fa-plane"></i>
        <i class="fas fa-hotel"></i>
      </div>
      <h6 class="text-danger fw-bold mb-2">₹10,000 / Person</h6>
      <a href="holistic" class="btn btn-sm btn-outline-primary">Book Now</a>
    </div>
  </div>

  <!-- Card 6 -->
  <div class="card scroll-card">
    <img src="${pageContext.request.contextPath}/resources/images/international.jpg" class="card-img-top" alt="...">
    <div class="card-body text-center">
      <h5 class="card-title">International Package</h5>
      <p class="card-text">Discover the beauty beyond borders.</p>
      <div class="d-flex justify-content-center gap-3 my-2">
        <i class="fas fa-taxi"></i>
        <i class="fas fa-plane"></i>
        <i class="fas fa-hotel"></i>
      </div>
      <h6 class="text-danger fw-bold mb-2">₹45,000 / Person</h6>
      <a href="international" class="btn btn-sm btn-outline-primary">Book Now</a>
    </div>
  </div>

</div>
<!-- card close -->

<!-- Blogs -->
<div class="container my-5">
  <h3 class="mb-4">Latest Blogs</h3>

  <div class="row mb-4">
    <!-- Blog 1 -->
    <div class="col-md-4 d-flex">
      <img src="${pageContext.request.contextPath}/resources/images/kashmir.jpg" alt="Blog Image" 
           style="width: 150px; height: 150px; object-fit: cover; border: 1px solid #ccc; margin-right: 15px;">
      <div>
        <h5 class="mb-1">Kashmir Blogs</h5>
        <p class="mb-0 text-muted">Kashmir, known as “Heaven on Earth,” is famous for its stunning natural beauty, with snow-covered mountains, green valleys, and peaceful lakes. Dal Lake and shikara rides offer a serene escape, while the region’s rich culture and traditional crafts add to its charm.</p>
      </div>
    </div>
    
     <div class="col-md-4 d-flex">
      <img src="${pageContext.request.contextPath}/resources/images/sadhu.jpg" alt="Blog Image" 
           style="width: 150px; height: 150px; object-fit: cover; border: 1px solid #ccc; margin-right: 15px;">
      <div>
        <h5 class="mb-1">Kedarnath Blogs</h5>
        <p class="mb-0 text-muted">Kedarnath is a sacred Himalayan town known for the ancient Kedarnath Temple dedicated to Lord Shiva. Surrounded by snowy peaks, it offers a peaceful and spiritual experience to devotees.
        </p>
      </div>
    </div>
    

    <!-- Blog 2 -->
    <div class="col-md-4 d-flex">
      <img src="${pageContext.request.contextPath}/resources/images/tour.jpg" alt="Blog Image"
           style="width: 150px; height: 150px; object-fit: cover; border: 1px solid #ccc; margin-right: 15px;">
      <div>
        <h5 class="mb-1">Haridwar Blogs</h5>
        <p class="mb-0 text-muted">Haridwar is a sacred city on the banks of the Ganga River, known for its spiritual atmosphere and ancient temples. Devotees gather here to take a holy dip and attend the famous Ganga Aarti at Har Ki Pauri.</p>
      </div>
    </div>
  </div>
</div>
<!-- Blogs close -->

<div class="home-container">
  <div class="home-content">
    
    <!-- About Us Section -->
    <div class="about-box">
      <h3>About Us</h3>
      <p>Welcome to WorldYatra – your trusted travel partner. We bring you the best travel experiences with expert planning and care.</p>
      <p>Our team is passionate about making your journey unforgettable.</p>
      <p>Explore destinations, cultures, and adventures with us!</p>
      
    </div>

    <!-- Why Choose Us Section -->
    <div class="choose-box">
      <h3>Why Choose Us</h3>
      <ul>
        <li>24x7 Support</li>
        <li>Affordable Packages</li>
        <li>Experienced Travel Guides</li>
      </ul>

      <!-- Inquiry Button -->
      <button class="btn-enquiry mt-4" data-bs-toggle="modal" data-bs-target="#enquiryModal">
        Enquiry Now
      </button>
    </div>

  </div>
</div>

<!-- Enquiry Modal -->
<div class="modal fade" id="enquiryModal" tabindex="-1" aria-labelledby="enquiryModalLabel" aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content">
      <form action="saveenquiry" method="post">
        <div class="modal-header">
          <h5 class="modal-title" id="enquiryModalLabel">Enquiry Form</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <div class="modal-body">
          <input type="text" name="name" class="form-control mb-3" placeholder="Your Name" required>
          <input type="text" name="mobno" class="form-control mb-3" placeholder="Mobile No." required>
          <input type="text" name="email" class="form-control mb-3" placeholder="Your Email" required>
          
          <textarea name="query" class="form-control" rows="3" placeholder="Your Message" required></textarea>
        </div>
        <div class="modal-footer">
          <button type="submit" class="btn btn-primary w-100">Send Enquiry</button>
        </div>
      </form>
      <%
        if(request.getAttribute("msg")!=null)
        {
        	String result=request.getAttribute("msg").toString();
        	%>
        	out.print("<script>alert('<%=result%>')</script>");
        	<% 
        }
      %>
    </div>
  </div>
</div>

<!-- 2nd nav bar -->


<div class="container-fluid bottom-nav mt-5">
  <div class="d-flex justify-content-end">
    <a href="home">
      <button class="nav-btn">Home</button>
    </a>
    <a href="userblogs">
      <button class="nav-btn"> User blogs</button>
    </a>
    <a href="AboutUS">
      <button class="nav-btn">About Us</button>
    </a>
  </div>
</div>

</div>
        
        <jsp:include page="common/general_footer.jsp"></jsp:include>
      </div>
    </body>
</html>

