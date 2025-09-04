<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login | World Yatra</title>
    <jsp:include page="common/mylinks.jsp"></jsp:include>

<style>

.login-container {
    min-height: 100vh;
   background-color:#FEF3C6;
    display: flex;
    align-items: center;
    justify-content: center;
}

.login-box {
    width: 95%;
    max-width: 1100px;
    display: flex;
    background: #fff;
    border-radius: 20px;
    overflow: hidden;
    box-shadow: 0 8px 30px rgba(0, 0, 0, 0.1);
}

.login-left {
    width: 55%;
    background: url('/resources/images/kashmir.jpg') no-repeat center center;
    background-size: cover;
    padding: 60px 30px;
    color: white;
    display: flex;
    flex-direction: column;
    justify-content: center;
}

.login-left h2 {
    font-size: 36px;
    font-weight: bold;
    margin-bottom: 15px;
    text-shadow: 1px 1px 3px rgba(0,0,0,0.9);
    color:orange;
}

.login-left p {
    font-size: 16px;
    line-height: 1.7;
    text-shadow: 1px 1px 3px rgba(0,0,0,0.8);
    color:Blue;
}

.login-right {
    width: 45%;
    padding: 50px 40px;
}

.login-right h3 {
    font-weight: 700;
    color: #007bff;
    margin-bottom: 10px;
}

.login-right p {
    color: #555;
    font-size: 15px;
    margin-bottom: 25px;
}

.form-control {
    margin-bottom: 20px;
    border-radius: 8px;
}

.btn-primary {
    border-radius: 25px;
    font-weight: bold;
}




    .login-left,
    .login-right {
        width: 100%;
    }

    .login-left {
        min-height: 250px;
        
    }

    
}
</style>
</head>
<body>
<div class="container-fluid">
    <jsp:include page="common/general_header.jsp"></jsp:include>

    

<div class="login-container">
    <div class="login-box">

        <!-- LEFT: Welcome Text + Image -->
        <div class="login-left">
            <h2>Welcome to World Yatra</h2>
            <p>Embark on your next adventure with us. Explore, book, and enjoy exclusive travel experiences across the globe.</p>
            <img src="${pageContext.request.contextPath}/resources/images/tour.jpg" class="d-block w-100 image" alt="...">
        </div>

        <!-- RIGHT: Login Form -->
        <div class="login-right">
            <h3>Login</h3>
       
                    
            <p>Access your bookings and manage your trips easily.</p>
       <c:if test="${not empty msg}">
    <p class="text-center bg-warning h6 text-danger">${msg}</p>
</c:if>
       

            <form action="processlogin" method="post">
              <label class="form-label">Select User Type:</label>
                <select name="usertype" class="form-control" required>
                    <option disabled selected>Select Type</option>
                    <option value="user">User</option>
                    <option value="admin">Admin</option>
                </select>
                  <label class="form-label"><i class="bi bi-person-fill"></i>User Id(Email ID):</label>
                <input type="text" name="userid" class="form-control"  required>
                  <label class="form-label"><i class="bi bi-key-fill"></i>Password:</label>
                <input type="password" name="pass" class="form-control" autocomplete="new-password" required>

                <div class="d-flex justify-content-between align-items-center mb-3">
                   
                    <a href="#">Forgot Password?</a>
                </div>

                <button type="submit" class="btn btn-primary w-100">Login</button>
            </form>

       

            <p class="text-center mt-3">Don't have an account? <a href="registration">Register Here</a></p>
        </div>

    </div>
</div>
    
    <jsp:include page="common/general_footer.jsp"></jsp:include>
</div>
</body>
</html>
