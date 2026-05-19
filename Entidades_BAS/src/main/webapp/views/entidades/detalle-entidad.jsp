<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Detalle de Entidad - BAS</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background-color: #f4f7f9; margin: 0; }
        .container { max-width: 1000px; margin: 30px auto; background: white; padding: 25px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        h2, h3 { margin: 0; color: #0078d4; }
        .btn { display: inline-block; padding: 8px 16px; border-radius: 4px; text-decoration: none; font-weight: bold; font-size: 0.9em; }
        .btn-secondary { background: #666; color: white; }
        .ficha-tecnica { background: #fafafa; border: 1px solid #e0e0e0; padding: 20px; border-radius: 6px; margin-top: 15px; display: grid; grid-template-columns: 1fr 1fr; gap: 15px; }
        .ficha-item { font-size: 0.95em; }
        .ficha-item span { font-weight: bold; color: #555; display: block; font-size: 0.85em; text-transform: uppercase; }
        table { width: 100%; border-collapse: collapse; margin-top: 15px; font-size: 0.85em; }
        th, td { text-align: left; padding: 10px; border-bottom: 1px solid #ddd; }
        th { background: #f2f2f2; color: #333; }
        .badge { padding: 2px 6px; border-radius: 4px; font-size: 0.85em; font-weight: bold; }
        .badge-alta { background: #dff6dd; color: #107c10; }
        .badge-baja { background: #fde7e9; color: #d83b01; }
    </style>
</head>
<body>
    <%@ include file="/views/common/header.jsp" %>

    <div class="container">
        <div style="display: flex; justify-content: space-between; align-items: center; border-bottom: 2px solid #0078d4; padding-bottom: 10px;">
            <h2>Ficha Detallada de la Entidad</h2>
            <a href="${pageContext.request.contextPath}/admin/entidades" class="btn btn-secondary">⬅️ Volver al Listado</a>
        </div>

        <div class="ficha-tecnica">
            <div class="ficha-item">
                <span>Código de la Delegación (CODBAS)</span>
                <strong style="font-size: 1.2em; color: #0078d4;">${entidad.codigo}</strong>
            </div>
            <div class="ficha-item">
                <span>Razón Social / Nombre Oficial</span>
                <strong style="font-size: 1.2em;">${entidad.nombre}</strong>
            </div>
            <div class="ficha-item">
                <span>ID Único SharePoint</span>
                <code style="background: #eee; padding: 2px 6px; border-radius:3px;">${entidad.id}</code>
            </div>
            <div class="ficha-item">
                <span>Estado de Acceso</span>
                <span class="badge badge-alta" style="display:inline-block; margin-top:5px;">CONECTADO</span>
            </div>
        </div>

        <div style="margin-top: 35px;">
            <h3>Solicitantes Registrados en esta Delegación</h3>
            <p style="color:#666; font-size:0.9em; margin-top:5px;">A continuación se muestran las personas dadas de alta cuyo expediente pertenece a este código de entidad.</p>
            
            <table>
                <thead>
                    <tr>
                        <th>DNI / NIE</th>
                        <th>Nombre del Solicitante</th>
                        <th>Nacionalidad</th>
                        <th>Situación</th>
                        <th>Fecha de Baja</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="sol" items="${solicitantes}">
                        <tr>
                            <td><strong>${sol.dni}</strong></td>
                            <td>${sol.nombre}</td>
                            <td>${sol.nacionalidad}</td>
                            <td>
                                <span class="badge ${sol.situacion eq 'BAJA' ? 'badge-baja' : 'badge-alta'}">
                                    ${sol.situacion.toUpperCase()}
                                </span>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${not empty sol.fechaBaja}">
                                        <span style="color:#d83b01;">${sol.fechaBaja}</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span style="color:#999; font-style:italic;">Activo</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty solicitantes}">
                        <tr>
                            <td colspan="5" style="text-align: center; padding: 25px; color: #999; font-style: italic;">
                                No hay ningún solicitante registrado bajo el código de entidad ${entidad.codigo}.
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>