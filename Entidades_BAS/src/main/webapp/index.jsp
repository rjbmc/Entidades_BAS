<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Acceso - Banco de Alimentos</title>
    <style>
        body { font-family: sans-serif; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; background-color: #f4f4f4; }
        .card { background: white; padding: 2rem; border-radius: 8px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); width: 320px; }
        h1 { color: #0056b3; margin-top: 0; }
        input { display: block; width: 100%; margin: 10px 0; padding: 8px; box-sizing: border-box; }
        button { background: #0056b3; color: white; border: none; padding: 10px; width: 100%; cursor: pointer; border-radius: 4px; font-weight: bold; }
    </style>
</head>
<body>

     <div class="card">
        <%@ include file="/views/common/header.jsp" %>
        
        <div style="text-align: center; margin-bottom: 20px;">
            <h1>Entidades</h1>
            <p style="color: #666; font-size: 0.95em;">Introduce tus credenciales para continuar:</p>
        </div>
        
        <form action="${pageContext.request.contextPath}/login" method="post">
            <input type="text" name="email" placeholder="Código de Usuario" required>
            <input type="password" name="password" placeholder="Contraseña" required>
            <button type="submit">Entrar</button>
        </form>
    </div>
</body>
</html>