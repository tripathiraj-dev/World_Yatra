<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>World Yatra | Register</title>
    <jsp:include page="common/mylinks.jsp"></jsp:include>

    <script>
        $(document).ready(function () {
            $("#btnrefresh").click(function () {
                $.get("CaptchaGenerator", null, function (data) {
                    $("#ImgCaptcha").attr("src", "CaptchaGenerator");
                });
            });
        });
        
    </script>

    <style>
    
        .main-container {
            padding: 40px 15px;
          
        }

        .box {
            background: #ffffff;
            border-radius: 12px;
            box-shadow: 0px 4px 12px rgba(0, 0, 0, 0.1);
            padding: 30px;
            height: 100%;
        }

        .terms-box h4 {
            color: #0d6efd;
            font-weight: 600;
            margin-bottom: 20px;
        }

        .terms-box p {
            font-size: 15px;
            text-align: justify;
            margin-bottom: 10px;
        }

        .form-label {
            font-weight: 500;
        }

        .form-control, .form-select {
            border-radius: 8px;
        }

        .btn-custom {
            background: linear-gradient(135deg, #007bff, #00b4d8);
            color: white;
            padding: 10px 30px;
            font-size: 17px;
            border: none;
            border-radius: 30px;
            transition: 0.3s ease;
        }

        .btn-custom:hover {
            background: linear-gradient(135deg, #0056b3, #0096c7);
            transform: scale(1.05);
        }

        .btn-secondary-custom {
            background-color: #6c757d;
            border: none;
            padding: 10px 25px;
            border-radius: 30px;
            font-size: 16px;
            color: white;
            transition: 0.3s;
        }

        .btn-secondary-custom:hover {
            background-color: #5a6268;
            transform: scale(1.05);
        }

        .action-buttons {
            display: flex;
            justify-content: space-between;
            gap: 20px;
            margin-top: 30px;
        }

        .bi-arrow-clockwise {
            cursor: pointer;
        }
    </style>
</head>
<body>

<div class="container-fluid" style="  background-color:#FEF3C6;">
    <jsp:include page="common/general_header.jsp"></jsp:include>

    <div class="container main-container">
        <div class="row">
            <!-- Left: Terms and Conditions -->
          <div class="col-lg-6 col-md-12 mb-4">
    <div class="box terms-box">
        <h4>Terms and Conditions</h4>
        <p>1. By registering on World Yatra, you agree to provide accurate and up-to-date personal information.</p>
        <p>2. All tour bookings are subject to availability and confirmation by our team.</p>
        <p>3. Cancellation charges may apply according to our defined cancellation policy.</p>
        <p>4. You must carry valid travel documents such as ID proof, passport, and visa (if applicable).</p>
        <p>5. We are not liable for any loss or theft of personal belongings during your trip.</p>
        <p>6. Any form of misconduct may lead to booking cancellation without refund.</p>
        <p>7. Uploaded documents (such as ID proof) must be recent, valid, and authentic.</p>
        <p>8. Itineraries, travel dates, or pricing may change due to weather or government regulations.</p>
        <p>9. We ensure your personal data is stored securely and kept confidential.</p>
        <p>10. By using this website, you agree to follow these terms and conditions.</p>
        
        <p>11. Users are responsible for checking and understanding booking details before final confirmation.</p>
        <p>12. Any fraudulent activity or false documentation may result in legal action.</p>
        <p>13. Refunds, if any, will be processed as per the refund policy stated on our website.</p>
        <p>14. All disputes are subject to the jurisdiction of courts located in Uttar Pradesh, India.</p>
        <p>15. World Yatra reserves the right to refuse service to any individual without providing a reason.</p>
        <p>16. Users are advised to follow safety guidelines provided during tours.</p>
        <p>17. Force majeure events (like natural disasters or strikes) may affect services and bookings.</p>
        <p>18. The use of copyrighted content (logos, photos, text) without permission is strictly prohibited.</p>
        <p>19. The company may update these terms anytime without prior notice; check periodically for changes.</p>
        <p>20. Continued use of the platform implies full acceptance of the updated terms.</p>
    </div>
</div>
          

            <!-- Right: Registration Form -->
            <div class="col-lg-6 col-md-12">
                <div class="box">
                    <h3 class="text-center mb-4">Registration Form</h3>
                    <%
                      if(request.getAttribute("msg")!=null)
                      {
                    	  String result=request.getAttribute("msg").toString();
                    	  %>
                    	  <p class="text-center bg-info text-white h4"><%=result%></p>
                    	  <%
                    	  
                      }
                    %>
                    <form action="register" method="post" enctype="multipart/form-data">
                        <div class="mb-3">
                            <label class="form-label">Full Name</label>
                            <input type="text" class="form-control" name="name" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label d-block">Gender</label>
                            <div class="form-check form-check-inline"> 
                                <input class="form-check-input" type="radio" name="gender" value="male" required>
                                <label class="form-check-label">Male</label>
                            </div>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="gender" value="female">
                                <label class="form-check-label">Female</label>
                            </div>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="gender" value="other">
                                <label class="form-check-label">Other</label>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Email</label>
                            <input type="email" class="form-control" name="email" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Mobile Number</label>
                            <input type="tel" class="form-control" name="mobile" pattern="[0-9]{10}" required>
                        </div>
                        
       

                        <div class="mb-3">
                            <label class="form-label">State</label>
                            <select class="form-select" name="state" required>
                                <option value="">-- Select State --</option>
                                <option>Andhra Pradesh   </option>
                                <option>Arunachal Pradesh</option>
                                <option>Assam            </option>
                                <option>Bihar            </option>
                                <option>Chhattisgarh     </option>
                                <option>Goa              </option>
                                <option>Gujarat          </option>
                                <option>Haryana          </option>
                                <option>Himachal Pradesh </option>
                                <option>Jharkhand        </option>
                                <option>Karnataka        </option>
                                <option>Kerala           </option>
                                <option>Madhya Pradesh   </option>
                                <option>Maharashtra      </option>
                                <option>Manipur          </option>
                                <option>Meghalaya        </option>
                                <option>Mizoram          </option>
                                <option>Nagaland         </option>
                                <option>Odisha           </option>
                                <option>Punjab           </option>
                                <option>Rajasthan        </option>
                                <option>Sikkim           </option>
                                <option>Tamil Nadu       </option>
                                <option>Telangana        </option>
                                <option>Tripura          </option>
                                <option> Uttar Pradesh   </option>
                                <option>Uttarakhand      </option>
                                <option>West Bengal      </option>
                             
                            </select>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Address</label>
                            <textarea class="form-control" name="address" rows="3" required></textarea>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Pincode</label>
                            <input type="text" class="form-control" name="pincode" pattern="[0-9]{6}" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Trip Frequency (per year)</label>
                            <select class="form-select" name="frequency" required>
                                <option value="">-- Select --</option>
                                <option>1 tour</option>
                                <option>2 to 4 tours</option>
                                <option>5 to 8 tours</option>
                            </select>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Favorite Location</label>
                            <select class="form-select" name="favlocation" required>
                                <option value="">-- Select --</option>
                                <option>Valley</option>
                                <option>Cold Place</option>
                                <option>Historical Place</option>
                                <option>Holy Place</option>
                            </select>
                        </div>

                        <div class="mb-3">
                            <label class="form-label" >Upload Your Photo</label>
                            <input type="file" class="form-control" name="userphoto" accept="image/*">
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Captcha</label><br>
                            <img src="CaptchaGenerator" id="ImgCaptcha" width="140px" height="35px" />
                            <i class="bi bi-arrow-clockwise" id="btnrefresh" title="Refresh Captcha" style="color:navy; font-size:25px; margin-left:10px;"></i>
                            <input type="text" class="form-control mt-2" name="Captcha" placeholder="Enter captcha code" required>
                        </div>
                        
                                                
                        <div class="mb-3">
                            <label for="password">Password</label>
                            <input type="password" name="password" id="password"  autocompleate="new-password"  class="form-control" placeholder="Enter password"  required>
                        </div>

                        <div class="mb-3">
                             <label for="confirm">Confirm Password</label>
                             <input type="password" name="confirm" id="confirm"  autocompleate="new-password" class="form-control" placeholder="Confirm password"  required>
                         </div>
            

                        <div class="form-check mt-3 mb-4">
                            <input class="form-check-input" type="checkbox" id="acceptTerms" required>
                            <label class="form-check-label">
                                I accept the <a href="#top">terms & conditions</a>
                            </label>
                        </div>

                        <!-- Stylish Buttons -->
                        <div class="action-buttons">
                            <button type="submit"  class="btn-custom">Register</button>
                            <button type="button" onclick="location.href='login'" class="btn-secondary-custom">Login</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <jsp:include page="common/general_footer.jsp"></jsp:include>
</div>

</body>
</html>
