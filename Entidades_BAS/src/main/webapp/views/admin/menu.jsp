<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Menú Principal - Banco de Alimentos</title>
</head>
<body>
    <%@ include file="/views/common/header.jsp" %>

    <div class="container" style="max-width: 900px; margin-top: 40px;">
        <div style="background: #fdfdfd; padding: 30px; border: 1px solid #e0e0e0; border-radius: 8px; box-shadow: 0 4px 6px rgba(0,0,0,0.05);">
            
            <h2>Panel de Control Principal</h2>
            <p style="color: #666; margin-bottom: 30px;">
                Bienvenido al sistema de gestión. Seleccione una de las siguientes opciones para comenzar a trabajar.
            </p>
            
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 20px;">
                
                <div style="border: 1px solid #ddd; border-radius: 6px; padding: 20px; background: #fff;">
                    <h3 style="color: #0078d4; margin-top: 0;">🏢 Mi Entidad</h3>
                    <p style="color: #555; font-size: 0.9em; min-height: 40px;">Consulte la información del padrón de entidades y listados generales autorizados.</p>
                    <a href="${pageContext.request.contextPath}/admin/entidades" class="btn btn-primary" style="display: block; text-align: center; margin-top: 15px;">
                        Ver Entidades
                    </a>
                </div>

                <div style="border: 1px solid #ddd; border-radius: 6px; padding: 20px; background: #fff;">
                    <h3 style="color: #107c41; margin-top: 0;">👥 Familias / Solicitantes</h3>
                    <p style="color: #555; font-size: 0.9em; min-height: 40px;">Gestione las altas, bajas y listados de las unidades familiares asignadas a su ENTIDAD.</p>
                    <a href="${pageContext.request.contextPath}/solicitantes" class="btn btn-primary" style="display: block; text-align: center; margin-top: 15px; background-color: #107c41;">
                        Gestionar Solicitantes
                    </a>
                </div>

                <c:if test="${sessionScope.usuario.rol == 'ADMIN'}">
                    <div style="border: 1px solid #fbc2c4; border-radius: 6px; padding: 20px; background: #fdf2f2; grid-column: span 1;">
                        <h3 style="color: #a80000; margin-top: 0;">⚙️ Administración</h3>
                        <p style="color: #555; font-size: 0.9em; min-height: 40px;">Acceso restringido para la creación y control de cuentas de usuarios de la aplicación.</p>
                        <a href="${pageContext.request.contextPath}/admin/usuarios" class="btn btn-danger" style="display: block; text-align: center; margin-top: 15px;">
                            Administrar Usuarios
                        </a>
                    </div>
                </c:if>

            </div>

            <div style="margin-top: 40px; padding-top: 15px; border-top: 1px solid #eee; display: flex; justify-content: space-between; align-items: center; font-size: 0.9em; color: #666;">
                <div>
                    Conectado como: <strong style="color: #333;"><c:out value="${sessionScope.usuario.email}" /></strong> 
                    <span style="margin-left: 10px; padding: 2px 6px; background: #eee; border-radius: 4px; font-size: 0.85em;">
                        Rol: <c:out value="${sessionScope.usuario.rol}" />
                    </span>
                    <c:if test="${not empty sessionScope.usuario.entidadesRestringidas and sessionScope.usuario.entidadesRestringidas != 'null'}">
                        <span style="margin-left: 5px; padding: 2px 6px; background: #e1dfdd; border-radius: 4px; font-size: 0.85em; color: #323130;">
                            Ámbito: <c:out value="${sessionScope.usuario.entidadesRestringidas}" />
                        </span>
                    </c:if>
                </div>
                <div>
                    <a href="${pageContext.request.contextPath}/logout" style="color: #a80000; text-decoration: none; font-weight: bold;">
                        ❌ Cerrar Sesión
                    </a>
                </div>
            </div>

        </div>
    </div>
</body>
</html>