<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<head>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
  <style>
    .nav-link {
      color: black !important;
      font-size: 20px !important;
    }
    .nav-link:hover {
      cursor: pointer;
      transform: scale(1.05);
    }
    .hy {
      background-color: #FEF3C6;
    }
    .nav-link:hover::after {
      width: 100%;
    }
    .nav-link::after {
      content: '';
      display: block;
      height: 2px;
      color: transparent !important;
      background: orange;
      width: 0%;
      transition: 0.3s;
    }
    .nav-link:hover i {
      color: orange;
    }
    .dropdown:hover .dropdown-menu {
      display: block;
    }
    .wel {
      color: orange;
    }
    .logo {
      margin-top: 9px;
    }
  </style>
</head>

<!-- Header Section -->
<div class="row header" style="min-height:120px; background-color:black;">
  <div class="col-sm-3 logo">
    <img src="<c:url value='/resources/images/logo2.png' />" width="100%" height="100px" />
  </div>
  <div class="col-sm-7 sitename text-center text-white pt-4 h1">
    "Discover the World with Us"
    <p class="wel h6">"Your Adventure Starts Here."</p>
  </div>
  <div class="col-sm-2 pt-5">
    <a href="https://www.facebook.com/rajkumar.tripathi.509994">
      <i class="bi bi-facebook me-3" style="color:blue;font-size:24px"></i></a>
    <a href=""><i class="bi bi-twitter-x me-3" style="color:white;font-size:24px"></i></a>
    <a href="https://www.instagram.com/rr_rajktripathi/">
      <i class="bi bi-instagram me-3" style="color:red;font-size:24px"></i></a>
    <a href="https://wa.me/918542093304">
      <i class="bi bi-whatsapp" style="color:green;font-size:24px"></i></a>
  </div>
</div>


<div class="col-sm-12 text-center" style="background-color:#FFFBEB; height:50px; font-size:30px; color:orange; font-weight:bold;">
  Welcome User!.....
</div>

<!-- Navbar Section -->
<nav class="navbar navbar-expand-lg" style="background-color:#FFFBEB; min-height:80px;">
  <div class="container-fluid">
    <!-- Toggler Button for Mobile -->
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent"
      aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>

    <!-- Collapsible Navbar Items -->
    <div class="collapse navbar-collapse" id="navbarSupportedContent">
      <ul class="navbar-nav mx-auto mb-2 mb-lg-0">
        <li class="nav-item">
          <a class="nav-link active pe-5" aria-current="page" href="welcome">
            <i class="bi bi-house-door"></i>&nbsp;Home</a>
        </li>
        <li class="nav-item">
          <a class="nav-link pe-5" href="packages">
            <i class="bi bi-blockquote-left"></i>&nbsp;Travel Packages</a>
        </li>
        <li class="nav-item">
          <a class="nav-link pe-5" href="writeblog">
            <i class="bi bi-blockquote-left"></i>&nbsp;Blogs</a>
        </li>
        <li class="nav-item">
          <a class="nav-link pe-5" href="feedback">
            <i class="bi bi-chat-left-heart"></i>&nbsp;Feedback</a>
        </li>
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle pe-5" href="#" role="button" data-bs-toggle="dropdown"
            aria-expanded="false">
            <i class="bi bi-list"></i>&nbsp;Settings
          </a>
          <ul class="dropdown-menu">
            <li><a class="dropdown-item" href="changepass">Change Password</a></li>
            <li><a class="dropdown-item" href="logout">Log Out</a></li>
          </ul>
        </li>
      </ul>
    </div>
  </div>
</nav>
