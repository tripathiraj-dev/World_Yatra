<%@page import="java.sql.ResultSet"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page contentType="text/html; charset=UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>WorldYatra !</title>
    <jsp:include page="common/mylinks.jsp"></jsp:include>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body style="background-color:#FFF8F0;">
    <div class="container-fluid bg-white">
        <jsp:include page="common/general_header.jsp"></jsp:include>
        <div class="heading text-center mt-3 h3 text-warning">Trending Blogs !</div>

        <!-- Our Blogs Section -->
        <%
        if (request.getAttribute("result") != null) {
            ResultSet rs = (ResultSet) request.getAttribute("result");
            try { 
                while (rs.next()) {
        %>
        <div class="container mt-4">
            <div class="row">
                <div class="row mb-4 p-3" 
                     style="border-radius: 20px; background: linear-gradient(135deg, #FFD6A5, #FFB347); box-shadow: 0 8px 16px rgba(0,0,0,0.3); transition: transform 0.3s ease;">
                    
                    <!-- Image -->
                    <div class="col-md-3">
                        <img src="resources/travel_pics/<%=rs.getString("photo_file") %>" 
                             alt="Blog Image" 
                             style="height: 100%; width: 100%; max-height: 300px; object-fit: cover; border-radius:15px; border: 3px solid #fff;">
                    </div>

                    <!-- Blog Info -->
                    <div class="col-md-4 d-flex flex-column justify-content-center p-3">
                        <h5 class="mb-3 text-dark fw-bold" style="text-shadow: 1px 1px #fff;">Title: <%=rs.getString("title") %></h5>
                        <p class="mb-1 text-dark"><strong><i class="bi bi-geo-alt-fill text-danger"></i>&nbsp;Location:</strong> <%=rs.getString("location") %></p>
                        <p class="mb-1 text-dark"><strong><i class="bi bi-person-fill text-danger"></i>&nbsp;User ID:</strong> <%=rs.getString("userid") %></p>
                        <p class="mb-1 text-dark"><strong><i class="bi bi-calendar-event-fill text-danger"></i>&nbsp;Travel Date:</strong> <%=rs.getString("travel_date") %></p>
                    </div>

                    <!-- Blog Content -->
                    <div class="col-md-5 p-3">
                        <div style="height: 230px; overflow-y: auto; padding: 15px; background-color: #FFF; border: 2px dashed #FFA500; border-radius: 10px;">
                            <h6 class="text-center text-white bg-dark p-2 rounded">Blog Post</h6>
                            <p class="text-dark mb-0" style="font-size: 15px; line-height: 1.6;"><%=rs.getString("content") %></p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <%
                }
            } catch (Exception e) {
                out.print("<div class='text-danger text-center'>Sorry! Unable to process your request: " + e.getMessage() + "</div>");
            }
        } else {
            out.print("<h4 class='text-center text-warning bg-dark mt-4 p-2 rounded'>No records found in the Database.</h4>");
        }
        %>
    </div> <!-- container-fluid -->

    <jsp:include page="common/general_footer.jsp"></jsp:include>
</body>
</html>
