<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>

<jsp:include page="/views/common/header.jsp"></jsp:include>

<div class="container mt-4">
    <h3 class="border-bottom pb-2 mb-4 text-uppercase fw-bold">${title}</h3>
    
    <c:if test="${empty list}">
        <div class="alert alert-warning">Không tìm thấy bài viết nào phù hợp.</div>
    </c:if>

    <div class="row">
        <c:forEach var="n" items="${list}">
            <div class="col-md-4 mb-4">
                <div class="card h-100 border-0 shadow-sm">
                    <img src="${pageContext.request.contextPath}/assets/images/${n.image}" class="card-img-top object-fit-cover" style="height: 200px;" alt="${n.title}">
                    <div class="card-body">
                        <h5 class="card-title fw-bold">
                            <a href="news?id=${n.id}" class="text-decoration-none text-dark">${n.title}</a>
                        </h5>
                        <p class="card-text text-muted small"><i class="far fa-clock"></i> <fmt:formatDate value="${n.postedDate}" pattern="dd/MM/yyyy"/></p>
                        <p class="card-text text-truncate-3 small">${n.content}</p>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

<jsp:include page="../common/footer.jsp"></jsp:include>