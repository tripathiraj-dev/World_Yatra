<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<html>
<head>
<meta charset="ISO-8859-1">
<title>Welcome Admin Zone| Dashboard</title>
<jsp:include page="../common/mylinks.jsp"></jsp:include>
</head>
<body>
   <div class="container-fluid">
      <jsp:include page="../common/admin_header.jsp"></jsp:include>
      <div class="row main " style=" min-height:600px;background-color:#FFEDD4;">
      <!-- Start: feedback -->
         <%@page import="java.sql.ResultSet"%>
<div class="col-sm-1"></div>
         <div class="col-sm-10">
           <h2 class="mt-2 text-center">Manage Feedback</h2>
           <%
    if (request.getAttribute("result") != null) {
        ResultSet rs = (ResultSet) request.getAttribute("result");
        try {
%>
        <table class="table table-bordered table-striped mt-3">
            <thead class="table-primary text-center">
                <tr>
                    <th>Feedback ID</th>
                    <th>User ID</th>
                    <th>User Name</th>
                    <th>Photo</th>
                    <th>Feedback Topic</th>
                </tr>
            </thead>
            <tbody>
            <%
                while (rs.next()) {
                    int Fid = rs.getInt("fid");
                    String User_Id = rs.getString("userid");
                    String Title = rs.getString("title");
                    String Fmsg = rs.getString("feed_msg");
                    String Fdt = rs.getString("fdt");
                    String Name = rs.getString("name");
                    String pic_file = rs.getString("pic_file_name");
            %>
                <tr>
                    <td><%= Fid %></td>
                    <td><%= User_Id %></td>
                    <td><%= Name %></td>
                    <td>
                       <img src="../resources/User_Pics/<%=rs.getString("pic_file_name") %>"
            			    style="width:80px;height:100px; border-radius:20%"/></td>
                    </td>
                    <td><%= Title %></td>
                </tr>
                <tr>
                    <td colspan="5">
                        <b>Feedback Message:</b> <%= Fmsg %> <br>
                        <b>Date & Time of Feedback:</b> <%= Fdt %>
                    </td>
                </tr>
            <%
                } // end while
            %>
            </tbody>
        </table>
<%
        } catch (Exception e) {
            out.print("<div class='alert alert-danger'>Sorry! due to some technical errors, we are unable to process your request.<br>Error: " + e.getMessage() + "</div>");
        }
    } else {
        out.print("<h4 class='text-center bg-danger text-white p-3 mt-3'>No records are available in database.</h4>");
    }
%>
           
      </div>
      <jsp:include page="../common/admin_footer.jsp"></jsp:include>
   </div>
</body>
</html>
