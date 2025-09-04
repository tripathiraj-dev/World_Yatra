<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Contact Us | World Yatra</title>
    <jsp:include page="common/mylinks.jsp"></jsp:include>

    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            background-color: white;
            font-family: Arial, sans-serif;
            overflow-x: hidden;
        }

        .contact-container {
            padding: 60px 20px;
        }

        .contact-box {
            max-width: 1100px;
            margin: auto;
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.12);
            overflow: hidden;
            display: flex;
            flex-wrap: wrap;
        }

        .contact-info {
            flex: 1 1 500px;
            padding: 40px;
            background-color: #f8f9fa;
        }

        .contact-info h3 {
            font-weight: 700;
            color: #007bff;
            margin-bottom: 15px;
        }

        .contact-info p {
            font-size: 16px;
            margin: 10px 0;
        }

        .contact-info a {
            color: #007bff;
            text-decoration: underline;
        }

        .social-icons {
            margin-top: 20px;
        }

        .social-icons a {
            text-decoration: none;
            color: white;
            margin-right: 15px;
            font-size: 18px;
            width: 40px;
            height: 40px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
            transition: 0.3s ease;
        }

        .social-icons a.whatsapp { background-color: #25D366; }
        .social-icons a.facebook { background-color: #3b5998; }
        .social-icons a.instagram { background-color: #E1306C; }

        .social-icons a:hover {
            transform: scale(1.1);
            opacity: 0.9;
        }

        .contact-map {
            flex: 1 1 500px;
            min-height: 400px;
        }

        .contact-map iframe {
            width: 100%;
            height: 100%;
            border: 0;
            display: block;
        }

        footer {
            width: 100%;
            background-color: #343a40;
            color: white;
            padding: 20px 0;
            text-align: center;
            margin-top: 30px;
        }

        @media screen and (max-width: 768px) {
            .contact-box {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>
    <div class="container-fluid p-0 m-0">
        <jsp:include page="common/general_header.jsp"></jsp:include>

        <div class="contact-container">
            <div class="contact-box">

                <!-- Left: Contact Info -->
                <div class="contact-info">
                    <h3>Contact Information</h3>
                    <p><strong>Address:</strong> Jhalwa, Prayagraj (UP) 211012, India</p>
                    <p><strong>Email:</strong> 
                        <a href="mailto:rt13115@gmail.com">rt13115@gmail.com</a>
                    </p>
                    <p><strong>Phone/WhatsApp:</strong> +91-8542093304</p>

                    <div class="social-icons">
                        <a href="https://wa.me/918542093304" class="whatsapp" target="_blank"><i class="fab fa-whatsapp"></i></a>
                        <a href="https://www.facebook.com/rajkumar.tripathi.509994" class="facebook" target="_blank"><i class="fab fa-facebook-f"></i></a>
                        <a href="https://www.instagram.com/rr_rajktripathi/" class="instagram" target="_blank"><i class="fab fa-instagram"></i></a>
                    </div>
                </div>

                <!-- Right: Google Map -->
                <div class="contact-map">
                    <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d115330.43462063557!2d81.80158454999999!3d25.40226375!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x398534c9b20bd49f%3A0xa2237856ad4041a!2sPrayagraj%2C%20Uttar%20Pradesh!5e0!3m2!1sen!2sin!4v1753965981831!5m2!1sen!2sin" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
                </div>
            </div>
        </div>

        <jsp:include page="common/general_footer.jsp"></jsp:include>
    </div>
</body>
</html>
