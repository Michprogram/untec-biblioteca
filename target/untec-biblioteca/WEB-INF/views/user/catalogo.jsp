<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Catálogo – UNTEC Biblioteca</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<nav class="navbar">
    <a class="navbar-brand" href="${pageContext.request.contextPath}/usuario/catalogo">
        📚 <span>UNTEC</span> Biblioteca
    </a>
    <ul class="navbar-nav">
        <li><a href="${pageContext.request.contextPath}/usuario/catalogo" class="active">📖 Catálogo</a></li>
        <li><a href="${pageContext.request.contextPath}/usuario/mis-prestamos">📋 Mis Préstamos</a></li>
        <li class="navbar-user">👤 ${sessionScope.nombreUsuario}</li>
        <li><a href="${pageContext.request.contextPath}/auth/logout" class="btn-logout">Cerrar Sesión</a></li>
    </ul>
</nav>

<div class="main-content">
    <div class="page-header">
        <div>
            <h1 class="page-title">📖 Catálogo de Libros</h1>
            <p style="color:var(--gray); font-size:.9rem;">Hola, <strong>${sessionScope.nombreUsuario}</strong> — ¡bienvenido/a!</p>
        </div>
        <div style="display:flex; gap:.8rem; align-items:center; flex-wrap:wrap;">
            <form action="${pageContext.request.contextPath}/usuario/catalogo" method="get" class="search-bar">
                <input type="text" name="q" class="form-control" placeholder="Buscar libro..."
                       value="${q}">
                <button type="submit" class="btn btn-primary">🔍</button>
                <c:if test="${not empty q}">
                    <a href="${pageContext.request.contextPath}/usuario/catalogo" class="btn btn-secondary">✕</a>
                </c:if>
            </form>
            <a href="${pageContext.request.contextPath}/usuario/mis-prestamos" class="btn btn-accent">
                📋 Ver mis préstamos
            </a>
        </div>
    </div>

    <div class="card">
        <div class="table-wrapper">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Título</th>
                        <th>Autor</th>
                        <th>Género</th>
                        <th>Estado</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                <c:choose>
                    <c:when test="${empty libros}">
                        <tr><td colspan="6" style="text-align:center; color:var(--gray); padding:2rem;">
                            No se encontraron libros.
                        </td></tr>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="libro" items="${libros}">
                        <tr>
                            <td><strong>#${libro.id}</strong></td>
                            <td>${libro.titulo}</td>
                            <td>${libro.autor}</td>
                            <td>${libro.genero}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${libro.estado == 'DISPONIBLE'}">
                                        <span class="badge badge-success">✅ Disponible</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-danger">📤 Prestado</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:if test="${libro.estado == 'DISPONIBLE'}">
                                    <form action="${pageContext.request.contextPath}/usuario/catalogo"
                                          method="post" style="display:inline;"
                                          onsubmit="return confirm('¿Solicitar el préstamo de \"${libro.titulo}\"?')">
                                        <input type="hidden" name="accion" value="solicitar">
                                        <input type="hidden" name="libroId" value="${libro.id}">
                                        <button type="submit" class="btn btn-accent btn-sm">📥 Solicitar</button>
                                    </form>
                                </c:if>
                                <c:if test="${libro.estado == 'PRESTADO'}">
                                    <span style="color:var(--gray); font-size:.85rem;">No disponible</span>
                                </c:if>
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
