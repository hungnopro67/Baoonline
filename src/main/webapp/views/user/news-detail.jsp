<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>

<jsp:include page="../common/header.jsp"></jsp:include>

<div class="container mt-4">
    <%-- Thông báo thành công --%>
    <c:if test="${not empty sessionScope.msg}">
        <div class="alert alert-success alert-dismissible fade show shadow-sm" role="alert">
            <i class="fas fa-check-circle me-2"></i> ${sessionScope.msg}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            <c:remove var="msg" scope="session"/>
        </div>
    </c:if>

    <div class="row">
        <div class="col-md-8">
            <h1 class="fw-bold mb-3">${item.title}</h1>
            <div class="text-muted mb-4 small">
                <span><i class="far fa-calendar-alt"></i> Ngày đăng: <fmt:formatDate value="${item.postedDate}" pattern="dd/MM/yyyy HH:mm"/></span>
                <span class="ms-3"><i class="fas fa-eye"></i> Lượt xem: ${item.viewCount}</span>
                <span class="ms-3"><i class="fas fa-folder"></i> Loại tin: ${item.categoryId}</span>
            </div>
            
            <button type="button" class="btn btn-outline-primary btn-sm mb-4 shadow-sm" data-bs-toggle="modal" data-bs-target="#shareModal">
                <i class="fas fa-share-alt me-1"></i> Chia sẻ bài viết này
            </button>
            
            <img src="${pageContext.request.contextPath}/assets/images/${item.image}" class="img-fluid rounded mb-4 w-100 shadow-sm" alt="${item.title}" onerror="this.src='https://via.placeholder.com/800x400?text=News+Image'">
            
            <div class="news-content fs-5 lh-base">
                ${item.content}
            </div>
            
            <hr class="my-5">
            <h4 class="fw-bold mb-4">Bình luận (${comments.size()})</h4>

            <%-- DANH SÁCH BÌNH LUẬN --%>
            <div class="comments-list mb-4 mt-3">
                <c:forEach var="cmt" items="${comments}">
                    <div class="d-flex mb-3">
                        <img src="https://ui-avatars.com/api/?name=${cmt.fullname}&background=random" class="rounded-circle me-3 shadow-sm" style="width: 45px; height: 45px;" alt="Avatar">
                        <div class="bg-light p-3 rounded w-100 border shadow-sm">
                            <div class="d-flex justify-content-between align-items-center mb-2">
                                <h6 class="fw-bold mb-0 text-primary">${cmt.fullname}</h6>
                                <div class="d-flex align-items-center">
                                    <small class="text-muted me-3"><fmt:formatDate value="${cmt.createdDate}" pattern="HH:mm dd/MM/yyyy"/></small>
                                    
                                    <%-- NÚT XÓA: Chỉ hiện nếu là Admin (role=true) hoặc là chủ nhân của bình luận đó --%>
                                    <c:if test="${(not empty sessionScope.USER_MODEL and sessionScope.USER_MODEL.id == cmt.userId) or (sessionScope.USER_MODEL.role == true)}">
                                        <a href="${pageContext.request.contextPath}/comment?action=delete&id=${cmt.id}&newsId=${item.id}" 
                                           class="btn btn-link text-danger p-0 border-0" 
                                           onclick="return confirm('Bạn có chắc muốn xóa bình luận này?')">
                                            <i class="fas fa-trash-alt small"></i>
                                        </a>
                                    </c:if>
                                </div>
                            </div>
                            <p class="mb-0 text-dark">${cmt.content}</p>
                        </div>
                    </div>
                </c:forEach>
            </div>

            <%-- FORM BÌNH LUẬN (MỞ CHO TẤT CẢ) --%>
            <div class="card border-0 bg-light shadow-sm">
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/comment" method="post">
                        <input type="hidden" name="newsId" value="${item.id}">
                        <div class="mb-3">
                            <label class="form-label fw-bold small text-muted">
                                <c:choose>
                                    <c:when test="${not empty sessionScope.USER_MODEL}">
                                        Đang bình luận với tên: <span class="text-primary">${sessionScope.USER_MODEL.fullname}</span>
                                    </c:when>
                                    <c:otherwise>
                                        Bình luận với tư cách: <span class="text-danger">Khách ẩn danh</span>
                                    </c:otherwise>
                                </c:choose>
                            </label>
                            <textarea class="form-control" name="content" rows="3" placeholder="Nhập nội dung bình luận tại đây..." required></textarea>
                        </div>
                        <button type="submit" class="btn btn-primary px-4 shadow-sm">
                            <i class="fas fa-paper-plane me-1"></i> Gửi bình luận
                        </button>
                    </form>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <h4 class="border-bottom border-dark pb-2 mb-3 text-uppercase fw-bold small">Tin Cùng Loại</h4>
            <div class="list-group list-group-flush shadow-sm">
                <c:forEach var="rel" items="${relatedNews}">
                    <a href="news?id=${rel.id}" class="list-group-item list-group-item-action d-flex align-items-center">
                        <img src="${pageContext.request.contextPath}/assets/images/${rel.image}" class="rounded me-2" style="width: 60px; height: 45px; object-fit: cover;" onerror="this.src='https://via.placeholder.com/60x45?text=No+Img'">
                        <span class="small fw-bold text-truncate">${rel.title}</span>
                    </a>
                </c:forEach>
            </div>
        </div>
    </div>
</div>

<%-- MODAL CHIA SẺ --%>
<div class="modal fade" id="shareModal" tabindex="-1" aria-labelledby="shareModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content border-0 shadow">
      <form action="${pageContext.request.contextPath}/share-news" method="post">
        <div class="modal-header bg-primary text-white">
          <h5 class="modal-title" id="shareModalLabel"><i class="fas fa-envelope-open-text me-2"></i>Gửi bài báo cho bạn bè</h5>
          <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <div class="modal-body">
          <p class="text-muted small mb-2">Đang chia sẻ bài viết:</p>
          <p class="fw-bold text-primary border-start border-3 border-primary ps-2">${item.title}</p>
          <input type="hidden" name="newsId" value="${item.id}">
          <input type="hidden" name="newsTitle" value="${item.title}">
          <div class="mb-3 mt-4">
            <label class="form-label fw-bold small">Nhập Email của bạn bè:</label>
            <input type="email" name="friendEmail" class="form-control" required placeholder="Ví dụ: ban_cua_hung@gmail.com">
          </div>
        </div>
        <div class="modal-footer bg-light">
          <button type="button" class="btn btn-secondary btn-sm" data-bs-dismiss="modal">Hủy bỏ</button>
          <button type="submit" class="btn btn-primary btn-sm px-4"><i class="fas fa-paper-plane me-1"></i> Gửi ngay</button>
        </div>
      </form>
    </div>
  </div>
</div>

<jsp:include page="../common/footer.jsp"></jsp:include>