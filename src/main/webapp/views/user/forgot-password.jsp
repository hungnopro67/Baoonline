<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Khôi phục mật khẩu - Báo điện tử</title>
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
                            <h2 class="fw-bold text-danger text-uppercase"><i class="fas fa-key me-2"></i>Khôi phục</h2>
                            <p class="text-muted small">Vui lòng cung cấp thông tin tài khoản</p>
                        </div>
                        
                        <form action="${pageContext.request.contextPath}/forgot-password" method="POST">
                            <div class="mb-3">
                                <label class="form-label fw-bold small">Tên đăng nhập</label>
                                <div class="input-group">
                                    <span class="input-group-text bg-white"><i class="fas fa-user text-danger"></i></span>
                                    <input type="text" name="username" class="form-control" placeholder="Tên đăng nhập của bạn" required>
                                </div>
                            </div>
                            
                            <div class="mb-4">
                                <label class="form-label fw-bold small">Email đăng ký</label>
                                <div class="input-group">
                                    <span class="input-group-text bg-white"><i class="fas fa-envelope text-danger"></i></span>
                                    <input type="email" name="email" class="form-control" placeholder="name@example.com" required>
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
                            
                            <button type="submit" class="btn btn-danger w-100 fw-bold py-2 shadow-sm">
                                CẤP LẠI MẬT KHẨU
                            </button>
                            
                            <div class="text-center mt-4">
                                <a href="${pageContext.request.contextPath}/login" class="text-decoration-none text-secondary small">
                                    <i class="fas fa-arrow-left me-1"></i> Nhớ ra rồi? Quay lại đăng nhập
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