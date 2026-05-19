<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%-- Importamos la clase de utilidad para tener acceso a la lista de relaciones --%>
<%@ page import="org.bas.sevilla.util.RelacionesUtil" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Unidad de Convivencia - Beneficiarios BAS</title>
    <style>
        table { width: 100%; border-collapse: collapse; margin-top: 15px; background: white; border: 1px solid #eee; }
        th, td { padding: 12px; text-align: left; border-bottom: 1px solid #eee; }
        th { background-color: #f8f9fa; color: #333; }
        .btn { padding: 8px 15px; border-radius: 4px; text-decoration: none; display: inline-block; cursor: pointer; border: none; font-size: 0.9em; text-align: center; }
        .btn-primary { background-color: #0078d4; color: white; }
        .btn-secondary { background-color: #666; color: white; }
        .btn-danger { background-color: #d83b01; color: white; }
        input, select { width:100%; padding:8px; border:1px solid #ccc; border-radius:4px; box-sizing: border-box; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; color: #444; }
    </style>
</head>
<body>
    <%@ include file="/views/common/header.jsp" %>

    <div class="container" style="max-width: 1200px; margin: 0 auto; padding: 20px;">
        <h2>Gestión de la Unidad de Convivencia</h2>
        <p style="color:#666;">Administración de los <strong>beneficiarios</strong> vinculados al expediente.</p>
        <hr>

        <div style="display: flex; gap: 30px; flex-wrap: wrap; margin-top: 20px;">
            
            <div style="flex: 1; min-width: 320px; background: #fdfdfd; padding: 20px; border: 1px solid #eee; border-radius: 6px;">
                <h3 style="margin-top:0; color: #0078d4;">Añadir Beneficiario</h3>
                <form action="${pageContext.request.contextPath}/beneficiarios" method="post">
                    <input type="hidden" name="idSolicitante" value="${idSolicitante}">

                    <div class="form-group">
                        <label>NIF / NIE:</label>
                        <input type="text" name="dni" required>
                    </div>

                    <div class="form-group">
                        <label>Nombre Completo:</label>
                        <input type="text" name="nombre" required>
                    </div>

                    <div class="form-group">
                        <label>Parentesco / Relación:</label>
                        <select name="relacion" required>
                            <option value="" disabled selected>Seleccione relación...</option>
                            <%-- Iteramos sobre la lista oficial de RelacionesUtil --%>
                            <c:forEach var="rel" items="<%= RelacionesUtil.obtenerTiposRelacion() %>">
                                <option value="${rel}">${rel}</option>
                            </c:forEach>
                        </select>
                    </div>
                    
					<div class="form-group">
					    <label>Situación Administrativa:</label>
					    <select name="situacion" required>
					        <option value="regular">Regular</option>
					        <option value="irregular">Irregular</option>
					    </select>
					</div>
					
                    <div class="form-group">
                        <label>Sexo:</label>
                        <select name="sexo" required>
                            <option value="" disabled selected>Seleccione...</option>
                            <option value="H">Hombre</option>
                            <option value="M">Mujer</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label>Fecha de Nacimiento:</label>
                        <input type="date" name="fechaNacimiento" required>
                    </div>

                    <button type="submit" class="btn btn-primary" style="width: 100%; font-weight: bold;">
                        💾 Registrar Beneficiario
                    </button>
                </form>
            </div>

            <div style="flex: 2; min-width: 600px;">
                <h3 style="margin-top:0;">Beneficiarios Registrados</h3>
                <table>
                    <thead>
                        <tr>
                            <th>NIF/NIE</th>
                            <th>Nombre</th>
                            <th>Relación</th>
                            <th>F. Nacimiento</th>
                            <th>Situación</th>
                            <th style="text-align:center;">Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="ben" items="${beneficiarios}">
                            <tr>
                                <td><c:out value="${ben.dni}"/></td>
                                <td><strong><c:out value="${ben.nombre}"/></strong></td>
                                <td><c:out value="${ben.relacion}"/></td>
                                <td><c:out value="${ben.fechaNacimiento}"/></td>
                                <td>
								    <c:choose>
								        <c:when test="${ben.situacion eq 'irregular'}">
								            <span style="color: #d83b01; font-weight: bold;">Irregular</span>
								        </c:when>
								        <c:otherwise>
								            <span style="color: #107c10;">Regular</span>
								        </c:otherwise>
								    </c:choose>
								</td>
                                <td style="text-align:center;">
                                    <a href="${pageContext.request.contextPath}/beneficiarios?action=eliminar&id=${ben.id}&idSolicitante=${idSolicitante}" 
                                       class="btn btn-danger" 
                                       onclick="return confirm('¿Eliminar registro?')">
                                        Eliminar
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty beneficiarios}">
                            <tr>
                                <td colspan="5" style="text-align:center; padding:40px; color:#999;">
                                    No hay beneficiarios registrados.
                                </td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>

        <div style="margin-top: 30px; border-top: 1px solid #eee; padding-top: 15px;">
            <a href="${pageContext.request.contextPath}/solicitantes" class="btn btn-secondary">🏠 Volver</a>
        </div>
    </div>
</body>
</html>