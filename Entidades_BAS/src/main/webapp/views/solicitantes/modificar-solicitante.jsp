<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page import="org.bas.sevilla.util.RelacionesUtil" %>
<%@ page import="org.bas.sevilla.util.PaisesUtil" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Expediente - BAS</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f4f7f9; margin: 0; }
        .container { max-width: 1100px; margin: 20px auto; background: white; padding: 25px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .grid { display: grid; grid-template-columns: 1fr 1fr; gap: 30px; margin-top: 20px; }
        .card { border: 1px solid #e0e0e0; padding: 20px; border-radius: 6px; background: #fafafa; }
        h3 { margin-top: 0; color: #0078d4; border-bottom: 2px solid #0078d4; padding-bottom: 8px; }
        label { display: block; font-weight: bold; margin-bottom: 4px; font-size: 0.85em; color: #444; }
        input, select { width: 100%; padding: 8px; margin-bottom: 12px; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; }
        .btn-save { background: #107c41; color: white; border: none; padding: 12px; cursor: pointer; width: 100%; font-weight: bold; border-radius: 4px; }
        .btn-blue { background: #0078d4; color: white; border: none; padding: 10px; cursor: pointer; width: 100%; font-weight: bold; border-radius: 4px; }
        .btn-back { background: #605e5c; color: white; text-decoration: none; padding: 8px 15px; border-radius: 4px; font-size: 0.85em; font-weight: bold; display: inline-flex; align-items: center; gap: 5px; }
        .btn-back:hover { background: #323130; }
        table { width: 100%; border-collapse: collapse; font-size: 0.85em; margin-top: 10px; background: white; }
        th, td { text-align: left; padding: 10px; border-bottom: 1px solid #ddd; }
        .badge { padding: 3px 8px; border-radius: 10px; font-size: 0.8em; font-weight: bold; }
        .badge-regular { background: #dff6dd; color: #107c10; }
        .badge-irregular { background: #fde7e9; color: #d83b01; }
        
        .modal { display: none; position: fixed; z-index: 1000; left: 0; top: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.6); }
        .modal-content { background: white; margin: 5% auto; padding: 25px; width: 500px; border-radius: 8px; box-shadow: 0 5px 15px rgba(0,0,0,0.3); }
        .modal-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 10px; }
    </style>
</head>
<body>
    <%@ include file="/views/common/header.jsp" %>

    <div class="container">
        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 15px;">
            <div style="display: flex; align-items: center; gap: 15px;">
                <a href="${pageContext.request.contextPath}/solicitantes" class="btn-back">
                    ⬅ Volver al Listado
                </a>
                <h2 style="margin:0; color:#333;">Ficha de Unidad de Convivencia</h2>
            </div>
            <span style="background: #0078d4; color:white; padding: 6px 15px; border-radius: 20px; font-size: 0.85em;">
                ID SharePoint: ${solicitante.id}
            </span>
        </div>
        
        <hr style="border: 0; border-top: 1px solid #eee; margin: 10px 0 20px 0;">

        <div class="grid">
            <div class="card">
                <h3>Datos del Titular</h3>
                <form action="${pageContext.request.contextPath}/solicitantes" method="post">
                    <input type="hidden" name="action" value="actualizar">
                    <input type="hidden" name="id" value="${solicitante.id}">

                    <label>Nombre y Apellidos:</label>
                    <input type="text" name="nombre" value="${solicitante.nombre}" required>

                    <div style="display: flex; gap: 10px;">
                        <div style="flex: 2;"><label>DNI/NIE:</label><input type="text" name="dni" value="${solicitante.dni}" required></div>
                        <div style="flex: 1;"><label>Edad:</label><input type="number" name="edad" value="${solicitante.edad}" required></div>
                        <div style="flex: 1;"><label>Sexo:</label>
                            <select name="sexo">
                                <option value="H" ${solicitante.sexo eq 'H'?'selected':''}>H</option>
                                <option value="M" ${solicitante.sexo eq 'M'?'selected':''}>M</option>
                            </select>
                        </div>
                    </div>

                    <div style="display: flex; gap: 10px;">
                        <div style="flex: 1;"><label>Situación Adm.:</label>
                            <select name="situacion">
                                <option value="regular" ${solicitante.situacion eq 'regular'?'selected':''}>Regular</option>
                                <option value="irregular" ${solicitante.situacion eq 'irregular'?'selected':''}>Irregular</option>
                            </select>
                        </div>
                        <div style="flex: 1;"><label>Nacionalidad:</label>
                            <select name="nacionalidad">
                                <c:forEach var="p" items="<%= PaisesUtil.obtenerNacionalidades() %>">
                                    <option value="${p}" ${solicitante.nacionalidad eq p ? 'selected':''}>${p}</option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>

                    <label>Entidad de Gestión:</label>
                    <select name="idEntidad">
                        <c:forEach var="ent" items="${entidades}">
                            <option value="${ent.codigo}" ${solicitante.idEntidad eq ent.codigo ? 'selected' : ''}>
                                ${ent.codigo} - ${ent.nombre}
                            </option>
                        </c:forEach>
                    </select>

                    <button type="submit" class="btn-save">💾 Guardar Cambios Titular</button>
                </form>
            </div>

            <div class="card">
                <h3>Personas Convivientes</h3>
                <div style="max-height: 180px; overflow-y: auto; border: 1px solid #eee; background: white; margin-bottom:15px;">
                    <table>
                        <thead><tr><th>Nombre</th><th>Relación</th><th>Sit.</th><th style="text-align:center;">Acción</th></tr></thead>
                        <tbody>
                            <c:forEach var="ben" items="${beneficiarios}">
                                <tr>
                                    <td><strong>${ben.nombre}</strong></td>
                                    <td>${ben.relacion}</td>
                                    <td><span class="badge ${ben.situacion eq 'irregular'?'badge-irregular':'badge-regular'}">${ben.situacion}</span></td>
                                    <td style="text-align:center;">
                                        <button type="button" onclick="abrirEditar('${ben.id}','${ben.nombre}','${ben.dni}','${ben.sexo}','${ben.relacion}','${ben.situacion}','${ben.fechaNacimiento}','${ben.nacionalidad}')" style="border:none; background:none; cursor:pointer;">✏️</button>
                                        <a href="${pageContext.request.contextPath}/beneficiarios?action=eliminar&id=${ben.id}&idSolicitante=${solicitante.id}" onclick="return confirm('¿Eliminar?')">🗑️</a>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty beneficiarios}">
                                <tr><td colspan="4" style="text-align:center; padding:15px; color:#999;">Sin convivientes registrados.</td></tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>

                <div style="padding: 15px; background: #f3f2f1; border-radius: 6px; border: 1px solid #e1dfdd;">
                    <h4 style="margin:0 0 10px 0;">➕ Añadir Conviviente</h4>
                    <form action="${pageContext.request.contextPath}/beneficiarios" method="post">
                        <input type="hidden" name="action" value="alta"><input type="hidden" name="idSolicitante" value="${solicitante.id}">
                        
                        <label>Nombre completo:</label>
                        <input type="text" name="nombre" required>
                        
                        <div class="modal-grid">
                            <div><label>DNI/NIE:</label><input type="text" name="dni"></div>
                            <div><label>Sexo:</label><select name="sexo"><option value="H">H</option><option value="M">M</option></select></div>
                            <div><label>Relación:</label>
                                <select name="relacion">
                                    <c:forEach var="r" items="<%= RelacionesUtil.obtenerTiposRelacion() %>"><option value="${r}">${r}</option></c:forEach>
                                </select>
                            </div>
                            <div><label>Nacionalidad:</label>
                                <select name="nacionalidad">
                                    <c:forEach var="p" items="<%= PaisesUtil.obtenerNacionalidades() %>"><option value="${p}" ${p eq 'España'?'selected':''}>${p}</option></c:forEach>
                                </select>
                            </div>
                            <div><label>Situación:</label><select name="situacion"><option value="regular">Regular</option><option value="irregular">Irregular</option></select></div>
                            <div><label>F. Nacimiento:</label><input type="date" name="fechaNacimiento" required></div>
                        </div>
                        <button type="submit" class="btn-blue">Registrar</button>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <div id="modalEditar" class="modal">
        <div class="modal-content">
            <h3>Editar Conviviente</h3>
            <form action="${pageContext.request.contextPath}/beneficiarios" method="post">
                <input type="hidden" name="action" value="actualizar">
                <input type="hidden" name="id" id="m_id">
                <input type="hidden" name="idSolicitante" value="${solicitante.id}">
                
                <label>Nombre:</label>
                <input type="text" name="nombre" id="m_nombre" required>
                
                <div class="modal-grid">
                    <div><label>DNI/NIE:</label><input type="text" name="dni" id="m_dni"></div>
                    <div><label>Sexo:</label><select name="sexo" id="m_sexo"><option value="H">H</option><option value="M">M</option></select></div>
                    <div><label>Relación:</label>
                        <select name="relacion" id="m_relacion">
                            <c:forEach var="r" items="<%= RelacionesUtil.obtenerTiposRelacion() %>"><option value="${r}">${r}</option></c:forEach>
                        </select>
                    </div>
                    <div><label>Nacionalidad:</label>
                        <select name="nacionalidad" id="m_nacionalidad">
                            <c:forEach var="p" items="<%= PaisesUtil.obtenerNacionalidades() %>"><option value="${p}">${p}</option></c:forEach>
                        </select>
                    </div>
                    <div><label>Situación:</label><select name="situacion" id="m_situacion"><option value="regular">Regular</option><option value="irregular">Irregular</option></select></div>
                    <div><label>F. Nacimiento:</label><input type="date" name="fechaNacimiento" id="m_fecha" required></div>
                </div>
                
                <button type="submit" class="btn-save">Actualizar Datos</button>
                <button type="button" onclick="cerrarModal()" style="width:100%; margin-top:10px; background:#ccc; border:none; padding:8px; border-radius:4px; cursor:pointer;">Cancelar</button>
            </form>
        </div>
    </div>

    <script>
        function abrirEditar(id, nom, dni, sexo, rel, sit, fec, nac) {
            document.getElementById('m_id').value = id;
            document.getElementById('m_nombre').value = nom;
            document.getElementById('m_dni').value = dni;
            document.getElementById('m_sexo').value = sexo;
            document.getElementById('m_relacion').value = rel;
            document.getElementById('m_situacion').value = sit;
            document.getElementById('m_fecha').value = fec;
            document.getElementById('m_nacionalidad').value = nac;
            document.getElementById('modalEditar').style.display = 'block';
        }
        function cerrarModal() { document.getElementById('modalEditar').style.display = 'none'; }
    </script>
</body>
</html>