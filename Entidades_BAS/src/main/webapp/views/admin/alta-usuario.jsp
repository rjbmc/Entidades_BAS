<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Gestión de Usuarios - BAS</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background-color: #f4f7f9; margin: 0; }
        .container { max-width: 1100px; margin: 20px auto; background: white; padding: 25px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .grid { display: grid; grid-template-columns: 350px 1fr; gap: 30px; }
        .card { border: 1px solid #e0e0e0; padding: 20px; border-radius: 6px; background: #fafafa; }
        h3 { margin-top: 0; color: #0078d4; border-bottom: 2px solid #0078d4; padding-bottom: 8px; }
        label { display: block; font-weight: bold; margin-bottom: 4px; font-size: 0.85em; }
        input, select { width: 100%; padding: 8px; margin-bottom: 12px; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; }
        .btn-save { background: #107c41; color: white; border: none; padding: 10px; cursor: pointer; width: 100%; font-weight: bold; border-radius: 4px; }
        table { width: 100%; border-collapse: collapse; font-size: 0.85em; background: white; }
        th, td { text-align: left; padding: 10px; border-bottom: 1px solid #ddd; }
        th { background: #f8f9fa; }
        .filter-bar { background: #eee; padding: 10px; border-radius: 4px; margin-bottom: 15px; display: flex; gap: 10px; align-items: flex-end; }
        .modal { display: none; position: fixed; z-index: 1000; left: 0; top: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.6); }
        .modal-content { background: white; margin: 5% auto; padding: 25px; width: 400px; border-radius: 8px; }
    </style>
</head>
<body>
    <%@ include file="/views/common/header.jsp" %>

    <div class="container">
        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
            <h2 style="margin:0;">Administración de Usuarios del Sistema</h2>
            <a href="${pageContext.request.contextPath}/menu" style="text-decoration:none; color:#666;">🏠 Volver al Menú</a>
        </div>

        <c:if test="${not empty param.exito}">
            <div style="background:#dff6dd; color:#107c10; padding:10px; margin-bottom:20px; border-radius:4px; border-left:5px solid #107c10;">Operación realizada con éxito.</div>
        </c:if>
        
        <c:if test="${not empty param.error}">
            <div style="background:#fde7e9; color:#d83b01; padding:10px; margin-bottom:20px; border-radius:4px; border-left:5px solid #d83b01;">Error: ${param.error}</div>
        </c:if>

        <div class="grid">
            <div class="card">
                <h3>Nuevo Usuario</h3>
                <form action="${pageContext.request.contextPath}/admin/usuarios" method="post">
                    <label>Usuario (DNI / Email):</label>
                    <input type="text" name="email" required>
                    
                    <label>Nombre Completo:</label>
                    <input type="text" name="nombre" required>
                    
                    <label>Contraseña:</label>
                    <input type="password" name="password" required>
                    
                    <label>Entidades (CODBAS separadas por coma):</label>
                    <input type="text" name="codbas" placeholder="B0001, B0002">
                    
                    <label>Rol del Sistema:</label>
                    <select name="rol">
                        <option value="USER">Usuario Estándar</option>
                        <option value="ADMIN">Administrador</option>
                    </select>
                    
                    <button type="submit" class="btn-save">💾 Crear Usuario</button>
                </form>
            </div>

            <div>
                <form method="get" action="${pageContext.request.contextPath}/admin/usuarios" class="filter-bar">
                    <div style="flex:1;">
                        <label>Filtrar por Rol:</label>
                        <select name="fRol" style="margin-bottom:0;">
                            <option value="">Todos</option>
                            <option value="USER" ${param.fRol eq 'USER' ? 'selected':''}>Usuario</option>
                            <option value="ADMIN" ${param.fRol eq 'ADMIN' ? 'selected':''}>Admin</option>
                        </select>
                    </div>
                    <div style="flex:1;">
                        <label>Filtrar por Entidad:</label>
                        <input type="text" name="fEntidad" value="${param.fEntidad}" placeholder="Cód. Entidad" style="margin-bottom:0;">
                    </div>
                    <button type="submit" style="padding: 8px 15px; cursor:pointer;">🔍 Filtrar</button>
                    <a href="${pageContext.request.contextPath}/admin/usuarios" style="padding: 8px 15px; text-decoration:none; background:#ccc; color:black; border-radius:4px; font-size:0.85em;">Limpiar</a>
                </form>

                <div class="card" style="padding:0; overflow:hidden;">
                    <table>
                        <thead>
                            <tr>
                                <th>Nombre</th>
                                <th>Usuario</th>
                                <th>Rol</th>
                                <th>Entidades</th>
                                <th style="text-align:center;">Acciones</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="u" items="${usuarios}">
                                <tr>
                                    <td><strong>${u.nombre}</strong></td>
                                    <td>${u.email}</td>
                                    <td><span style="font-size:0.8em; padding:2px 6px; border-radius:4px; background:${u.rol eq 'ADMIN'?'#fde7e9':'#dff6dd'}">${u.rol}</span></td>
                                    <td><small>${u.entidadesRestringidas}</small></td>
                                    <td style="text-align:center; white-space:nowrap;">
                                        <button type="button" onclick="abrirEditar('${u.id}','${u.nombre}','${u.email}','${u.rol}','${u.entidadesRestringidas}')" style="border:none; background:none; cursor:pointer; font-size:1.1em;" title="Editar">✏️</button>
                                        <button type="button" onclick="confirmarEliminar('${u.id}', '${u.nombre}')" style="border:none; background:none; cursor:pointer; font-size:1.1em; margin-left:10px;" title="Eliminar">🗑️</button>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty usuarios}">
                                <tr><td colspan="5" style="text-align:center; padding:15px; color:#999;">No se encontraron usuarios con los filtros aplicados.</td></tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <form id="formEliminar" action="${pageContext.request.contextPath}/admin/usuarios" method="post" style="display:none;">
        <input type="hidden" name="action" value="eliminar">
        <input type="hidden" name="id" id="del_id">
    </form>

    <div id="modalEdit" class="modal">
        <div class="modal-content">
            <h3>Modificar Usuario</h3>
            <form action="${pageContext.request.contextPath}/admin/usuarios" method="post">
                <input type="hidden" name="action" value="actualizar">
                <input type="hidden" name="id" id="m_id">
                
                <label>Nombre:</label>
                <input type="text" name="nombre" id="m_nombre" required>
                
                <label>Usuario:</label>
                <input type="text" name="email" id="m_email" readonly style="background:#eee;">
                
                <label>Contraseña (dejar vacío para no cambiar):</label>
                <input type="password" name="password">
                
                <label>Rol:</label>
                <select name="rol" id="m_rol">
                    <option value="USER">USER</option>
                    <option value="ADMIN">ADMIN</option>
                </select>
                
                <label>Entidades:</label>
                <input type="text" name="codbas" id="m_codbas">
                
                <button type="submit" class="btn-save">Actualizar</button>
                <button type="button" onclick="cerrarModal()" style="width:100%; margin-top:10px; border:none; padding:8px; cursor:pointer; background:#ccc;">Cancelar</button>
            </form>
        </div>
    </div>

    <script>
        function abrirEditar(id, nom, user, rol, ent) {
            document.getElementById('m_id').value = id;
            document.getElementById('m_nombre').value = nom;
            document.getElementById('m_email').value = user;
            document.getElementById('m_rol').value = rol;
            document.getElementById('m_codbas').value = ent;
            document.getElementById('modalEdit').style.display = 'block';
        }
        function cerrarModal() { document.getElementById('modalEdit').style.display = 'none'; }

        function confirmarEliminar(id, nombre) {
            if (confirm('¿Estás seguro de que deseas eliminar al usuario ' + nombre + '?')) {
                document.getElementById('del_id').value = id;
                document.getElementById('formEliminar').submit();
            }
        }
    </script>
</body>
</html>