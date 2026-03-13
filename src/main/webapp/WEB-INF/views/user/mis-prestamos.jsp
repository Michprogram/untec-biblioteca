<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mis Préstamos – UNTEC Biblioteca</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<nav class="navbar">
    <a class="navbar-brand" href="${pageContext.request.contextPath}/usuario/catalogo">
        📚 <span>UNTEC</span> Biblioteca
    </a>
    <ul class="navbar-nav">
        <li><a href="${pageContext.request.contextPath}/usuario/catalogo">📖 Catálogo</a></li>
        <li><a href="${pageContext.request.contextPath}/usuario/mis-prestamos" class="active">📋 Mis Préstamos</a></li>
        <li class="navbar-user">👤 ${sessionScope.nombreUsuario}</li>
        <li><a href="${pageContext.request.contextPath}/auth/logout" class="btn-logout">Cerrar Sesión</a></li>
    </ul>
</nav>

<div class="main-content">
    <div class="page-header">
        <h1 class="page-title">📋 Mi Historial de Préstamos</h1>
        <a href="${pageContext.request.contextPath}/usuario/catalogo" class="btn btn-secondary">← Volver al Catálogo</a>
    </div>

    <div class="card">
        <div class="table-wrapper">
            <table>
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Libro</th>
                        <th>Autor</th>
                        <th>Fecha Préstamo</th>
                        <th>Fecha Devolución</th>
                        <th>Estado</th>
                    </tr>
                </thead>
                <tbody>
                <c:choose>
                    <c:when test="${empty prestamos}">
                        <tr><td colspan="6" style="text-align:center; color:var(--gray); padding:2rem;">
                            Aún no tienes préstamos registrados.
                        </td></tr>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="p" items="${prestamos}">
                        <tr>
                            <td>${p.id}</td>
                            <td><strong>${p.tituloLibro}</strong></td>
                            <td>${p.autorLibro}</td>
                            <td>${p.fechaPrestamo}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${p.fechaDevolucion != null}">
                                        ${p.fechaDevolucion}
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-warning">⏳ Pendiente</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${p.estado == 'ACTIVO'}">
                                        <span class="badge badge-info">📚 En posesión</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-success">✅ Devuelto</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>
