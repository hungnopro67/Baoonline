<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="../common/header-admin.jsp"></jsp:include>

<div class="row mb-4">
    <div class="col-12">
        <h3 class="fw-bold text-uppercase border-bottom pb-2">
            <i class="fas fa-tachometer-alt text-primary me-2"></i> TỔNG QUAN HỆ THỐNG
        </h3>
        <p class="text-muted">Chào mừng <b>${sessionScope.USER_MODEL.fullname}</b> quay trở lại! Dưới đây là thống kê nhanh của Báo Online.</p>
    </div>
</div>

<div class="row">
    <div class="col-xl-3 col-md-6 mb-4">
        <div class="card bg-primary text-white shadow h-100 py-2 border-0 rounded-3">
            <div class="card-body">
                <div class="row no-gutters align-items-center">
                    <div class="col mr-2">
                        <div class="text-xs font-weight-bold text-uppercase mb-1">Tổng số Tin bài</div>
                        <div class="h2 mb-0 font-weight-bold">${totalNews}</div>
                    </div>
                    <div class="col-auto text-end">
                        <i class="fas fa-newspaper fa-3x text-white-50"></i>
                    </div>
                </div>
            </div>
            <div class="card-footer d-flex align-items-center justify-content-between bg-primary border-top-0">
                <a class="small text-white stretched-link text-decoration-none" href="${pageContext.request.contextPath}/admin/news">Xem chi tiết</a>
                <div class="small text-white"><i class="fas fa-angle-right"></i></div>
            </div>
        </div>
    </div>

    <div class="col-xl-3 col-md-6 mb-4">
        <div class="card bg-success text-white shadow h-100 py-2 border-0 rounded-3">
            <div class="card-body">
                <div class="row no-gutters align-items-center">
                    <div class="col mr-2">
                        <div class="text-xs font-weight-bold text-uppercase mb-1">Chuyên mục</div>
                        <div class="h2 mb-0 font-weight-bold">${totalCategories}</div>
                    </div>
                    <div class="col-auto text-end">
                        <i class="fas fa-list fa-3x text-white-50"></i>
                    </div>
                </div>
            </div>
            <div class="card-footer d-flex align-items-center justify-content-between bg-success border-top-0">
                <a class="small text-white stretched-link text-decoration-none" href="${pageContext.request.contextPath}/admin/categories">Xem chi tiết</a>
                <div class="small text-white"><i class="fas fa-angle-right"></i></div>
            </div>
        </div>
    </div>

    <div class="col-xl-3 col-md-6 mb-4">
        <div class="card bg-warning text-dark shadow h-100 py-2 border-0 rounded-3">
            <div class="card-body">
                <div class="row no-gutters align-items-center">
                    <div class="col mr-2">
                        <div class="text-xs font-weight-bold text-uppercase mb-1">Thành viên</div>
                        <div class="h2 mb-0 font-weight-bold">${totalUsers}</div>
                    </div>
                    <div class="col-auto text-end">
                        <i class="fas fa-users fa-3x text-dark" style="opacity: 0.5;"></i>
                    </div>
                </div>
            </div>
            <div class="card-footer d-flex align-items-center justify-content-between border-top-0" style="background-color: #e0a800;">
                <a class="small text-dark stretched-link text-decoration-none" href="${pageContext.request.contextPath}/admin/users">Xem chi tiết</a>
                <div class="small text-dark"><i class="fas fa-angle-right"></i></div>
            </div>
        </div>
    </div>

    <div class="col-xl-3 col-md-6 mb-4">
        <div class="card bg-danger text-white shadow h-100 py-2 border-0 rounded-3">
            <div class="card-body">
                <div class="row no-gutters align-items-center">
                    <div class="col mr-2">
                        <div class="text-xs font-weight-bold text-uppercase mb-1">Đăng ký bản tin</div>
                        <div class="h2 mb-0 font-weight-bold">${totalNewsletters}</div>
                    </div>
                    <div class="col-auto text-end">
                        <i class="fas fa-envelope-open-text fa-3x text-white-50"></i>
                    </div>
                </div>
            </div>
            <div class="card-footer d-flex align-items-center justify-content-between bg-danger border-top-0">
                <a class="small text-white stretched-link text-decoration-none" href="${pageContext.request.contextPath}/admin/newsletters">Xem chi tiết</a>
                <div class="small text-white"><i class="fas fa-angle-right"></i></div>
            </div>
        </div>
    </div>
</div>

<div class="row mt-4">
    <div class="col-12 text-center">
        <img src="https://cdni.iconscout.com/illustration/premium/thumb/web-development-3454628-2918517.png" alt="Admin Illustration" style="max-width: 300px; opacity: 0.8;">
        <h5 class="text-secondary mt-3">Hệ thống đang hoạt động ổn định!</h5>
    </div>
</div>

<jsp:include page="../common/footer-admin.jsp"></jsp:include>