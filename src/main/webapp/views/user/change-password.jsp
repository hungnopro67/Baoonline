<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đổi mật khẩu - Báo điện tử</title>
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
                            <h2 class="fw-bold text-warning text-uppercase"><i class="fas fa-user-shield me-2"></i>Bảo mật</h2>
                            <p class="text-muted small">Cập nhật mật khẩu mới</p>
                        </div>
                        
                        <form action="${pageContext.request.contextPath}/change-password" method="POST">
                            <div class="mb-3">
                                <label class="form-label fw-bold small text-muted">Mật khẩu cũ</label>
                                <div class="input-group">
                                    <span class="input-group-text bg-white"><i class="fas fa-unlock-alt text-warning"></i></span>
                                    <input type="password" name="oldPassword" class="form-control" placeholder="Nhập mật khẩu hiện tại" required>
                                </div>
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label fw-bold small text-muted">Mật khẩu mới</label>
                                <div class="input-group">
                                    <span class="input-group-text bg-white"><i class="fas fa-lock text-warning"></i></span>
                                    <input type="password" name="newPassword" class="form-control" placeholder="Nhập mật khẩu mới" required>
                                </div>
                            </div>

                            <div class="mb-4">
                                <label class="form-label fw-bold small text-muted">Xác nhận mật khẩu</label>
                                <div class="input-group">
                                    <span class="input-group-text bg-white"><i class="fas fa-check text-warning"></i></span>
                                    <input type="password" name="confirmPassword" class="form-control" placeholder="Nhập lại mật khẩu mới" required>
                                </div>
                            </div>

                            <c:if test="${not empty msg}">
                                <div class="alert alert-danger py-2 small text-center mb-3">
                                    <i class="fas fa-exclamation-triangle me-1"></i> ${msg}
                                </div>
                            </c:if>
                            <c:if test="${not empty success}">
                                <div class="alert alert-success py-2 small text-center fw-bold mb-3">
                                    <i class="fas fa-check-circle me-1"></i> ${success}
                                </div>
                            </c:if>
                            
                            <button type="submit" class="btn btn-warning w-100 fw-bold py-2 shadow-sm text-dark">
                                <i class="fas fa-save me-2"></i> CẬP NHẬT MẬT KHẨU
                            </button>
                            
                            <div class="text-center mt-4">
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