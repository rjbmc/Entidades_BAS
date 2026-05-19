<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        margin: 0;
        padding: 0;
        background-color: #f3f2f1;
        color: #323130;
    }
    .navbar {
        background-color: #0078d4;
        color: white;
        padding: 10px 20px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    .navbar-brand-container {
        display: flex;
        align-items: center;
        gap: 15px;
    }
    .navbar-logo {
        height: 50px;
        width: auto;
        background-color: white;
        padding: 4px;
        border-radius: 4px;
        box-sizing: border-box;
    }
    .navbar-title {
        font-size: 1.3rem;
        font-weight: bold;
    }
    .container {
        margin: 20px auto;
        padding: 20px;
        background-color: white;
        border-radius: 4px;
        box-shadow: 0 0 10px rgba(0,0,0,0.05);
    }
    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 15px;
    }
    th, td {
        padding: 10px;
        text-align: left;
        border-bottom: 1px solid #edebe9;
    }
    th {
        background-color: #f3f2f1;
        font-weight: 600;
    }
    .btn {
        padding: 8px 16px;
        border-radius: 4px;
        border: none;
        cursor: pointer;
        font-weight: 600;
        font-size: 0.9em;
    }
    .btn-primary { background-color: #0078d4; color: white; }
    .btn-primary:hover { background-color: #106ebe; }
    .btn-secondary { background-color: #f3f2f1; color: #323130; border: 1px solid #8a8886; }
    .btn-secondary:hover { background-color: #edebe9; }
    .btn-danger { background-color: #a80000; color: white; }
    .btn-danger:hover { background-color: #b81b1b; }
    .user-info { font-size: 0.9rem; }

    /* REGLA CONTEXTUAL: Si el header se incluye dentro del login (.card), se adapta */
    .card .navbar {
        background-color: transparent;
        box-shadow: none;
        padding: 0;
        margin-bottom: 15px;
        display: block; /* Rompe el flex a los lados */
    }
    .card .navbar-brand-container {
        justify-content: center; /* Centra el logo horizontalmente */
    }
    .card .navbar-logo {
        display: block;
        margin: 0 auto; /* Asegura el centrado absoluto */
        height: 60px;   /* Un pelín más grande en el login para que luzca el nombre */
    }
</style>

<div class="navbar">
    <div class="navbar-brand-container">
        <img src="${pageContext.request.contextPath}/img/Logotipo-fundacion-banco-de-alimentos-de-sevilla.png" 
             alt="Logo Banco de Alimentos de Sevilla" 
             class="navbar-logo">
    </div>
    <div class="user-info">
        <c:if test="${not empty sessionScope.usuario}">
            👤 <strong><c:out value="${sessionScope.usuario.nombre}"/></strong> 
            [<c:out value="${sessionScope.usuario.rol}"/>]
        </c:if>
    </div>
</div>