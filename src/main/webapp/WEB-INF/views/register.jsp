<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Crear Cuenta – UNTEC Biblioteca</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="hero">
    <div class="hero-card" style="max-width:480px;">
        <div class="hero-logo">📖</div>
        <h1 class="hero-title">Crear <span style="color:var(--accent)">Cuenta</span></h1>
        <p class="hero-subtitle">Completa el formulario para registrarte</p>

        <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/register" method="post">
            <div class="form-group">
                <label class="form-label" for="nombre">Nombre Completo *</label>
                <input type="text" id="nombre" name="nombre" class="form-control"
                       placeholder="Juan Pérez González" required>
            </div>
            <div class="form-group">
                <label class="form-label" for="email">Correo Electrónico *</label>
                <input type="email" id="email" name="email" class="form-control"
                       placeholder="correo@ejemplo.cl" required>
            </div>
            <div class="form-group">
                <label class="form-label" for="password">Contraseña * (mín. 6 caracteres)</label>
                <input type="password" id="password" name="password" class="form-control"
                       placeholder="••••••••" minlength="6" required>
            </div>
            <div class="form-group">
                <label class="form-label" for="rut">RUT *</label>
                <input type="text" id="rut" name="rut" class="form-control"
                       placeholder="12345678-9" required>
            </div>
            <div class="form-group">
                <label class="form-label" for="telefono">Teléfono</label>
                <input type="tel" id="telefono" name="telefono" class="form-control"
                       placeholder="+56 9 1234 5678">
            </div>
            <button type="submit" class="btn btn-primary btn-block">Registrarme</button>
        </form>

        <div class="divider">ya tienes cuenta?</div>
        <a href="${pageContext.request.contextPath}/" class="btn btn-secondary btn-block">
            ← Volver al Login
        </a>
    </div>
</div>
</body>
</html>
