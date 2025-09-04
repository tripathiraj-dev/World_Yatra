<%@page import="java.sql.ResultSet"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page contentType="text/html; charset=UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>WorldYatra !</title>
    
    <jsp:include page="../common/mylinks.jsp"></jsp:include>
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body>
    <div class="container-fluid" style="background-color:#FFEDD4;">
        <!-- Header -->
        <jsp:include page="../common/user_header.jsp"></jsp:include>

        <!-- Page Heading -->
        <div class="heading text-center mt-3 h3 text-warning">Trending Packages !</div>

        <!-- Packages Section -->
        <div class="container mt-4">
            <div class="row">
                <%
                if (request.getAttribute("result") != null) {
                    ResultSet rs = (ResultSet) request.getAttribute("result");
                    try { 
                        while (rs.next()) {
                %>
                <div class="col-md-4 mb-4">
                    <div class="card h-100 shadow-sm" style="background-color:azure;">
                        <img src="../resources/pkg_pics/<%=rs.getString("pkg_photo") %>" 
                             class="card-img-top" 
                             style="height: 250px; object-fit: cover;">
                        <div class="card-body d-flex flex-column">
                            
                            <p><b>Location:-</b><i class="bi bi-geo-alt-fill text-danger"></i><strong><%=rs.getString("destination") %></strong></p>
                            <p><b>Description:-</b><%=rs.getString("pkg_desc") %></p>
                            <p class="mb-1"><b>Duration:</b> <%=rs.getString("duration") %></p>
                            <h5 class="my-4 text-success">Includes</h5>
        <div class="d-flex justify-content-start align-items-center gap-3 mb-2 flex-wrap">
          <div class="d-flex flex-column align-items-center text-center">
            <i class="bi bi-car-front fs-4 text-dark"></i>
            <small>Transfers</small>
          </div>
          <div class="d-flex flex-column align-items-center text-center">
            <i class="bi bi-building fs-4 text-dark"></i>
            <small>Hotels</small>
          </div>
          <div class="d-flex flex-column align-items-center text-center">
            <i class="bi bi-fork-knife fs-4 text-dark"></i>
            <small>Meals</small>
          </div>
        </div>
                            <p><strong class="package-price"><i class="bi bi-currency-rupee"></i><%=rs.getString("pkg_rate") %></strong></p>
                            <a href="bookpackage?pkg_id=<%= java.net.URLEncoder.encode(rs.getString("pkg_id"), "UTF-8") %>" class="btn btn-primary mt-auto w-100">Book Now</a>

                        </div>
                    </div>
                </div>
                <%
                        }
                    } catch (Exception e) {
                        out.print("<div class='text-danger text-center'>Sorry! Due to a technical error, we are unable to process your request: " + e.getMessage() + "</div>");
                    }
                } else {
                    out.print("<h2 class='text-center text-warning bg-dark mt-2'>No records in Database</h2>");
                }
                %>
            </div> <!-- /.row -->
        </div> <!-- /.container -->
    </div> <!-- /.container-fluid -->

    <!-- Footer -->
    <jsp:include page="../common/user_footer.jsp"></jsp:include>

    <!-- Bootstrap JS (optional for some components) -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
