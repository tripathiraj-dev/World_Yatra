<%@page import="com.mysql.cj.xdevapi.Result"%>
<%@page import="java.sql.ResultSet"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="javax.servlet.http.HttpSession" %>


<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
     <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

</head>	
<body>
<div class="container-fluid">
<jsp:include page="../common/admin_header.jsp"></jsp:include>


<center><h2>Manage Bookings </h2></center>

<%
if (request.getAttribute("result")!= null) {
    ResultSet rs=(ResultSet)request.getAttribute("result");

    try {
%>
    <table class="tbl table table-striped">
        <thead class="table-dark text-center">
            <tr>
                <th>S no.</th>
                <th>Package Id</th>
                <th>User Id</th>
                
                <th>Travel Date</th>
                <th>Adults</th>
                <th>Remark</th>
                <th>Book on</th>
                
                           </tr>
        </thead>
        <tbody>
        <%
            int x = 1;
            while (rs.next()) {
        %>
            <tr>
                <td class="text-center"><%= x++ %></td>
                
                
                <td><%= rs.getString("pkg_id") %></td>
                <td><%= rs.getString("userid") %></td>
                <td><%= rs.getString("start_date") %></td>
                <td><%= rs.getString("adults") %></td>
                <td><%= rs.getString("remark") %></td>
                <td><%= rs.getString("book_on") %></td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>
<%
    } catch (Exception e) {
        out.print("<div class='text-danger text-center'>Sorry! Due to a technical error, we are unable to process your request: " + e.getMessage() + "</div>");
    }
} else {
    out.print("<h2 class='text-center text-warning bg-dark mt-2'>No records in Database</h2>");
}
%>

</div>
<jsp:include page="../common/admin_footer.jsp"></jsp:include>
</body>

</html>