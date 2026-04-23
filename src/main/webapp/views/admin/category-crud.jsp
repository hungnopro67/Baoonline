<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<jsp:include page="../common/header-admin.jsp"></jsp:include>

<div class="container mt-4">
    <div class="row">
        <div class="col-md-4">
            <div class="card shadow-sm border-0">
                <div class="card-header bg-primary text-white fw-bold">QUẢN LÝ DANH MỤC</div>
                <div class="card-body bg-light">
                    <form action="${pageContext.request.contextPath}/admin/categories" method="post">
                        <div class="mb-3">
                            <label class="fw-bold small">Mã Loại (Id)</label>
                            <input type="text" name="id" value="${form.id}" class="form-control" ${not empty form.id ? 'readonly' : ''} required>
                        </div>
                        <div class="mb-3">
                            <label class="fw-bold small">Tên Loại (Name)</label>
                            <input type="text" name="name" value="${form.name}" class="form-control" required>
                        </div>
                        <div class="border-top pt-3 d-grid gap-2">
                            <button name="btnAction" value="create" class="btn btn-primary">Thêm</button>
                            <button name="btnAction" value="update" class="btn btn-success">Cập nhật</button>
                            <a href="${pageContext.request.contextPath}/admin/categories" class="btn btn-secondary">Mới</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
        <div class="col-md-8">
            <div class="card shadow-sm border-0">
                <table class="table table-hover align-middle mb-0">
                    <thead class="table-dark">
                        <tr><th>Mã Loại</th><th>Tên Danh Mục</th><th class="text-center">Thao tác</th></tr>
                    </thead>
                    <tbody>
                        <c:forEach var="item" items="${list}">
                            <tr>
                                <td class="fw-bold">${item.id}</td>
                                <td>${item.name}</td>
                                <td class="text-center">
                                    <a href="?btnAction=edit&id=${item.id}" class="btn btn-sm btn-outline-warning border-0"><i class="fas fa-edit"></i></a>
                                    <a href="?btnAction=delete&id=${item.id}" onclick="return confirm('Xóa loại tin này?')" class="btn btn-sm btn-outline-danger border-0"><i class="fas fa-trash"></i></a>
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