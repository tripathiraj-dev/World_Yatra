<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%
    String pkg_id=request.getParameter("pkg_id");
    if(pkg_id==null) pkg_id ="";%>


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
    <jsp:include page="../common/user_header.jsp"></jsp:include>

    <!-- Main Content -->
    <div class="row main justify-content-center p-4" style="min-height:550px;">
      <div class="row">
        <!-- Image Section -->
        <div class="col-sm-6">
          <img src="../resources/images/kashmir.jpg" alt="package Image"/>
        </div>

        <!-- Form Section -->
        <div class="col-sm-6 " style="border-radius:20px; box-shadow:5px 5px 15px rgba(0,0,0,0.5); background-color:orange;">
          <div class="form-section mt-4 mb-4">
            <h1 class="text-center text-light">Book Package HERE!</h1>
            <%
    if (request.getAttribute("res") != null) {
        String result = request.getAttribute("res").toString();
    %>
        <p class="text-center red text-success h5"><%= result %></p>
    <%
    }
    %>
            <form action="../user/SubmitBooking" method="post" class="mt-4">
        <div class="mb-3">
        <div class="mb-3">
                        <label>Package ID</label>
                        <input type="text" class="form-control" name="pkgId" value="<%=pkg_id%>" readonly>
                    </div>
                        <label>Travel Date</label>
                        <input type="date" class="form-control" name="travel_date" required>
                    </div>

                    <div class="mb-3">
                        <label>No. of Guests</label>
                        <input type="number" class="form-control" name="adult" min="1" max="500" required>
                    </div>

                  

                    
                     <div class="mb-3">
                      <label> Remarks/Special Request.</label>
                     <textarea name="remark" rows="6" placeholder="Type your Remarks/Special Request here..." required class="form-control"></textarea>
                       </div>
                       
                    <div class="d-grid">
                        <button type="submit" class="btn btn-success">Book Now</button>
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




