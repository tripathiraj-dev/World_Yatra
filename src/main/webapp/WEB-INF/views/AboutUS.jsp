<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>About Us | World Yatra</title>
    <jsp:include page="common/mylinks.jsp" />
</head>
<body style="background-color: white; margin: 0; padding: 0;">
<div class="container-fluid" style="padding: 0; margin: 0;">
    <jsp:include page="common/general_header.jsp" />

    <!-- Banner Section -->
    <div style="background: url('${pageContext.request.contextPath}/resources/images/aboutbanner.png') no-repeat center center; background-size: cover; height: 300px; display: flex; align-items: center; justify-content: center; font-size: 2.5rem; font-weight: bold; text-shadow: 2px 2px 5px #000; color: orange;">
        About World Yatra
    </div>

    <!-- About Content -->
    <div style="padding: 60px 30px; max-width: 1100px; margin: auto;">
        <!-- Raj Section -->
        <div style="background: #fff; border-radius: 12px; box-shadow: 0 8px 20px rgba(0,0,0,0.1); padding: 30px; margin-bottom: 40px; transition: 0.3s ease; display: flex; flex-wrap: wrap; gap: 30px; align-items: center;">
            <div style="flex: 1 1 35%;">
                <img src="${pageContext.request.contextPath}/resources/images/raj.jpeg" alt="Raj Kumar Tripathi" style="width: 100%; border-radius: 12px; box-shadow: 0 8px 20px rgba(0,0,0,0.15);">
            </div>
            <div style="flex: 1 1 60%;">
                <h2 style="font-size: 2rem; font-weight: bold; margin-bottom: 20px;">About Raj Kumar Tripathi</h2>
                <p style="font-size: 1.1rem; line-height: 1.8; color: #333; margin-bottom: 20px;">Hello! I'm <strong>Raj Kumar Tripathi</strong>, the founder, designer, and developer behind <strong>WorldYatra</strong>. This project is a true solo journey—from front-end design to backend functionality and database integration, I’ve personally built everything from scratch with love, discipline, and dedication.</p>
                <p style="font-size: 1.1rem; line-height: 1.8; color: #333; margin-bottom: 20px;">I’m currently pursuing BCA and deeply passionate about web development, creative digital experiences, and turning ideas into real, working products. My goal with WorldYatra was to create something unique, functional, and emotional for travelers across India and beyond.</p>
                <p style="font-size: 1.1rem; line-height: 1.8; color: #333; margin-bottom: 20px;">Every journey starts with a step—and this website is my step towards a dream where technology meets the soul of travel.</p>
            </div>
        </div>

        <!-- Who We Are -->
        <div style="background: #fff; border-radius: 12px; box-shadow: 0 8px 20px rgba(0,0,0,0.1); padding: 30px; margin-bottom: 40px;">
            <h2 style="font-size: 2rem; font-weight: bold; margin-bottom: 20px;">Who We Are</h2>
            <p style="font-size: 1.1rem; line-height: 1.8; color: #333; margin-bottom: 20px;">WorldYatra is not a company—it's a personal vision shaped with passion. Whether you're planning a peaceful solo trip, a family tour, or an adventurous escape, WorldYatra offers a clean and modern platform to guide your travel choices.</p>
            <p style="font-size: 1.1rem; line-height: 1.8; color: #333; margin-bottom: 20px;">As a one-man creation, the site reflects my values: simplicity, trust, and beauty. I hope WorldYatra becomes a small but meaningful part of your travel story.</p>
        </div>
    </div>

    <!-- Mission Section -->
    <div style="padding: 50px 30px;">
        <div style="max-width: 1100px; margin: auto;">
            <div style="background: #fff; border-radius: 12px; box-shadow: 0 8px 20px rgba(0,0,0,0.1); padding: 30px;">
                <h2 style="font-size: 2rem; font-weight: bold; margin-bottom: 20px;">Our Mission</h2>
                <p style="font-size: 1.1rem; line-height: 1.8; color: #333; margin-bottom: 20px;">To provide a smooth, beautiful, and reliable travel experience through a digital platform built with passion and purpose. I believe travel is not just about places, but also about people, growth, and stories. WorldYatra aims to be a companion on your way to discover the world and yourself.</p>
            </div>
        </div>
    </div>

    <!-- Gallery Section -->
    <div style="padding: 40px 30px; display: flex; flex-wrap: wrap; gap: 20px; justify-content: center;">
        <div style="flex: 0 1 calc(45% - 20px); border-radius: 12px; overflow: hidden; box-shadow: 0 4px 15px rgba(0,0,0,0.1); transition: 0.3s ease-in-out;">
            <img src="${pageContext.request.contextPath}/resources/images/travel1.jpg" style="width: 100%; height: 250px; object-fit: cover;">
        </div>
        <div style="flex: 0 1 calc(45% - 20px); border-radius: 12px; overflow: hidden; box-shadow: 0 4px 15px rgba(0,0,0,0.1); transition: 0.3s ease-in-out;">
            <img src="${pageContext.request.contextPath}/resources/images/travel5.jpg" style="width: 100%; height: 250px; object-fit: cover;">
        </div>
        <div style="flex: 0 1 calc(45% - 20px); border-radius: 12px; overflow: hidden; box-shadow: 0 4px 15px rgba(0,0,0,0.1); transition: 0.3s ease-in-out;">
            <img src="${pageContext.request.contextPath}/resources/images/travel2.jpg" style="width: 100%; height: 250px; object-fit: cover;">
        </div>
        <div style="flex: 0 1 calc(45% - 20px); border-radius: 12px; overflow: hidden; box-shadow: 0 4px 15px rgba(0,0,0,0.1); transition: 0.3s ease-in-out;">
            <img src="${pageContext.request.contextPath}/resources/images/travel4.jpg" style="width: 100%; height: 250px; object-fit: cover;">
        </div>
    </div>

    <!-- Footer -->
    <jsp:include page="common/general_footer.jsp" />
</div>
</body>
</html>
