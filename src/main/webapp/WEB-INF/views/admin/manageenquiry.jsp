<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page import="java.sql.ResultSet" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>



<html>
<head>
  <meta charset="ISO-8859-1">
  <title>Admin Dashboard - Notification</title>

  <!-- Bootstrap + Icons -->
  <jsp:include page="../common/mylinks.jsp"></jsp:include>


</head>
<body>

  <div class="container-fluid">
    
    <!-- Header Include -->
    <jsp:include page="../common/admin_header.jsp"></jsp:include>
    <div class="row main p-2" style="background-color:Lightgray;
    min-height:550px;">
    
    <!-- Start Enquiry -->
    <div class="col-sm-1"></div>
    <div class="col-sm-10">
    <h2 class="mt-2 text-center">Manage Enquiry </h2>
    <%
    if(request.getAttribute("result")!=null)
    {
    	ResultSet rs=(ResultSet)request.getAttribute("result");
    	try
    	{
    		%>
    		<table class="tbl table table-stripped">
    		 <tr>
    		   <th >Enquiry Id</th><th>Name</th><th>Mobile No.</th><th>Email Id</th><th>Query Mesaage</th><th>Asked On</th><th>Reply</th>
    		 </tr>
    		 <%
    		 while(rs.next())
    		 {
    			 int eid;
    			 String name,mobno,emailid,message,dt;
    			 eid=rs.getInt("enquiry_id");
    			 name=rs.getString("name");
    			 mobno=rs.getString("mobno");
    			 emailid=rs.getString("email");
    			 message=rs.getString("query");
    			 dt=rs.getString("enquiry_dt");
    			 out.print("<tr><td>"+eid+"</td><td>"+name+"</td><td>"+mobno+"</td><td>"+emailid+"</td><td>"+message+"</td><td>"+dt+
    					 "</td><td><a href='../admin/send?em="+emailid+"'>Send Email</a></td></tr>");
    		 }
    		 %>
    		</table>
    		<%
    	}
    	catch(Exception e)
    	{
    		out.print("Sorry! dua to some technical errors, we are unable to process" +
    	"your request.Errors:"+e.getMessage());
    	}
    }
    else
    {
    	out.print("<h2 class='mt-2 text-center bg-danger text-white'>"+
    			"No recors are available in database.</h2>");
    }
    %>
    </div>
<!-- end enquiry -->
 
  </div>
  </div>
 
    <!-- Footer Include -->
    <jsp:include page="../common/admin_footer.jsp"></jsp:include>

</body>
</html>
