<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hệ thống Quản trị - Báo Online</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        body { background-color: #f8f9fa; }
        .navbar-dark .navbar-nav .nav-link { font-weight: 500; }
        .navbar-dark .navbar-nav .nav-link:hover { color: #17a2b8 !important; }
        .admin-brand { letter-spacing: 1px; }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm sticky-top">
        <div class="container-fluid px-4">
            <a class="navbar-brand fw-bold text-uppercase admin-brand text-info" href="${pageContext.request.contextPath}/admin/news">
                <i class="fas fa-user-shield me-2"></i>TRANG QUẢN TRỊ
            </a>
            
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#adminNavbar">
                <span class="navbar-toggler-icon"></span>
            </button>
            
            <div class="collapse navbar-collapse" id="adminNavbar">
                <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/admin/news">
                            <i class="fas fa-newspaper me-1"></i> Quản lý Tin bài
                        </a>
                    </li>
                    
                    <c:if test="${sessionScope.USER_MODEL.role}">
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/admin/categories">
                                <i class="fas fa-list me-1"></i> Danh mục
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/admin/users">
                                <i class="fas fa-users me-1"></i> Người dùng
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/admin/newsletters">
                                <i class="fas fa-envelope-open-text me-1"></i> Đăng ký tin
                            </a>
                        </li>
                    </c:if>
                </ul>

                <ul class="navbar-nav">
                    <li class="nav-item me-3 d-flex align-items-center">
                        <a href="${pageContext.request.contextPath}/home" class="btn btn-sm btn-outline-light rounded-pill px-3">
                            <i class="fas fa-globe me-1"></i> Xem Website
                        </a>
                    </li>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle text-white" href="#" data-bs-toggle="dropdown">
                            <i class="fas fa-user-circle fa-lg text-info me-1"></i> 
                            <strong>${sessionScope.USER_MODEL.fullname}</strong>
                            <span class="badge ${sessionScope.USER_MODEL.role ? 'bg-danger' : 'bg-primary'} ms-1">
                                ${sessionScope.USER_MODEL.role ? 'Admin' : 'Phóng viên'}
                            </span>
                        </a>
                        <ul class="dropdown-menu dropdown-menu-end shadow border-0 mt-2">
                            <li>
                                <a class="dropdown-item text-danger fw-bold" href="${pageContext.request.contextPath}/logout">
                                    <i class="fas fa-power-off me-2"></i>Đăng xuất
                                </a>
                            </li>
                        </ul>
                    </li>
                </ul>
            </div>
        </div>
    </nav>
    
    <div class="container-fluid px-4 py-4 min-vh-100">