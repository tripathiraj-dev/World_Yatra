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
        <!-- Start: feedback -->
         <%@page import="java.sql.ResultSet"%>
<div class="col-sm-1"></div>
         <div class="col-sm-10">
           <h2 class="mt-2 text-center">Manage User</h2>
           <%
             if(request.getAttribute("result")!=null)
             {
            	 ResultSet rs=(ResultSet)request.getAttribute("result");
            	 try
            	 {
            		 %>
            		 <table class="tbl table table-stripped">
            		   <tr>
            		   <th>Sno</th><th>Name</th><th>Photo</th><th>Gender</th><th>Email</th><th>Mobile No.</th>
            		   <th>State</th><th>Address</th><th>Pin code</th><th>Frequancy</th><th>Fav Location</th>
            		   <th>Date & Time of Reg.</th>
            		   </tr>
            		   <%
            		     int x=1;
            		   while(rs.next())
            		   {
            			  %>
            			  <tr>
            			    <td><%=x %></td><td><%=rs.getString("name") %></td>
            			    <td>
            			    <img src="../resources/User_Pics/<%=rs.getString("pic_file_name") %>"
            			    style="width:150px;height:200px; border-radius:20%"/></td>
            			    <td><%=rs.getString("gender") %></td> 
            			    <td><%=rs.getString("email") %></td> 
            			    <td><%=rs.getString("mob_no") %></td> 
            			    <td><%=rs.getString("state") %></td> 
            			    <td><%=rs.getString("address") %></td> 
            			    <td><%=rs.getString("pincode") %></td> 
            			    <td><%=rs.getString("frequancy") %></td> 
            			    <td><%=rs.getString("f_location") %></td> 
            			    <td><%=rs.getString("registration_dt") %></td>    
            			    </tr>
            			    <%
            			    x++;
            			    
            		   }
            		   %>
            		   
            		 </table>
            		 <%
            	 }
            	 catch(Exception e)
            	 {
            		 out.print("Sorry! due to some technical errors, we are unable to process"+
            	        " your request.Erroe: "+e.getMessage());
            	 }
             }
             else 
             {
            	 out.print("<h2 class='mt-2 text-center bg-danger text-white'>"+
                          "No records are available in database.</h2>");
             }
           %>
         </div>
         <div class="col-sm-1"></div>
       <!-- End: feedback -->
        </div>
        <jsp:include page="../common/admin_footer.jsp"></jsp:include>
    </div>
</body>
</html>
