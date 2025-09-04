<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html>
<head>
  <meta charset="ISO-8859-1">
  <title>Admin Dashboard - Notification</title>

  <!-- Bootstrap + Icons -->
  <jsp:include page="../common/mylinks.jsp"></jsp:include>

  <!-- jQuery -->
  <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

  <style>
    .form-section {
      padding: 20px;
    }
    img {
      width: 100%;
      border-radius: 10px;
      box-shadow: 5px 5px 15px rgba(0,0,0,0.5);
    }
    .err {
      color: red;
    }
  </style>

  <!-- Optional jQuery Validation -->
  <script>
    $(document).ready(function() {
      $("#btnlog").click(function() {
        var status = true;
        var textarea = $("#txtarea").val().trim();
        $(".err").remove();

        if (textarea.length == 0) {
          $("#txtarea").after("<span class='err'><br><b><u>Please enter your text.</u></b><br></span>");
          status = false;
        } else if (textarea.length < 50) {
          $("#txtarea").after("<span class='err'><br><b><u>Please enter minimum 50 words.</u></b><br></span>");
          status = false;
        }

        return status;
      });
    });
  </script>

</head>
<body>

  <div class="container-fluid d-flex flex-column min-vh-100">

    <!-- Header Include -->
    <jsp:include page="../common/user_header.jsp"></jsp:include>

    <!-- Main Content -->
    <div class="row justify-content-center p-4 flex-grow-1">
      <!-- Image Section -->
      <div class="col-sm-6 mb-3">
        <img src="../resources/images/feedbackbgimg.jpg" alt="Feedback Image" />
      </div>

      <!-- Form Section -->
      <div class="col-sm-6 mb-3" style="border-radius:20px; background-color:orange; box-shadow:5px 5px 15px rgba(0,0,0,0.5);">
        <div class="form-section mt-4 mb-6">
          <h1 class="text-center text-light">Send Feedback...</h1>
          <form action="../user/savefeedback" method="post">
            <% if(request.getAttribute("msg") != null) { %>
              <p class="text-center text-danger h5"><%= request.getAttribute("msg") %></p>
            <% } %>

            <div class="mb-4">
              <label class="form-label"><b>Enter a feedback Subject/Title:-</b></label>
              <input type="text" name="Subject" placeholder="Enter Subject/Title" required class="form-control" />
            </div>

            <div class="mb-4">
              <label class="form-label"><b>Enter your valuable feedback:-</b></label>
              <textarea name="FeedMsg" rows="6" id="txtarea" placeholder="Type your feedback here..." required class="form-control"></textarea>
            </div>

            <div class="d-grid mt-4">
              <input type="submit" value="Save Feedback" id="btnlog" class="btn btn-success btn-lg" />
            </div>
          </form>
        </div>
      </div>
    </div>

    <!-- Footer Include -->
    <jsp:include page="../common/user_footer.jsp"></jsp:include>

  </div>

</body>
</html>
