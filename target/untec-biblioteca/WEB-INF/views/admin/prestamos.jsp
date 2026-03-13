<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Préstamos Activos – Admin UNTEC</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<nav class="navbar">
    <a class="navbar-brand" href="${pageContext.request.contextPath}/admin/libros">
        📚 <span>UNTEC</span> Biblioteca
    </a>
    <ul class="navbar-nav">
        <li><a href="${pageContext.request.contextPath}/admin/libros">📖 Catálogo</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/prestamos" class="active">📋 Préstamos</a></li>
        <li class="navbar-user">👤 ${sessionScope.nombreUsuario}</li>
        <li><a href="${pageContext.request.contextPath}/auth/logout" class="btn-logout">Cerrar Sesión</a></li>
    </ul>
</nav>

<div class="main-content">
    <div class="page-header">
        <h1 class="page-title">📋 Historial de Préstamos</h1>
    </div>

    <div class="card">
        <div class="table-wrapper">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Libro</th>
                        <th>Autor</th>
                        <th>Usuario</th>
                        <th>RUT</th>
                        <th>Teléfono</th>
                        <th>Email</th>
                        <th>Fecha Préstamo</th>
                        <th>Fecha Devolución</th>
                        <th>Estado</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                <c:choose>
                    <c:when test="${empty prestamos}">
                        <tr><td colspan="11" style="text-align:center; color:var(--gray); padding:2rem;">
                            No hay préstamos registrados.
                        </td></tr>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="p" items="${prestamos}">
                        <tr>
                            <td>#${p.id}</td>
                            <td><strong>${p.tituloLibro}</strong></td>
                            <td>${p.autorLibro}</td>
                            <td>${p.nombreUsuario}</td>
                            <td>${p.rutUsuario}</td>
                            <td>${p.telefonoUsuario}</td>
                            <td>${p.emailUsuario}</td>
                            <td>${p.fechaPrestamo}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${p.fechaDevolucion != null}">${p.fechaDevolucion}</c:when>
                                    <c:otherwise><span style="color:var(--gray);">—</span></c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${p.estado == 'ACTIVO'}">
                                        <span class="badge badge-warning">⏳ Activo</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-success">✅ Devuelto</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:if test="${p.estado == 'ACTIVO'}">
                                    <form action="${pageContext.request.contextPath}/admin/prestamos"
                                          method="post" style="display:inline;"
                                          onsubmit="return confirm('¿Registrar devolución de este libro?')">
                                        <input type="hidden" name="accion" value="devolver">
                                        <input type="hidden" name="prestamoId" value="${p.id}">
                                        <input type="hidden" name="libroId" value="${p.libroId}">
                                        <button type="submit" class="btn btn-success btn-sm">
                                            ↩️ Registrar Devolución
                                        </button>
                                    </form>
                                </c:if>
                                <c:if test="${p.estado == 'DEVUELTO'}">
                                    <span style="color:var(--gray); font-size:.85rem;">—</span>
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
