<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng nhập hệ thống - Báo điện tử</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body class="bg-light d-flex align-items-center min-vh-100">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-5 col-lg-4">
                <div class="card shadow-lg border-0 rounded-3">
                    <div class="card-body p-4 p-md-5">
                        <div class="text-center mb-4">
                            <h2 class="fw-bold text-primary text-uppercase">Báo điện tử</h2>
                            <p class="text-muted small">Đăng nhập hệ thống</p>
                        </div>
                        
                        <form action="${pageContext.request.contextPath}/login" method="POST">
                            <div class="mb-3">
                                <label class="form-label fw-bold small">Tên đăng nhập</label>
                                <div class="input-group">
                                    <span class="input-group-text bg-white"><i class="fas fa-user text-primary"></i></span>
                                    <input type="text" name="username" class="form-control" placeholder="VD: admin hoặc pv01" required>
                                </div>
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label fw-bold small">Mật khẩu</label>
                                <div class="input-group">
                                    <span class="input-group-text bg-white"><i class="fas fa-lock text-primary"></i></span>
                                    <input type="password" name="password" class="form-control" placeholder="Nhập mật khẩu" required>
                                </div>
                            </div>

                            <%-- Dòng cân bằng: Ghi nhớ đăng nhập (Trái) & Quên mật khẩu (Phải) --%>
                            <div class="d-flex justify-content-between align-items-center mb-4">
                                <div class="form-check mb-0">
                                    <input class="form-check-input" type="checkbox" value="true" id="rememberMe" name="remember">
                                    <label class="form-check-label small text-muted" for="rememberMe" style="cursor: pointer;">
                                        Ghi nhớ đăng nhập
                                    </label>
                                </div>
                                <a href="${pageContext.request.contextPath}/forgot-password" class="text-decoration-none small text-danger fw-bold">
                                    Quên mật khẩu?
                                </a>
                            </div>

                            <c:if test="${not empty message}">
                                <div class="alert alert-danger py-2 small text-center mb-3">
                                    <i class="fas fa-exclamation-triangle me-1"></i> ${message}
                                </div>
                            </c:if>

                            <c:if test="${not empty msg}">
                                <div class="alert alert-success py-2 small text-center mb-3">
                                    <i class="fas fa-check-circle me-1"></i> ${msg}
                                </div>
                            </c:if>
                            
                            <button type="submit" class="btn btn-primary w-100 fw-bold py-2 shadow-sm">
                                <i class="fas fa-sign-in-alt me-2"></i> ĐĂNG NHẬP
                            </button>
                            
                            <div class="text-center mt-4 border-top pt-3">
                                <span class="text-muted small">Chưa có tài khoản?</span>
                                <a href="${pageContext.request.contextPath}/register" class="text-decoration-none text-primary fw-bold small ms-1">
                                    Đăng ký ngay
                                </a>
                            </div>

                            <div class="text-center mt-3">
                                <a href="${pageContext.request.contextPath}/home" class="text-decoration-none text-secondary small">
                                    <i class="fas fa-arrow-left me-1"></i> Quay lại trang chủ
                                </a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>