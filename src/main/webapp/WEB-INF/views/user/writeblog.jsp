<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html>
<head>
  <meta charset="ISO-8859-1">
  <title>Admin Dashboard - Notification</title>

  <!-- Bootstrap + Icons -->
  <jsp:include page="../common/mylinks.jsp"></jsp:include>
  <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

  <style>
    .form-section {
      padding: 20px;
    }
    img {
      width: 100%;
      border-radius: 10px;
      box-shadow: 5px 5px 15px rgba(0,0,0,0.5);
    }
    .err {
      color: red;
      font-weight: bold;
    }
  </style>

  <script>
    $(document).ready(function () {
      $("form").submit(function () {
        let status = true;
        $(".err").remove();

       

        const content = $("#content").val().trim();
       

     

    

        // Blog content
        if (content.length < 50) {
          $("#content").after("<span class='err'>Please write at least 50 characters.</span>");
          status = false;
        }

  

        return status;
      });
    });
  </script>
</head>

<body>

  <div class="container-fluid">

    <!-- Header Include -->
    <jsp:include page="../common/user_header.jsp"></jsp:include>

    <!-- Main Content -->
    <div class="row main justify-content-center p-4" style="min-height:550px;">
      <div class="row">
        <!-- Image Section -->
        <div class="col-sm-6">
          <img src="../resources/images/blogbgimg.jpg" alt="Email Image"/>
        </div>

        <!-- Form Section -->
        <div class="col-sm-6" style="border-radius:20px;background-color:orange; box-shadow:5px 5px 15px rgba(0,0,0,0.5);">
          <div class="form-section mt-4 mb-4">
            <h1 class="text-center text-light">Write Your Blogs HERE!...</h1>
            <%
              String msg = "";
              if (request.getAttribute("msg") != null) {
                  msg = request.getAttribute("msg").toString();
              }
            %>
            <p class="bg-danger text-white h5 text-center mt-2"><%= msg %></p>

            <form action="saveblog" method="post" enctype="multipart/form-data">

              <div class="mb-3">
                <label for="location" class="form-label">Location / City</label>
                <input type="text" class="form-control" id="location" name="location" placeholder="Enter city name" required>
              </div>

              <div class="mb-3">
                <label for="travelDate" class="form-label">Date of Travel</label>
                <input type="date" class="form-control" id="traveldate" name="traveldate" required>
              </div>

              <div class="mb-3">
                <label for="title" class="form-label">Blog Title</label>
                <input type="text" class="form-control" id="title" name="title" placeholder="Enter blog title" required>
              </div>

              <div class="mb-3">
                <label for="content" class="form-label">Write Blog</label>
                <textarea class="form-control" id="content" name="content" rows="7" placeholder="Write your travel experience here..." required></textarea>
              </div>

              <div class="mb-3">
                <label for="photo" class="form-label">Blog Photo</label>
                <input class="form-control" type="file" id="photo" name="travel_pic" accept="image/*" required>
              </div>

              <div class="d-grid">
                <button type="submit" class="btn btn-success btn-lg">Save Blog</button>
              </div>
            </form>

          </div>
        </div>
      </div>
    </div>

    <!-- Footer Include -->
    <jsp:include page="../common/user_footer.jsp"></jsp:include>

  </div>

</body>
</html>
