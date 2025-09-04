<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>World Yatra</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        .logo {
            margin-top: 9px;
        }
        .sitename {
            font-family: 'Segoe UI', sans-serif;
        }
        .wel {
            font-style: italic;
            color: #ccc;
        }
        .logo img {
            height: 100px;
            width: 100%;
            object-fit: contain;
        }
        .sitename {
            color: white;
            padding-top: 25px;
        }
        .sitename h1 {
            font-size: 24px;
            margin: 0;
        }
        .sitename p {
            font-size: 14px;
            font-style: italic;
            margin: 0;
            color: #ddd;
        }

        /* 👇 FIX for blue underline on icons */
        .social-icons a {
            font-size: 20px;
            margin-right: 10px;
            text-decoration: none !important;
        }

        .social-icons a:hover {
            opacity: 0.8;
        }
    </style>
</head>

<body>

<!-- HEADER -->
<div class="row header" style="min-height:120px;background-color:black;">
    <div class="col-sm-3 logo">
        <img src="<c:url value='/resources/images/logo2.png' />" width="100%" height="100px" />
    </div>
    <div class="col-sm-7 sitename text-center text-white pt-4 h1">
        "Discover the World with Us"
        <p class="wel h6">"Your Adventure Starts Here."</p>
    </div>
    <div class="col-sm-2 pt-5 text-end social-icons">
        <a href="https://www.facebook.com/rajkumar.tripathi.509994">
            <i class="bi bi-facebook me-3" style="color:blue;font-size:24px;"></i>
        </a>
        <a href="#">
            <i class="bi bi-twitter-x me-3" style="color:white;font-size:24px;"></i>
        </a>
        <a href="https://www.instagram.com/rr_rajktripathi/">
            <i class="bi bi-instagram me-3" style="color:red;font-size:24px;"></i>
        </a>
        <a href="https://wa.me/918542093304">
            <i class="bi bi-whatsapp" style="color:green;font-size:24px;"></i>
        </a>
    </div>
</div>

<!-- SECONDARY NAVIGATION BAR -->
<nav class="navbar navbar-expand-lg navbar-light bg-light shadow-sm py-2">
  <div class="container-fluid px-4">
    <a class="navbar-brand fw-bold text-primary" href="dashboard">
      <i class="bi bi-speedometer2 me-1"></i>  Admin Dashboard
    </a>

    <div class="dropdown ms-auto">
      <button class="btn btn-outline-primary dropdown-toggle" type="button" id="settingsDropdown" data-bs-toggle="dropdown" aria-expanded="false">
        <i class="bi bi-gear-fill me-1"></i> Settings
      </button>
      <ul class="dropdown-menu dropdown-menu-end" aria-labelledby="settingsDropdown">
        <li><a class="dropdown-item" href="changepass"><i class="bi bi-key me-2"></i>Change Password</a></li>
        <li><a class="dropdown-item" href="logout"><i class="bi bi-box-arrow-right me-2"></i>Logout</a></li>
      </ul>
    </div>
  </div>
</nav>

</body>
</html>
