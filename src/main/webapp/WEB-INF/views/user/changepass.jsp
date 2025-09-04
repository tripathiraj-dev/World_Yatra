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
          <img src="../resources/images/passbg.jpg" alt="Email Image"/>
        </div>

        <!-- Form Section -->
        <div class="col-sm-6" style="border-radius:20px; background-color:orange; box-shadow:5px 5px 15px rgba(0,0,0,0.5);">
          <div class="form-section mt-4 mb-6">
            <h1 class="text-center text-light">Change Your Password...</h1>
                                          <%
    String msg = "";
    if(request.getAttribute("msg") != null) {
        msg = request.getAttribute("msg").toString();
    }
%>
<p class="bg-danger text-white h5 text-center mt-2"><%= msg %></p>
              
      
                    <form action="../user/updatepass" method="post" >
                        <label class="form-label"><i class="bi bi-key-fill"></i>&nbsp;Current Password</label>
                        <input type="password" name="cur_pass" class="form-control" placeholder="Enter current password" required>

                        <label class="form-label"><i class="bi bi-key-fill"></i>&nbsp;New Password</label>
                        <input type="password" name="new_pass" class="form-control" placeholder="Enter new password" required>

                        <label class="form-label"><i class="bi bi-key-fill"></i>&nbsp;Confirm New Password</label>
                        <input type="password" name="conf_pass" class="form-control" placeholder="Confirm new password" required>

                        <button type="submit" class="btn btn-success my-4 w-100">Update Password</button>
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



