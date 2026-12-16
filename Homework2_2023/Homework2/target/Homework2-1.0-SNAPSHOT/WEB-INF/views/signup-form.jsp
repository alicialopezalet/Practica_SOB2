<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="layout/header.jsp" />

<div class="row justify-content-center">
    <div class="col-12 col-sm-10 col-md-7 col-lg-5">
        <div class="card shadow-sm">
            <div class="card-body p-4">
                <h1 class="h4 text-center mb-3">Registre de Nou Usuari</h1>

                <c:if test="${not empty error}">
                    <div class="alert alert-danger" role="alert">
                        <i class="bi bi-exclamation-triangle-fill me-1"></i>${error}
                    </div>
                </c:if>

                <form method="post" action="${mvc.uri('sign-up')}">
                    <input type="hidden" name="${mvc.csrf.name}" value="${mvc.csrf.token}" />

                    <div class="mb-3">
                        <label for="name" class="form-label">Nom complet</label>
                        <input type="text" class="form-control" id="name" name="name" value="${name}" required>
                    </div>
                    <div class="mb-3">
                        <label for="username" class="form-label">Nom d'usuari</label>
                        <input type="text" class="form-control" id="username" name="username" value="${username}" required>
                    </div>
                    <div class="mb-3">
                        <label for="email" class="form-label">Correu electrònic</label>
                        <input type="email" class="form-control" id="email" name="email" value="${email}" required>
                    </div>
                    <div class="mb-3">
                        <label for="password" class="form-label">Contrasenya</label>
                        <input type="password" class="form-control" id="password" name="password" required>
                    </div>
                    <button type="submit" class="btn btn-success w-100">Crear compte</button>
                </form>

                <hr>
                <p class="text-center small mb-0">
                    Ja tens compte? <a href="${pageContext.request.contextPath}/Web/login">Inicia sessió</a>
                </p>
            </div>
        </div>
    </div>
</div>

<jsp:include page="layout/footer.jsp" />