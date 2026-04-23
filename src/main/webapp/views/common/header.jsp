<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Báo Online - Tin Tức 24h</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        .navbar-dark .navbar-nav .nav-link {
            color: white !important;
            opacity: 1 !important;
            font-weight: 500;
        }
        .navbar-dark .navbar-nav .nav-link:hover {
            color: #ffc107 !important; 
        }
        .text-truncate-3 {
            display: -webkit-box;
            -webkit-line-clamp: 3;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }
    </style>
</head>
<body>
    
    <%-- Thanh Navbar chính (Đã gộp tất cả) --%>
    <nav class="navbar navbar-expand-lg navbar-dark bg-danger shadow-sm sticky-top">
        <div class="container-fluid px-lg-5"> <%-- Dùng container-fluid để menu rộng ra, không bị chật --%>
            
            <%-- 1. Logo --%>
            <a class="navbar-brand fw-bold text-uppercase" href="${pageContext.request.contextPath}/home">
                <i class="fas fa-newspaper me-2"></i>BÁO ONLINE
            </a>
            
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            
            <div class="collapse navbar-collapse" id="navbarNav">
                
                <%-- 2. Menu Danh Mục --%>
                <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/home">Trang chủ</a>
                    </li>
                    <c:forEach var="cat" items="${categories}">
                        <li class="nav-item">
                            <a class="nav-link text-capitalize" 
                               href="${pageContext.request.contextPath}/news?category=${cat.id}">
                                ${cat.name}
                            </a>
                        </li>
                    </c:forEach>
                </ul>

                <%-- 3. Cụm bên phải: Đồng hồ + Tìm kiếm + User Profile --%>
                <div class="d-flex align-items-center">
                    
                    <%-- Đồng hồ realtime --%>
                    <span id="liveClock" class="text-white fw-bold me-4 d-none d-xl-block" style="font-size: 0.9rem;">
                        <i class="far fa-calendar-alt me-1"></i>Đang tải thời gian...
                    </span>

                    <%-- Ô tìm kiếm --%>
                    <form class="d-flex me-3" action="${pageContext.request.contextPath}/news" method="GET">
                        <div class="input-group">
                            <input class="form-control" type="search" name="keyword" 
                                   placeholder="Tìm kiếm tin tức..." required style="min-width: 200px;">
                            <button class="btn btn-warning" type="submit">
                                <i class="fas fa-search"></i>
                            </button>
                        </div>
                    </form>

                    <%-- User Profile --%>
                    <ul class="navbar-nav">
                        <c:choose>
                            <c:when test="${not empty sessionScope.USER_MODEL}">
                                <li class="nav-item dropdown">
                                    <a class="nav-link dropdown-toggle text-white fw-bold" href="#" data-bs-toggle="dropdown">
                                        <i class="fas fa-user-circle fs-5 me-1 align-middle"></i> 
                                        ${sessionScope.USER_MODEL.fullname}
                                    </a>
                                    <ul class="dropdown-menu dropdown-menu-end shadow">
                                        <c:if test="${sessionScope.USER_MODEL.role}">
                                            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/admin/dashboard"><i class="fas fa-cog me-2"></i>Quản trị</a></li>
                                            <li><hr class="dropdown-divider"></li>
                                        </c:if>
                                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/change-password"><i class="fas fa-key me-2"></i>Đổi mật khẩu</a></li>
                                        <li><a class="dropdown-item text-danger fw-bold" href="${pageContext.request.contextPath}/logout"><i class="fas fa-sign-out-alt me-2"></i>Đăng xuất</a></li>
                                    </ul>
                                </li>
                            </c:when>
                            <c:otherwise>
                                <li class="nav-item">
                                    <a class="nav-link text-white fw-bold" href="${pageContext.request.contextPath}/login">
                                        <i class="fas fa-sign-in-alt me-1"></i> Đăng nhập
                                    </a>
                                </li>
                            </c:otherwise>
                        </c:choose>
                    </ul>
                </div>
                
            </div>
        </div>
    </nav>
    
    <div class="container mt-4 min-vh-100">

    <%-- Script xử lý đồng hồ chạy tự động --%>
    <script>
        function updateClock() {
            const now = new Date();
            const days = ["Chủ nhật", "Thứ hai", "Thứ ba", "Thứ tư", "Thứ năm", "Thứ sáu", "Thứ bảy"];
            
            const dayName = days[now.getDay()];
            const date = now.getDate().toString().padStart(2, '0');
            const month = (now.getMonth() + 1).toString().padStart(2, '0');
            const year = now.getFullYear();
            
            const hours = now.getHours().toString().padStart(2, '0');
            const minutes = now.getMinutes().toString().padStart(2, '0');
            const seconds = now.getSeconds().toString().padStart(2, '0');

            const timeString = dayName + ', ' + date + '/' + month + '/' + year + ' - ' + hours + ':' + minutes + ':' + seconds;
            
            const clockElement = document.getElementById('liveClock');
            if (clockElement) {
                clockElement.innerHTML = '<i class="far fa-calendar-alt me-1"></i>' + timeString;
            }
            
            setTimeout(updateClock, 1000);
        }
        
        document.addEventListener('DOMContentLoaded', updateClock);
    </script>