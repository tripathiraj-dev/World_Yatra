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
    body {
      background-color: #FFEDD4 !important;
    }

    .card {
      background-color: #fffce8;
      border: none;
      box-shadow: 0 0 15px rgba(0,0,0,0.1);
      border-radius: 15px;
    }

    .btn-warning {
      background-color: #ffc107;
      border: none;
    }

    .btn-warning:hover {
      background-color: #e0a800;
    }
  </style>
</head>
<body>

  <div class="container-fluid">
    
    <!-- Header Include -->
    <jsp:include page="../common/admin_header.jsp"></jsp:include>

    <!-- Main Content -->
    <div class="row main justify-content-center p-4" style="min-height:550px;">
      <div class="col-sm-6">
        <div class="card p-4">
          <h3 class="text-center text-primary mb-4">
            <i class="bi bi-bell-fill text-warning"></i> Notification
          </h3>

          <form action="../admin/saveevent" method="post">
            <div class="mb-3">
              <label for="notificationText" class="form-label fw-semibold">Enter Your Message</label>
              <textarea class="form-control rounded-3" name="event_msg" id="notificationText" rows="4" placeholder="Type your notification here..." required></textarea>
            </div>

            <div class="text-center">
              <button type="submit" class="btn btn-warning px-4 shadow-sm">
                <i class="bi bi-send"></i> Send Notification
              </button>
              <%
    String msg = "";
    if(request.getAttribute("msg") != null) {
        msg = request.getAttribute("msg").toString();
    }
%>
<p class="bg-danger text-white h5 text-center mt-2"><%= msg %></p>
              
            
            </div>
          </form>
        </div>
      </div>
    </div>

    <!-- Footer Include -->
    <jsp:include page="../common/admin_footer.jsp"></jsp:include>

  </div>

</body>
</html>
