<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Admin Dashboard - Change Password</title>
    <jsp:include page="../common/mylinks.jsp"></jsp:include>
    <style>
        body {
            background-color: #FFEDD4 !important;
        }

        .contact-form {
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
        }

        .contact-form h3 {
            text-align: center;
            margin-bottom: 25px;
            font-weight: bold;
            color: #343a40;
        }

        .form-label {
            font-weight: 500;
            margin-top: 10px;
        }

        .btn-primary {
            margin-top: 20px;
        }
    </style>
</head>
<body>
    <div class="container-fluid">
        <jsp:include page="../common/admin_header.jsp"></jsp:include>

        <div class="row main py-5" style="min-height:550px;">
            <div class="col-sm-3"></div>
            
            <div class="col-sm-6">
                <div class="contact-form">
                    <h3> <i class="bi bi-shield-lock-fill"></i>&nbsp;Change Password</h3>
                                  <%
    String msg = "";
    if(request.getAttribute("msg") != null) {
        msg = request.getAttribute("msg").toString();
    }
%>
<p class="bg-danger text-white h5 text-center mt-2"><%= msg %></p>
              
      
                    <form action="../admin/updatepass" method="post" >
                        <label class="form-label"><i class="bi bi-key-fill"></i>&nbsp;Current Password</label>
                        <input type="password" name="cur_pass" class="form-control" placeholder="Enter current password" required>

                        <label class="form-label"><i class="bi bi-key-fill"></i>&nbsp;New Password</label>
                        <input type="password" name="new_pass" class="form-control" placeholder="Enter new password" required>

                        <label class="form-label"><i class="bi bi-key-fill"></i>&nbsp;Confirm New Password</label>
                        <input type="password" name="conf_pass" class="form-control" placeholder="Confirm new password" required>

                        <button type="submit" class="btn btn-primary w-100">Update Password</button>
                    </form>
                </div>
            </div>

            <div class="col-sm-3"></div>
        </div>

        <jsp:include page="../common/admin_footer.jsp"></jsp:include>
    </div>
</body>
</html>
