<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>UNTEC – Biblioteca Digital</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="hero">
    <div class="hero-card">
        <div class="hero-logo">📚</div>
        <h1 class="hero-title">Biblioteca <span style="color:var(--accent)">UNTEC</span></h1>
        <p class="hero-subtitle">Sistema de Gestión de Biblioteca Digital</p>

        <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
        </c:if>
        <c:if test="${not empty success}">
            <div class="alert alert-success">${success}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/auth/login" method="post">
            <div class="form-group">
                <label class="form-label" for="email">Correo Electrónico</label>
                <input type="email" id="email" name="email" class="form-control"
                       placeholder="correo@ejemplo.cl" required>
            </div>
            <div class="form-group">
                <label class="form-label" for="password">Contraseña</label>
                <input type="password" id="password" name="password" class="form-control"
                       placeholder="••••••••" required>
            </div>
            <button type="submit" class="btn btn-primary btn-block">Iniciar Sesión</button>
        </form>

        <div class="divider">o</div>

        <a href="${pageContext.request.contextPath}/register" class="btn btn-accent btn-block">
            ✨ Crear una cuenta nueva
        </a>

        <p style="margin-top:1.5rem; font-size:.8rem; color:var(--gray);">
            <strong>Demo admin:</strong> admin@untec.cl / admin123<br>
            <strong>Demo usuario:</strong> usuario@untec.cl / admin123
        </p>
    </div>
</div>
</body>
</html>
