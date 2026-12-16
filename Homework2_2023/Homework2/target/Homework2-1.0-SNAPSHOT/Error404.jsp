<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="ca">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>404 - Pàgina no trobada | sob_grup_23</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <style>
        body { background-color: #f4f6f9; min-height: 100vh; display: flex; flex-direction: column; }
        main { flex: 1; display: flex; align-items: center; justify-content: center; }
    </style>
</head>
<body>
<nav class="navbar navbar-dark bg-dark shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/Web/prompts">
            <i class="bi bi-cpu-fill text-info me-2"></i>sob_grup_23
        </a>
    </div>
</nav>

<main class="container py-5">
    <div class="text-center" style="max-width: 500px;">
        <div class="display-1 fw-bold text-primary mb-2">404</div>
        <h1 class="h3 mb-3">Ups! Aquesta pàgina no existeix</h1>
        <p class="text-muted mb-4">
            L'adreça URL que has introduït no correspon a cap recurs disponible al repositori de <strong>sob_grup_23</strong>.
        </p>
        <a href="${pageContext.request.contextPath}/Web/prompts" class="btn btn-primary btn-lg">
            <i class="bi bi-arrow-left me-2"></i>Tornar al catàleg de prompts
        </a>
    </div>
</main>

<footer class="bg-dark text-light py-3 mt-auto">
    <div class="container text-center small text-secondary">
        <span>sob_grup_23 &mdash; Repositori de Prompts i Tools</span>
    </div>
</footer>
</body>
</html>