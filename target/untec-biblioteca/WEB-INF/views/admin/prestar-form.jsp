<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registrar Préstamo – Admin UNTEC</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<nav class="navbar">
    <a class="navbar-brand" href="${pageContext.request.contextPath}/admin/libros">
        📚 <span>UNTEC</span> Biblioteca
    </a>
    <ul class="navbar-nav">
        <li><a href="${pageContext.request.contextPath}/admin/libros">📖 Catálogo</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/prestamos">📋 Préstamos</a></li>
        <li class="navbar-user">👤 ${sessionScope.nombreUsuario}</li>
        <li><a href="${pageContext.request.contextPath}/auth/logout" class="btn-logout">Cerrar Sesión</a></li>
    </ul>
</nav>

<div class="main-content" style="max-width:700px; margin:0 auto;">
    <div class="page-header">
        <h1 class="page-title">📤 Registrar Préstamo</h1>
        <a href="${pageContext.request.contextPath}/admin/libros" class="btn btn-secondary">← Volver</a>
    </div>

    <!-- Tarjeta del libro seleccionado -->
    <div class="card" style="margin-bottom:1.5rem;">
        <div class="card-header">📖 Libro Seleccionado</div>
        <div class="card-body">
            <table style="width:100%;">
                <tr>
                    <td style="width:140px; font-weight:600; color:var(--primary);">ID:</td>
                    <td>#${libro.id}</td>
                </tr>
                <tr>
                    <td style="font-weight:600; color:var(--primary);">Título:</td>
                    <td>${libro.titulo}</td>
                </tr>
                <tr>
                    <td style="font-weight:600; color:var(--primary);">Autor:</td>
                    <td>${libro.autor}</td>
                </tr>
                <tr>
                    <td style="font-weight:600; color:var(--primary);">Género:</td>
                    <td>${libro.genero}</td>
                </tr>
                <tr>
                    <td style="font-weight:600; color:var(--primary);">Estado:</td>
                    <td><span class="badge badge-success">✅ Disponible</span></td>
                </tr>
            </table>
        </div>
    </div>

    <!-- Formulario de préstamo -->
    <div class="card">
        <div class="card-header">👤 Seleccionar Usuario</div>
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/admin/libros" method="post">
                <input type="hidden" name="accion" value="prestar">
                <input type="hidden" name="libroId" value="${libro.id}">

                <div class="form-group">
                    <label class="form-label">Usuario a quien se presta *</label>
                    <select name="usuarioId" class="form-control" required onchange="mostrarInfoUsuario(this)">
                        <option value="">— Seleccione un usuario —</option>
                        <c:forEach var="u" items="${usuarios}">
                            <option value="${u.id}"
                                    data-nombre="${u.nombre}"
                                    data-rut="${u.rut}"
                                    data-telefono="${u.telefono}"
                                    data-email="${u.email}">
                                ${u.nombre} (${u.rut})
                            </option>
                        </c:forEach>
                    </select>
                </div>

                <!-- Info del usuario seleccionado -->
                <div id="infoUsuario" style="display:none; background:var(--light); padding:1rem; border-radius:8px; margin-bottom:1.2rem;">
                    <p><strong>Nombre:</strong> <span id="iNombre">—</span></p>
                    <p><strong>RUT:</strong> <span id="iRut">—</span></p>
                    <p><strong>Teléfono:</strong> <span id="iTelefono">—</span></p>
                    <p><strong>Email:</strong> <span id="iEmail">—</span></p>
                </div>

                <div style="display:flex; gap:.8rem; justify-content:flex-end;">
                    <a href="${pageContext.request.contextPath}/admin/libros" class="btn btn-secondary">Cancelar</a>
                    <button type="submit" class="btn btn-accent">📤 Confirmar Préstamo</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
function mostrarInfoUsuario(sel) {
    const opt = sel.options[sel.selectedIndex];
    if (!opt.value) { document.getElementById('infoUsuario').style.display='none'; return; }
    document.getElementById('iNombre').textContent   = opt.dataset.nombre;
    document.getElementById('iRut').textContent      = opt.dataset.rut;
    document.getElementById('iTelefono').textContent = opt.dataset.telefono || '—';
    document.getElementById('iEmail').textContent    = opt.dataset.email;
    document.getElementById('infoUsuario').style.display = 'block';
}
</script>
</body>
</html>
