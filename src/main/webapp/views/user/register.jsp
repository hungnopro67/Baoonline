<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng ký tài khoản - Báo điện tử</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body class="bg-light d-flex align-items-center min-vh-100">
    <div class="container my-5">
        <div class="row justify-content-center">
            <div class="col-md-6 col-lg-5">
                <div class="card shadow-lg border-0 rounded-3">
                    <div class="card-body p-4 p-md-5">
                        <div class="text-center mb-4">
                            <h2 class="fw-bold text-primary text-uppercase">Báo điện tử</h2>
                            <p class="text-muted small">Tạo tài khoản mới</p>
                        </div>
                        
                        <form action="${pageContext.request.contextPath}/register" method="POST">
                            <div class="mb-3">
                                <label class="form-label fw-bold small">Tên đăng nhập & Mật khẩu</label>
                                <div class="input-group mb-2">
                                    <span class="input-group-text bg-white"><i class="fas fa-user text-primary"></i></span>
                                    <input type="text" name="username" class="form-control" placeholder="Tên đăng nhập" required>
                                </div>
                                <div class="input-group">
                                    <span class="input-group-text bg-white"><i class="fas fa-lock text-primary"></i></span>
                                    <input type="password" name="password" class="form-control" placeholder="Mật khẩu" required>
                                </div>
                            </div>

                            <div class="mb-3">
                                <label class="form-label fw-bold small">Thông tin cá nhân</label>
                                <div class="input-group mb-2">
                                    <span class="input-group-text bg-white"><i class="fas fa-id-card text-primary"></i></span>
                                    <input type="text" name="fullname" class="form-control" placeholder="Họ và tên" required>
                                </div>
                                
                                <%-- Hàng ngang cho Ngày sinh và Giới tính để nhìn cho "ĐỀU" --%>
                                <div class="row g-2">
                                    <div class="col-7">
                                        <div class="input-group">
                                            <span class="input-group-text bg-white"><i class="fas fa-calendar-alt text-primary"></i></span>
                                            <input type="date" name="birthday" class="form-control" required title="Ngày sinh">
                                        </div>
                                    </div>
                                    <div class="col-5">
                                        <div class="input-group">
                                            <span class="input-group-text bg-white"><i class="fas fa-venus-mars text-primary"></i></span>
                                            <select name="gender" class="form-select" required>
                                                <option value="Nam">Nam</option>
                                                <option value="Nữ">Nữ</option>
                                            </select>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="mb-4">
                                <label class="form-label fw-bold small">Email liên hệ</label>
                                <div class="input-group">
                                    <span class="input-group-text bg-white"><i class="fas fa-envelope text-primary"></i></span>
                                    <input type="email" name="email" class="form-control" placeholder="Email của bạn" required>
                                </div>
                            </div>

                            <c:if test="${not empty msg}">
                                <div class="alert alert-danger py-2 small text-center mb-3">
                                    <i class="fas fa-exclamation-triangle me-1"></i> ${msg}
                                </div>
                            </c:if>
                            
                            <button type="submit" class="btn btn-primary w-100 fw-bold py-2 shadow-sm">
                                <i class="fas fa-user-plus me-2"></i> HOÀN TẤT ĐĂNG KÝ
                            </button>
                            
                            <div class="text-center mt-4 border-top pt-3">
                                <a href="${pageContext.request.contextPath}/login" class="text-decoration-none text-primary fw-bold small">
                                    Quay lại Đăng nhập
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