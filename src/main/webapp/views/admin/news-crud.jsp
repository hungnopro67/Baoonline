<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="../common/header-admin.jsp"></jsp:include>

<div class="row mb-4">
    <div class="col-12">
        <h4 class="fw-bold text-uppercase border-bottom pb-2">
            <i class="fas fa-edit text-primary me-2"></i> QUẢN LÝ TIN BÀI
        </h4>
    </div>
</div>

<div class="card shadow-sm border-0 mb-5">
    <div class="card-body bg-white rounded">
        <form action="${pageContext.request.contextPath}/admin/news" method="post" enctype="multipart/form-data">
            <div class="row">
                <div class="col-md-4 text-center border-end">
                    <label class="fw-bold small mb-2 text-muted">Ảnh minh họa</label>
                    <div class="mb-3">
                     
                        
                    </div>
                    <input type="file" name="image_file" class="form-control form-control-sm" onchange="previewImage(this)">
                    <input type="hidden" name="image" value="${form.image}">
                </div>
                
                <div class="col-md-8">
                    <div class="mb-3">
                        <label class="fw-bold small mb-1">Tiêu đề bài viết</label>
                        <input type="text" name="title" value="${form.title}" class="form-control form-control-lg" required placeholder="Nhập tiêu đề...">
                    </div>
                    
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="fw-bold small mb-1">Chuyên mục</label>
                            <select name="categoryId" class="form-select">
                                <c:forEach var="cat" items="${categories}">
                                    <option value="${cat.id}" ${cat.id == form.categoryId ? 'selected' : ''}>${cat.name}</option>
                                </c:forEach>
                            </select>
                        </div>
                        
                        <div class="col-md-6 mb-3 d-flex align-items-end pb-1">
                            <div class="form-check form-switch fs-5">
                                <input class="form-check-input" type="checkbox" name="home" value="true" ${form.home ? 'checked' : ''} id="homeCheck">
                                <label class="form-check-label fw-bold small mt-1 ms-1" for="homeCheck">Hiện lên Trang chủ</label>
                            </div>
                        </div>
                    </div>
                    
                    <input type="hidden" name="id" value="${form.id}">
                </div>
            </div>
            
            <div class="mb-3 mt-3">
                <label class="fw-bold small mb-1">Nội dung chi tiết</label>
                <textarea name="content" class="form-control" rows="5" required placeholder="Nhập nội dung bài báo...">${form.content}</textarea>
            </div>
            
            <div class="text-end border-top pt-3">
                <button name="btnAction" value="create" class="btn btn-primary px-4 shadow-sm"><i class="fas fa-plus me-1"></i> Thêm mới</button>
                <button name="btnAction" value="update" class="btn btn-success px-4 shadow-sm"><i class="fas fa-save me-1"></i> Cập nhật</button>
                <a href="${pageContext.request.contextPath}/admin/news" class="btn btn-secondary px-4 shadow-sm"><i class="fas fa-sync-alt me-1"></i> Làm mới</a>
            </div>
        </form>
    </div>
</div>

<div class="card shadow-sm border-0 mb-4">
    <div class="card-header bg-dark text-white fw-bold py-3">
        <i class="fas fa-list-ul me-2"></i> DANH SÁCH BÀI VIẾT
    </div>
    <div class="table-responsive">
        <table class="table table-hover align-middle mb-0">
            <thead class="table-light">
                <tr>
                    <th class="text-center">Ảnh</th>
                    <th>Tiêu đề</th>
                    <th>Chuyên mục</th>
                    <th class="text-center">Trạng thái</th>
                    <th class="text-center">Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="item" items="${myNews}">
                    <tr>
                        <td class="text-center">
                            <img src="${pageContext.request.contextPath}/assets/images/${item.image}" width="70" height="50" style="object-fit: cover;" class="rounded shadow-sm">
                        </td>
                        <td class="fw-bold text-primary">
                            <div class="text-truncate" style="max-width: 300px;" title="${item.title}">${item.title}</div>
                        </td>
                        <td><span class="badge bg-info text-dark">${item.categoryId}</span></td>
                        <td class="text-center">
                            <span class="badge ${item.home ? 'bg-success' : 'bg-secondary'}">${item.home ? 'Trang chủ' : 'Bình thường'}</span>
                        </td>
                        <td class="text-center">
                            <a href="?btnAction=edit&id=${item.id}" class="btn btn-sm btn-outline-warning border-0"><i class="fas fa-edit"></i></a>
                            <a href="?btnAction=delete&id=${item.id}" onclick="return confirm('Bạn có chắc muốn xóa bài này?')" class="btn btn-sm btn-outline-danger border-0"><i class="fas fa-trash-alt"></i></a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>

</div> <script>
    function previewImage(input) {
        if (input.files && input.files[0]) {
            var reader = new FileReader();
            reader.onload = function(e) { document.getElementById('preview').src = e.target.result; }
            reader.readAsDataURL(input.files[0]);
        }
    }
</script>
<jsp:include page="../common/footer-admin.jsp"></jsp:include>