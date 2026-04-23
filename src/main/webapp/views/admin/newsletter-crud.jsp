<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<jsp:include page="../common/header-admin.jsp"></jsp:include>>

<div class="container mt-4">
    <div class="row">
        <div class="col-md-5">
            <div class="card shadow-sm border-0">
                <div class="card-header bg-info text-white fw-bold">QUẢN LÝ EMAIL NHẬN TIN</div>
                <div class="card-body bg-light">
                    <form action="${pageContext.request.contextPath}/admin/newsletters" method="post">
                        <div class="mb-3">
                            <label class="fw-bold small">Địa chỉ Email</label>
                            <input type="email" name="email" value="${form.email}" class="form-control" ${not empty form.email ? 'readonly' : ''} required>
                        </div>
                        <div class="mb-3 form-check">
                            <input type="checkbox" name="enabled" class="form-check-input" value="true" ${form.enabled ? 'checked' : ''}>
                            <label class="form-check-label fw-bold small">Trạng thái Kích hoạt</label>
                        </div>
                        <div class="border-top pt-3 d-grid gap-2">
                            <button name="btnAction" value="create" class="btn btn-primary">Thêm</button>
                            <button name="btnAction" value="update" class="btn btn-success">Cập nhật</button>
                            <a href="${pageContext.request.contextPath}/admin/newsletters" class="btn btn-secondary">Mới</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
        <div class="col-md-7">
            <div class="card shadow-sm border-0">
                <table class="table table-hover align-middle mb-0">
                    <thead class="table-dark">
                        <tr><th>Email Đăng ký</th><th>Trạng thái</th><th class="text-center">Thao tác</th></tr>
                    </thead>
                    <tbody>
                        <c:forEach var="item" items="${list}">
                            <tr>
                                <td class="fw-bold">${item.email}</td>
                                <td><span class="badge ${item.enabled ? 'bg-success' : 'bg-secondary'}">${item.enabled ? 'Đang kích hoạt' : 'Đã hủy'}</span></td>
                                <td class="text-center">
                                    <a href="?btnAction=edit&email=${item.email}" class="btn btn-sm btn-outline-warning border-0"><i class="fas fa-edit"></i></a>
                                    <a href="?btnAction=delete&email=${item.email}" onclick="return confirm('Xóa email này?')" class="btn btn-sm btn-outline-danger border-0"><i class="fas fa-trash"></i></a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
<jsp:include page="../common/footer-admin.jsp"></jsp:include>