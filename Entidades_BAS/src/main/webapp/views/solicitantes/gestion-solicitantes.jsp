<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Gestión de Solicitantes - BAS</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f4f7f9; margin: 0; }
        .container { max-width: 1200px; margin: 20px auto; padding: 20px; background-color: white; box-shadow: 0 2px 10px rgba(0,0,0,0.1); border-radius: 8px; }
        h2 { color: #0078d4; border-bottom: 2px solid #0078d4; padding-bottom: 10px; }
        .toolbar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
        .btn { padding: 8px 16px; border-radius: 4px; text-decoration: none; font-weight: 600; cursor: pointer; border: none; font-size: 14px; }
        .btn-add { background-color: #107c10; color: white; }
        .btn-view { background-color: #0078d4; color: white; }
        .btn-danger { background-color: #d83b01; color: white; }
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th, td { padding: 12px 15px; text-align: left; border-bottom: 1px solid #e0e0e0; }
        th { background-color: #f8f9fa; color: #333; font-weight: 600; }
        tr:hover { background-color: #f1f9ff; }
        .badge { padding: 4px 8px; border-radius: 12px; font-size: 12px; font-weight: bold; }
        .badge-active { background-color: #dff6dd; color: #107c10; }
        .badge-inactive { background-color: #fde7e9; color: #d83b01; }
        form { margin: 0; }
        .entidad-info { cursor: help; border-bottom: 1px dotted #666; }
    </style>
</head>
<body>
    <%@ include file="/views/common/header.jsp" %>

    <div class="container">
        <%-- 1. Calculamos cuántas entidades hay --%>
        <c:set var="numEntidades" value="${fn:length(entidades)}" />

        <div class="toolbar">
            <h2>Listado de Solicitantes</h2>
            <a href="${pageContext.request.contextPath}/solicitantes?action=nuevo" class="btn btn-add">➕ Nuevo Solicitante</a>
        </div>

        <table>
            <thead>
                <tr>
                    <th>DNI/NIE</th>
                    <th>Nombre y Apellidos</th>
                    <th>Edad</th>
                    <th>Nacionalidad</th>
                    <th>Situación</th>
                    <%-- 2. Columna Entidad condicional --%>
                    <c:if test="${numEntidades > 1}">
                        <th>Entidad</th>
                    </c:if>
                    <th>Estado</th>
                    <th style="text-align: center;">Acciones</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="sol" items="${solicitantes}">
                    <tr>
                        <td><strong><c:out value="${sol.dni}"/></strong></td>
                        <td><c:out value="${sol.nombre}"/></td>
                        <td><c:out value="${sol.edad}"/></td>
                        <td><c:out value="${sol.nacionalidad}"/></td>
                        <td>
						    <span class="badge ${sol.situacion eq 'irregular' ? 'badge-inactive' : 'badge-active'}">
						        <c:out value="${sol.situacion}"/>
						    </span>
						</td>
                        <%-- 3. Celda Entidad condicional con Title dinámico --%>
                        <c:if test="${numEntidades > 1}">
                            <td>
                                <c:set var="nombreEntidad" value="Entidad desconocida" />
                                <c:forEach var="ent" items="${entidades}">
                                    <c:if test="${ent.codigo eq sol.idEntidad}">
                                        <c:set var="nombreEntidad" value="${ent.nombre}" />
                                    </c:if>
                                </c:forEach>
                                <span class="entidad-info" title="${nombreEntidad}">
                                    <c:out value="${sol.idEntidad}"/>
                                </span>
                            </td>
                        </c:if>

                        <td>
                            <c:choose>
                                <c:when test="${not empty sol.fechaBaja}">
                                    <span class="badge badge-inactive">BAJA (${sol.fechaBaja})</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge badge-active">ACTIVO</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td style="text-align: center; white-space: nowrap;">
                            <form action="${pageContext.request.contextPath}/beneficiarios" method="post" style="display:inline;">
                                <input type="hidden" name="idSolicitante" value="${sol.id}">
                                <a href="${pageContext.request.contextPath}/solicitantes?action=editar&id=${sol.id}" 
								   class="btn" style="background-color: #ffaa00; color: white;" title="Editar Ficha">
								   📝 Ficha
								</a>
                                <button type="submit" class="btn btn-view">👥 Unidad Familiar</button>
                            </form>
                            <c:if test="${empty sol.fechaBaja}">
                                <a href="${pageContext.request.contextPath}/solicitantes?action=baja&id=${sol.id}" 
                                   class="btn btn-danger" onclick="return confirm('¿Baja?')">Baja</a>
                            </c:if>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
       </div>
       <a href="${pageContext.request.contextPath}/menu" class="btn btn-secondary">🏠 Volver al Menú</a>
</body>
</html>