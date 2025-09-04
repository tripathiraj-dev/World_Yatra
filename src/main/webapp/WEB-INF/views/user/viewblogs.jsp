<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>User Welcome</title>
<jsp:include page="../common/mylinks.jsp"></jsp:include>

<style>
    body {
        background-image: url('../resources/images/blogback.jpeg');
        background-size: cover;
        background-repeat: no-repeat;
        background-attachment: fixed;
        background-position: center;
    }

    .card {
        background-color: rgba(255, 255, 255, 0.7); 
        border-radius: 12px;
    }
</style>
</head>
<body>
   <div class="container-fluid">
      <jsp:include page="../common/user_header.jsp"></jsp:include>

      <h2 class="text-center mt-4 mb-3 text-white"> Welcome to WRITE BLOGS</h2>

      <div class="row justify-content-center">
         <div class="col-md-8">
            <div class="card shadow p-4 mb-4">
               <form action="saveblog" method="post" enctype="multipart/form-data">
                  
                  <div class="mb-3">
                     <label for="location" class="form-label"> Location / City</label>
                     <input type="text" class="form-control" id="location" name="location" placeholder="Enter city name" required>
                  </div>

                  <div class="mb-3">
                     <label for="travelDate" class="form-label">Date of Travel</label>
                     <input type="date" class="form-control" id="travelDate" name="travelDate" required>
                  </div>

                  <div class="mb-3">
                     <label for="title" class="form-label"> Blog Title</label>
                     <input type="text" class="form-control" id="title" name="title" placeholder="Enter blog title" required>
                  </div>

                  <div class="mb-3">
                     <label for="content" class="form-label">Write Blog</label>
                     <textarea class="form-control" id="content" name="content" rows="7" placeholder="Write your travel experience here..." required></textarea>
                  </div>

                  <div class="mb-3">
                     <label for="photo" class="form-label"> Blog Photo</label>
                     <input class="form-control" type="file" id="photo" name="photo" accept="image/*" required>
                  </div>

                  <div class="d-grid">
                     <button type="submit" class="btn btn-success btn-lg">Save Blog</button>
                  </div>
               </form>
            </div>
         </div>
      </div>

      <jsp:include page="../common/user_footer.jsp"></jsp:include>
   </div>
</body>
</html>
