<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<head>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

  <style>
    .nav-link {
      color: black !important;
      font-size: 20px !important;
      text-decoration: none !important;
    }

    .nav-link:hover {
      cursor: pointer;
      transform: scale(1.05);
    }

    .nav-link::after {
      content: '';
      display: block;
      height: 2px;
      background: orange;
      width: 0%;
      transition: 0.3s;
    }


    .nav-item:not(.dropdown) .nav-link:hover::after {
      width: 100%;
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

    .hy {
      background-color: white;
    }


    a, a:focus, a:active, a:hover {
      text-decoration: none !important;
      outline: none !important;
      box-shadow: none !important;
      border: none !important;
    }

    i.bi {
      outline: none !important;
      border: none !important;
    }


    .dropdown-menu {
      box-shadow: none !important;
      border: none !important;
    }


    .dropdown-toggle::after {
      display: none !important;
    }
  </style>
</head>

<body>
  <!-- Header -->
  <div class="row header" style="min-height:120px;background-color:black;">
    <div class="col-sm-3 logo">
      <img src="<c:url value='/resources/images/logo2.png' />" width="100%" height="100px" />
    </div>
    <div class="col-sm-7 sitename text-center text-white pt-4 h1">
      "Discover the World with Us"
      <p class="wel h6">
        "Your Adventure Starts Here."
      </p>
    </div>
    <div class="col-sm-2 pt-5">
      <a href="https://www.facebook.com/rajkumar.tripathi.509994">
        <i class="bi bi-facebook me-3" style="color:blue;font-size:24px"></i>
      </a>
      <a href="#">
        <i class="bi bi-twitter-x me-3" style="color:white;font-size:24px"></i>
      </a>
      <a href="https://www.instagram.com/rr_rajktripathi/">
        <i class="bi bi-instagram me-3" style="color:red;font-size:24px"></i>
      </a>
      <a href="https://wa.me/918542093304">
        <i class="bi bi-whatsapp" style="color:green;font-size:24px"></i>
      </a>
    </div>
  </div>

  <!-- Navbar -->
  <div class="row menu">
    <div class="col-sm-12" style="padding:0px;margin:0px;min-height:80px; background-color:#ebdef0;">
      <nav class="navbar navbar-expand-lg" style="background-color:#FFFBEB; min-height:80px;">
        <div class="container-fluid">
          <!-- Toggler for mobile view -->
          <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent"
            aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
          </button>

          <!-- Menu Items -->
          <div class="collapse navbar-collapse" id="navbarSupportedContent">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">

              <li class="nav-item">
                <a class="nav-link active pe-5" aria-current="page" href="home">
                  <i class="bi bi-house-door"></i>&nbsp;Home
                </a>
              </li>

              <li class="nav-item dropdown">
                <a class="nav-link pe-5 dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown"
                  aria-expanded="false">
                  &nbsp;<i class="bi bi-list"></i> Travel Packages
                </a>
                <ul class="dropdown-menu">
                  <li><a class="dropdown-item" href="holistic">Holistic Package</a></li>
                  <li><a class="dropdown-item" href="destination">Destination Package</a></li>
                  <li><a class="dropdown-item" href="wedding">Wedding Package</a></li>
                </ul>
              </li>

              <li class="nav-item">
                <a class="nav-link pe-5" href="userblogs"><i class="bi bi-blockquote-left"></i>&nbsp;Blogs</a>
              </li>

              <li class="nav-item">
                <a class="nav-link pe-5" href="contact"><i class="bi bi-telephone"></i>&nbsp;Contact Us</a>
              </li>

              <li class="nav-item">
                <a class="nav-link pe-5" href="login"><i class="bi bi-box-arrow-in-left"></i>&nbsp;User Login</a>
              </li>

              <li class="nav-item pe-5">
                <a class="nav-link" href="registration"><i class="bi bi-person-add"></i>&nbsp; User Registration </a>
              </li>

            </ul>
          </div>
        </div>
      </nav>
    </div>
  </div>

  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
