<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>


<html>
<head>
  <meta charset="ISO-8859-1">
  <title>Admin Dashboard - Notification</title>

  <!-- Bootstrap + Icons -->
  <jsp:include page="../common/mylinks.jsp"></jsp:include>

  <style>
    .form-section {
      padding: 20px;
    }
    img {
      width: 100%;
      border-radius: 10px;
      box-shadow: 5px 5px 15px rgba(0,0,0,0.5);
    }
  </style>
</head>
<body>

  <div class="container-fluid">

    <!-- Header Include -->
    <jsp:include page="../common/admin_header.jsp"></jsp:include>

    <!-- Main Content -->
    <div class="row main justify-content-center p-4" style="min-height:550px;">
      <div class="row">
        <!-- Image Section -->
        <div class="col-sm-6">
          <img src="../resources/images/addpkgbgimg.jpg" alt="Email Image"/>
        </div>

        <!-- Form Section -->
        <div class="col-sm-6  " style="border-radius:20px;background-color:orange; box-shadow:5px 5px 15px rgba(0,0,0,0.5);">
          <div class="form-section mt-4 mb-4">
            <h1 class="text-center text-light">Add Package...</h1>
           
               <%
    if (request.getAttribute("msg") != null) {
        String result = request.getAttribute("msg").toString();
    %>
        <p class="text-center bg-light text-success h5"><%= result %></p>
    <%
    }
    %>
        <form action="../admin/savePackage" method="post" enctype="multipart/form-data">
            
            <div class="mb-3">
                <label for="location" class="form-label"> Package ID:-</label>
                <input type="text" class="form-control" id="location" name="pkg_id" required>
            </div>
            
            <div class="mb-3">
                <label for="title" class="form-label">Destination</label>
                <input type="text" class="form-control" id="title" name="pkg_loc" required>
            </div>
            <div class="mb-3">
                <label for="duration" class="form-label">Duration</label>
                <input type="text" class="form-control" id="duration" name="pkg_duration" placeholder="eg. 4D|3N" required>
            </div>

            <div class="mb-3">
                <label for="price" name="pkg_rate" class="form-label">Package Price</label>
                <input type="number" class="form-control" id="" name="pkg_rate" required>
            </div>

            

            <div class="mb-3">
                <label for="content" class="form-label">Description</label>
                <textarea class="form-control" id="content" name="pkg_desc" rows="5" placeholder="Add Package description..." required></textarea>
            </div>

            <div class="mb-3">
                <label for="photos" class="form-label">Upload Photos</label>
                <input class="form-control" type="file" id="photos" name="pkg_pic" multiple accept="image/*">
            </div>

            <div class="text-center my-5">
                <button type="submit" class="btn btn-success">Save Package</button>
            </div>
        </form>
            
          </div>
        </div>
      </div>
    </div>

    <!-- Footer Include -->
    <jsp:include page="../common/admin_footer.jsp"></jsp:include>

  </div>

</body>
</html>


