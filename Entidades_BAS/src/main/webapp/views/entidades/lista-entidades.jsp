<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Mis Entidades - BAS</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background-color: #f4f7f9; margin: 0; }
        .container { max-width: 1000px; margin: 30px auto; background: white; padding: 25px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        h2 { margin: 0; color: #0078d4; }
        .btn { display: inline-block; padding: 8px 16px; border-radius: 4px; text-decoration: none; font-weight: bold; font-size: 0.9em; text-align: center; border: none; cursor: pointer; }
        .btn-secondary { background: #666; color: white; }
        .btn-primary { background: #0078d4; color: white; }
        .btn-primary:hover { background: #005a9e; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; font-size: 0.9em; }
        th, td { text-align: left; padding: 12px; border-bottom: 1px solid #ddd; }
        th { background: #f8f9fa; color: #333; }
        tr:hover { background-color: #f9f9f9; }
    </style>
</head>
<body>
    <%@ include file="/views/common/header.jsp" %>

    <div class="container">
        <div style="display: flex; justify-content: space-between; align-items: center; border-bottom: 2px solid #0078d4; padding-bottom: 10px; margin-bottom: 15px;">
            <h2>Listado de Entidades Autorizadas</h2>
            <a href="${pageContext.request.contextPath}/menu" class="btn btn-secondary">🏠 Menú</a>
        </div>
        
        <p style="color: #666;">Mostrando las delegaciones de la entidad basadas en sus permisos de acceso asignados.</p>

        <table>
            <thead>
                <tr>
                    <th>ID Interno</th>
                    <th>Código Entidad</th>
                    <th>Nombre / Razón Social</th>
                    <th style="text-align: center;">Acciones</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="entidad" items="${listaEntidades}">
                    <tr>
                        <td><span style="color:#888; font-family:monospace;">${entidad.id}</span></td>
                        <td><strong style="color: #0078d4;">${entidad.codigo}</strong></td>
                        <td>${entidad.nombre}</td>
                        <td style="text-align: center;">
                            <form action="${pageContext.request.contextPath}/admin/entidades" method="post" style="margin:0;">
                                <input type="hidden" name="action" value="detalle">
                                <input type="hidden" name="id" value="${entidad.id}">
                                <button type="submit" class="btn btn-primary" style="padding: 5px 12px; font-size: 0.85em;">Ver Detalle 👁️</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty listaEntidades}">
                    <tr>
                        <td colspan="4" style="text-align: center; padding: 40px; color: #888;">
                            ⚠️ No tiene ninguna entidad asignada en su perfil de usuario o no se encontraron resultados.
                        </td>
                    </tr>
                </c:if>
            </tbody>
        </table>
    </div>
</body>
</html>