<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%-- Importamos la utilidad por si fuera necesario acceder directamente, 
     aunque si ya está en sesión usaremos el objeto de sesión --%>
<%@ page import="org.bas.sevilla.util.PaisesUtil" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Nuevo Solicitante - BAS</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f4f7f9; margin: 0; }
        .container { max-width: 650px; margin: 40px auto; padding: 30px; background-color: white; box-shadow: 0 2px 15px rgba(0,0,0,0.1); border-radius: 8px; }
        h2 { color: #0078d4; margin-top: 0; border-bottom: 2px solid #0078d4; padding-bottom: 10px; }
        .form-group { margin-bottom: 20px; }
        label { display: block; margin-bottom: 8px; font-weight: 600; color: #333; }
        input[type="text"], input[type="number"], select { 
            width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; font-size: 14px;
        }
        .row { display: flex; gap: 20px; }
        .col { flex: 1; }
        .btn-group { display: flex; gap: 10px; margin-top: 30px; }
        .btn { flex: 1; padding: 12px; border-radius: 4px; text-decoration: none; font-weight: 600; cursor: pointer; border: none; text-align: center; }
        .btn-save { background-color: #107c10; color: white; }
        .btn-save:hover { background-color: #0b5a0b; }
        .btn-cancel { background-color: #666; color: white; }
        .btn-cancel:hover { background-color: #444; }
        .info-text { font-size: 0.85em; color: #666; margin-top: 5px; }
    </style>
</head>
<body>
    <%@ include file="/views/common/header.jsp" %>

    <div class="container">
        <h2>Alta de Nuevo Solicitante</h2>
        <form action="${pageContext.request.contextPath}/solicitantes" method="post">
            <%-- Acción para el controlador --%>
            <input type="hidden" name="action" value="insertar">

            <div class="form-group">
                <label for="dni">DNI / NIE / Pasaporte:</label>
                <input type="text" id="dni" name="dni" required placeholder="Ej: 12345678Z">
            </div>

            <div class="form-group">
                <label for="nombre">Nombre y Apellidos:</label>
                <input type="text" id="nombre" name="nombre" required placeholder="Nombre completo">
            </div>

            <div class="row">
                <div class="form-group col">
                    <label for="edad">Edad:</label>
                    <input type="number" id="edad" name="edad" min="0" max="115" required>
                </div>
                
                <div class="form-group col">
                    <label for="situacion">Situación Administrativa:</label>
                    <select id="situacion" name="situacion" required>
                        <option value="regular" selected>Regular</option>
                        <option value="irregular">Irregular</option>
                    </select>
                </div>
            </div>

            <div class="form-group">
                <label for="nacionalidad">Nacionalidad:</label>
                <select id="nacionalidad" name="nacionalidad" required>
                    <option value="" disabled selected>Seleccione la nacionalidad...</option>
                    <%-- Usamos la lista que ya tienes cargada en sesión --%>
                    <c:forEach var="pais" items="<%= PaisesUtil.obtenerNacionalidades() %>">
                        <option value="${pais}">${pais}</option>
                    </c:forEach>
                </select>
            </div>

            <div class="form-group">
                <label for="idEntidad">Entidad Asignada:</label>
                <select id="idEntidad" name="idEntidad" required>
                    <c:forEach var="ent" items="${entidades}">
                        <option value="${ent.codigo}">${ent.codigo} - ${ent.nombre}</option>
                    </c:forEach>
                </select>
                <p class="info-text">El registro será visible para los usuarios de esta entidad.</p>
            </div>

            <div class="btn-group">
                <button type="submit" class="btn btn-save">💾 Registrar Solicitante</button>
                <a href="${pageContext.request.contextPath}/solicitantes" class="btn btn-cancel">Cancelar</a>
            </div>
        </form>
    </div>
</body>
</html>