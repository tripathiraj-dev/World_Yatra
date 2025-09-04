<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<html>
<head>
<meta charset="ISO-8859-1">
<title>Admin Dashboard</title>
<jsp:include page="../common/mylinks.jsp"></jsp:include>
<style>
    .card-box {
        height: 150px;
        border-radius: 12px;
        transition: 0.3s ease;
        text-decoration: none;
        color: inherit;
    }

    .card-box:hover {
        transform: scale(1.03);
        box-shadow: 0px 6px 20px rgba(0, 0, 0, 0.2);
        text-decoration: none;
    }

    .card-icon {
        font-size: 34px;
        margin-bottom: 10px;
    }

    .card-title {
        font-size: 15px;
        font-weight: 500;
    }
</style>
</head>
<body>
   <div class="container-fluid">
      <jsp:include page="../common/admin_header.jsp"></jsp:include>

      <div class="row main p-2" style="background-color:#FFEDD4;">
         <div class="container my-4">
            <h4 class="text-center mb-4">Welcome to Admin Zone</h4>

            <div class="row g-4 justify-content-center">

                <!-- Example Card Template -->
                <div class="col-md-3 col-sm-6">
                    <a href="manageUser" class="card-box bg-white d-flex flex-column align-items-center justify-content-center shadow text-center">
                        <i class="bi bi-person-circle card-icon text-primary"></i>
                        <div class="card-title">User Profile Manage</div>
                    </a>
                </div>

                <div class="col-md-3 col-sm-6">
                    <a href="managepackage" class="card-box bg-white d-flex flex-column align-items-center justify-content-center shadow text-center">
                        <i class="bi bi-box card-icon text-success"></i>
                        <div class="card-title">Package Management</div>
                    </a>
                </div>

                <div class="col-md-3 col-sm-6">
                    <a href="manageenquiry" class="card-box bg-white d-flex flex-column align-items-center justify-content-center shadow text-center">
                        <i class="bi bi-chat-dots card-icon text-info"></i>
                        <div class="card-title">Enquiry Manage</div>
                    </a>
                </div>

                <div class="col-md-3 col-sm-6">
                    <a href="managebookings" class="card-box bg-white d-flex flex-column align-items-center justify-content-center shadow text-center">
                        <i class="bi bi-file-earmark card-icon text-warning"></i>
                        <div class="card-title">Booking Reports</div>
                    </a>
                </div>

                <div class="col-md-3 col-sm-6">
                    <a href="managecomplaint" class="card-box bg-white d-flex flex-column align-items-center justify-content-center shadow text-center">
                        <i class="bi bi-people-fill card-icon text-danger"></i>
                        <div class="card-title">Complaint Management</div>
                    </a>
                </div>

                <div class="col-md-3 col-sm-6">
                    <a href="managefeed" class="card-box bg-white d-flex flex-column align-items-center justify-content-center shadow text-center">
                        <i class="bi bi-gear card-icon text-purple"></i>
                        <div class="card-title">Feedback Management</div>
                    </a>
                </div>

                <div class="col-md-3 col-sm-6">
                    <a href="notification" class="card-box bg-white d-flex flex-column align-items-center justify-content-center shadow text-center">
                        <i class="bi bi-bell card-icon text-dark"></i>
                        <div class="card-title">Notification</div>
                    </a>
                </div>
                
                   <div class="col-md-3 col-sm-6">
                    <a href="send" class="card-box bg-white d-flex flex-column align-items-center justify-content-center shadow text-center">
                        <i class="bi bi-bell card-icon text-dark"></i>
                        <div class="card-title">Send Email</div>
                    </a>
                </div>

             
            </div>
         </div>
      </div>

      <jsp:include page="../common/admin_footer.jsp"></jsp:include>
   </div>
</body>
</html>
