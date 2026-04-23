<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>

<jsp:include page="/views/common/header.jsp"></jsp:include>

<div class="container mt-4">
    <c:if test="${not empty sessionScope.msg}">
        <div class="alert alert-info alert-dismissible fade show" role="alert">
            ${sessionScope.msg}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            <c:remove var="msg" scope="session"/>
        </div>
    </c:if>

    <div class="row">
        <div class="col-md-8">
            <h3 class="border-bottom border-danger pb-2 mb-4 text-uppercase fw-bold">Tin Mới Nhất</h3>
            <c:forEach var="n" items="${allNews}">
                <div class="card mb-4 border-0 shadow-sm">
                    <div class="row g-0">
                        <div class="col-md-4">
                            <img src="${pageContext.request.contextPath}/assets/images/${n.image}" 
                                 class="img-fluid rounded-start h-100 object-fit-cover" alt="${n.title}"
                                 onerror="this.src='https://via.placeholder.com/400x300?text=News+Image'">
                        </div>
                        <div class="col-md-8">
                            <div class="card-body">
                                <h5 class="card-title fw-bold">
                                    <a href="news?id=${n.id}" class="text-decoration-none text-dark">${n.title}</a>
                                </h5>
                                <p class="card-text text-muted mb-2 small">
                                    <i class="far fa-clock"></i> <fmt:formatDate value="${n.postedDate}" pattern="dd/MM/yyyy"/>
                                    <span class="ms-2"><i class="fas fa-tag"></i> ${n.categoryId}</span>
                                </p>
                                <p class="card-text text-truncate-3" style="display: -webkit-box; -webkit-line-clamp: 3; -webkit-box-orient: vertical; overflow: hidden;">
                                    ${n.content}
                                </p>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>

        <div class="col-md-4">
            <h4 class="border-bottom border-primary pb-2 mb-3 text-uppercase fw-bold">Tin Xem Nhiều Nhất</h4>
            <div class="list-group list-group-flush mb-5 shadow-sm">
                <c:forEach var="hot" items="${topNews}">
                    <a href="news?id=${hot.id}" class="list-group-item list-group-item-action d-flex justify-content-between align-items-center">
                        <span class="text-truncate" style="max-width: 85%;">${hot.title}</span>
                        <span class="badge bg-primary rounded-pill">${hot.viewCount}</span>
                    </a>
                </c:forEach>
            </div>

            <h4 class="border-bottom border-secondary pb-2 mb-3 text-uppercase fw-bold">Bạn Vừa Xem</h4>
            <div class="list-group list-group-flush shadow-sm">
                <c:if test="${empty sessionScope.history}">
                    <div class="list-group-item text-muted small">Chưa có lịch sử xem</div>
                </c:if>
                <c:forEach var="h" items="${sessionScope.history}">
                    <a href="news?id=${h.id}" class="list-group-item list-group-item-action text-muted small text-truncate">
                        <i class="fas fa-history me-2"></i> ${h.title}
                    </a>
                </c:forEach>
            </div>

            <div class="card mt-5 border-0 bg-light shadow-sm">
                <div class="card-body">
                    <h5 class="fw-bold text-uppercase small">Đăng ký nhận tin</h5>
                    <p class="small text-muted">Nhận thông báo qua Email khi có bài viết mới.</p>
                    <form action="newsletter" method="post">
                        <input type="email" name="email" class="form-control mb-2" placeholder="Nhập email của bạn..." required>
                        <button type="submit" class="btn btn-danger btn-sm w-100 text-uppercase">Gửi ngay</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../common/footer.jsp"></jsp:include>