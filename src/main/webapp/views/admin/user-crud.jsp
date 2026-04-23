<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<jsp:include page="../common/header-admin.jsp"></jsp:include>>

<div class="container mt-4">
    <div class="card shadow-sm border-0 mb-4">
        <div class="card-header bg-dark text-white fw-bold">QUẢN LÝ TÀI KHOẢN</div>
        <div class="card-body bg-light">
            <form action="${pageContext.request.contextPath}/admin/users" method="post">
                <input type="hidden" name="id" value="${form.id}">
                <div class="row">
                    <div class="col-md-3 mb-3">
                        <label class="fw-bold small">Username</label>
                        <input type="text" name="username" value="${form.username}" class="form-control" required>
                    </div>
                    <div class="col-md-3 mb-3">
                        <label class="fw-bold small">Mật khẩu</label>
                        <input type="password" name="password" value="${form.password}" class="form-control" required>
                    </div>
                    <div class="col-md-3 mb-3">
                        <label class="fw-bold small">Họ và tên</label>
                        <input type="text" name="fullname" value="${form.fullname}" class="form-control" required>
                    </div>
                    <div class="col-md-3 mb-3">
                        <label class="fw-bold small d-block">Vai trò</label>
                        <div class="form-check form-check-inline mt-2">
                            <input class="form-check-input" type="radio" name="role" value="true" ${form.role ? 'checked' : ''}>
                            <label class="form-check-label">Admin</label>
                        </div>
                        <div class="form-check form-check-inline">
                            <input class="form-check-input" type="radio" name="role" value="false" ${!form.role ? 'checked' : ''}>
                            <label class="form-check-label">Phóng viên</label>
                        </div>
                    </div>
                </div>
                <div class="text-end border-top pt-2">
                    <button name="btnAction" value="create" class="btn btn-primary">Thêm</button>
                    <button name="btnAction" value="update" class="btn btn-success">Cập nhật</button>
                    <a href="${pageContext.request.contextPath}/admin/users" class="btn btn-secondary">Mới</a>
                </div>
            </form>
        </div>
    </div>

    <div class="card shadow-sm border-0">
        <table class="table table-hover align-middle mb-0">
            <thead class="table-light">
                <tr><th>Username</th><th>Họ tên</th><th>Vai trò</th><th class="text-center">Thao tác</th></tr>
            </thead>
            <tbody>
                <c:forEach var="item" items="${list}">
                    <tr>
                        <td class="fw-bold text-primary">${item.username}</td>
                        <td>${item.fullname}</td>
                        <td><span class="badge ${item.role ? 'bg-danger' : 'bg-info text-dark'}">${item.role ? 'Admin' : 'Phóng viên'}</span></td>
                        <td class="text-center">
                            <a href="?btnAction=edit&id=${item.id}" class="btn btn-sm btn-outline-warning border-0"><i class="fas fa-edit"></i></a>
                            <a href="?btnAction=delete&id=${item.id}" onclick="return confirm('Xóa tài khoản này?')" class="btn btn-sm btn-outline-danger border-0"><i class="fas fa-trash"></i></a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>
<jsp:include page="../common/footer-admin.jsp"></jsp:include>