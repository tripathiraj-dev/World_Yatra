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
    <jsp:include page="../common/user_header.jsp"></jsp:include>

    <!-- Main Content -->
    <div class="row main justify-content-center p-4" style="min-height:500px;">
      <div class="row">
        <!-- Image Section -->
        <div class="col-sm-6">
          <img src="../resources/images/cmpbgimg.jpg" alt="Email Image"/>
        </div>

        <!-- Form Section -->
        <div class="col-sm-6" style="border-radius:20px; background-color:orange; box-shadow:5px 5px 15px rgba(0,0,0,0.5);">
          <div class="form-section mt-4 mb-6">
            <h1 class="text-center text-light">Write Your Complain Here!....</h1>
                                          <%

    if (request.getAttribute("res") != null) {
        String result = request.getAttribute("res").toString();
    %>
        <p class="text-center red text-success h5"><%= result %></p>
    <%
    }
    %>

     
               <form action="savecomplaint" method="post">
                  
                  <div class="mb-3">
                     <label for="subject" class="form-label"><b>Subject:-</b></label>
                     <input type="text" class="form-control" id="subject" name="subject" placeholder="Enter subject" required>
                  </div>

                  <div class="mb-3">
                     <label for="message" class="form-label"><b>Complaint Message:-</b></label>
                     <textarea class="form-control" id="message" name="message" rows="6" placeholder="Describe your complaint..." required></textarea>
                  </div>

                  <div class="d-grid">
                     <button type="submit" class="btn btn-success btn-lg">Submit</button>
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





