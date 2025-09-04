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
          <img src="../resources/images/emailimg.jpg" alt="Email Image"/>
        </div>

        <!-- Form Section -->
        <div class="col-sm-6  " style="border-radius:20px; background-color:orange; box-shadow:5px 5px 15px rgba(0,0,0,0.5);">
          <div class="form-section mt-4 mb-4">
            <h1 class="text-center text-light">Send Email To Everyone...</h1>
                          <%
    String msg = "";
    if(request.getAttribute("msg") != null) {
        msg = request.getAttribute("msg").toString();
    }
%>
<p class="bg-danger text-white h5 text-center mt-2"><%= msg %></p>
   
            <form action="../admin/submitsend" method="post" class="mt-4">
              <div class="mb-3">
                <label for="sendto" class="form-label text-light">Email Address</label>
                <input type="email" class="form-control" id="sendto" name="sendto" placeholder="name@example.com" required>
              </div>

              <div class="mb-3">
                <label for="subject" class="form-label text-light">Subject</label>
                <input type="text" class="form-control" id="subject" name="subject" placeholder="Email Subject" required>
              </div>

              <div class="mb-3">
                <label for="message" class="form-label text-light">Message</label>
                <textarea class="form-control" id="message" name="message" rows="4" placeholder="Type your message here..." required></textarea>
              </div>

              <div class="text-center my-5">
                <button type="submit" class="btn btn-success w-50">Send</button>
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
<script>
$(document).ready(function(){
	url=window.location.href;
	equal_index=url.indexOf("=");
	if(equal_index>0)
		{
		 email=url.substr(equal_index+1);
		 $("#sendto").val(email); 
		}
	});
</script>
