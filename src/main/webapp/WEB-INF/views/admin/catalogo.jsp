<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Catálogo de Libros – Admin UNTEC</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<!-- Navbar Admin -->
<nav class="navbar">
    <a class="navbar-brand" href="${pageContext.request.contextPath}/admin/libros">
        📚 <span>UNTEC</span> Biblioteca
    </a>
    <ul class="navbar-nav">
        <li><a href="${pageContext.request.contextPath}/admin/libros" class="active">📖 Catálogo</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/prestamos">📋 Préstamos</a></li>
        <li class="navbar-user">👤 ${sessionScope.nombreUsuario}</li>
        <li><a href="${pageContext.request.contextPath}/auth/logout" class="btn-logout">Cerrar Sesión</a></li>
    </ul>
</nav>

<div class="main-content">
    <c:if test="${not empty error}">
        <div class="alert alert-danger">${error}</div>
    </c:if>

    <div class="page-header">
        <h1 class="page-title">📖 Catálogo de Libros</h1>
        <div style="display:flex; gap:.8rem; align-items:center; flex-wrap:wrap;">
            <!-- Búsqueda -->
            <form action="${pageContext.request.contextPath}/admin/libros" method="get" class="search-bar">
                <input type="text" name="q" class="form-control" placeholder="Buscar por título, autor o género..."
                       value="${q}">
                <button type="submit" class="btn btn-primary">🔍</button>
                <c:if test="${not empty q}">
                    <a href="${pageContext.request.contextPath}/admin/libros" class="btn btn-secondary">✕</a>
                </c:if>
            </form>
            <!-- Agregar libro -->
            <button class="btn btn-accent" onclick="openModal('modalNuevoLibro')">
                ➕ Agregar Libro
            </button>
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
                                <div class="actions">
                                    <!-- Editar -->
                                    <button class="btn btn-info btn-sm"
                                        onclick="openEditModal(${libro.id},'${libro.titulo}','${libro.autor}','${libro.genero}')">
                                        ✏️ Editar
                                    </button>
                                    <!-- Prestar -->
                                    <c:if test="${libro.estado == 'DISPONIBLE'}">
                                        <a href="${pageContext.request.contextPath}/admin/libros/prestar?id=${libro.id}"
                                           class="btn btn-warning btn-sm">📤 Prestar</a>
                                    </c:if>
                                    <!-- Eliminar -->
                                    <form action="${pageContext.request.contextPath}/admin/libros"
                                          method="post" style="display:inline;"
                                          onsubmit="return confirm('¿Eliminar este libro del catálogo?')">
                                        <input type="hidden" name="accion" value="eliminar">
                                        <input type="hidden" name="id" value="${libro.id}">
                                        <button type="submit" class="btn btn-danger btn-sm">🗑️ Eliminar</button>
                                    </form>
                                </div>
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

<!-- ===== MODAL: Nuevo Libro ===== -->
<div id="modalNuevoLibro" class="modal-overlay">
    <div class="modal">
        <div class="modal-header">
            <h2 class="modal-title">➕ Registrar Nuevo Libro</h2>
            <button class="modal-close" onclick="closeModal('modalNuevoLibro')">✕</button>
        </div>
        <form action="${pageContext.request.contextPath}/admin/libros" method="post">
            <input type="hidden" name="accion" value="crear">
            <div class="form-group">
                <label class="form-label">Título *</label>
                <input type="text" name="titulo" class="form-control" placeholder="Título del libro" required>
            </div>
            <div class="form-group">
                <label class="form-label">Autor *</label>
                <input type="text" name="autor" class="form-control" placeholder="Nombre del autor" required>
            </div>
            <div class="form-group">
                <label class="form-label">Género *</label>
                <input type="text" name="genero" class="form-control" placeholder="Ej: Novela, Ciencia Ficción…" required>
            </div>
            <div style="display:flex; gap:.8rem; justify-content:flex-end;">
                <button type="button" class="btn btn-secondary" onclick="closeModal('modalNuevoLibro')">Cancelar</button>
                <button type="submit" class="btn btn-accent">💾 Guardar Libro</button>
            </div>
        </form>
    </div>
</div>

<!-- ===== MODAL: Editar Libro ===== -->
<div id="modalEditarLibro" class="modal-overlay">
    <div class="modal">
        <div class="modal-header">
            <h2 class="modal-title">✏️ Editar Libro</h2>
            <button class="modal-close" onclick="closeModal('modalEditarLibro')">✕</button>
        </div>
        <form action="${pageContext.request.contextPath}/admin/libros" method="post">
            <input type="hidden" name="accion" value="editar">
            <input type="hidden" name="id" id="editId">
            <div class="form-group">
                <label class="form-label">ID</label>
                <input type="text" id="editIdDisplay" class="form-control" disabled>
            </div>
            <div class="form-group">
                <label class="form-label">Título *</label>
                <input type="text" name="titulo" id="editTitulo" class="form-control" required>
            </div>
            <div class="form-group">
                <label class="form-label">Autor *</label>
                <input type="text" name="autor" id="editAutor" class="form-control" required>
            </div>
            <div class="form-group">
                <label class="form-label">Género *</label>
                <input type="text" name="genero" id="editGenero" class="form-control" required>
            </div>
            <div style="display:flex; gap:.8rem; justify-content:flex-end;">
                <button type="button" class="btn btn-secondary" onclick="closeModal('modalEditarLibro')">Cancelar</button>
                <button type="submit" class="btn btn-primary">💾 Actualizar</button>
            </div>
        </form>
    </div>
</div>

<script>
function openModal(id) { document.getElementById(id).classList.add('open'); }
function closeModal(id) { document.getElementById(id).classList.remove('open'); }

function openEditModal(id, titulo, autor, genero) {
    document.getElementById('editId').value = id;
    document.getElementById('editIdDisplay').value = '#' + id;
    document.getElementById('editTitulo').value = titulo;
    document.getElementById('editAutor').value = autor;
    document.getElementById('editGenero').value = genero;
    openModal('modalEditarLibro');
}

// Cerrar modal al hacer clic fuera
document.querySelectorAll('.modal-overlay').forEach(overlay => {
    overlay.addEventListener('click', e => {
        if (e.target === overlay) overlay.classList.remove('open');
    });
});
</script>
</body>
</html>
