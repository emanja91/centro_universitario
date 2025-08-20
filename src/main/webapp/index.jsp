<%-- 
    Document   : index
    Created on : 18/08/2025, 2:19:31 p. m.
    Author     : manja
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sistema de Información Académica SIA | Ingreso al Sistema</title>
<style>
    body { font-family: sans-serif; display: flex; justify-content: center; align-items: center; height: 100vh; background-color: #f0f0f0; }
    .login-container { padding: 20px; border: 1px solid #ccc; border-radius: 8px; background-color: white; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
    input { display: block; margin-bottom: 10px; padding: 8px; width: 250px; }
    button { padding: 10px; width: 100%; cursor: pointer; }
    .error { color: red; font-size: 0.9em; }
</style>
</head>
<body style="background:#FFE7BA;">
    <div class="login-container">
        <h2>Iniciar Sesión</h2>
        <form action="LoginServlet" method="post">
            <label for="usuario">Usuario:</label>
            <input type="text" id="usuario" name="usuario" placeholder="Digite su usuario" required>
            
            <label for="clave">Contraseña:</label>
            <input type="password" id="clave" name="clave" placeholder="Digite su clave de acceso" required>
            
            <button type="submit">Ingresar</button>
        </form>
        
        <%-- Mostrar mensaje de error si existe --%>
        <% if (request.getParameter("error") != null) { %>
            <p class="error">Usuario o contraseña incorrectos.</p>
            <% } else if (request.getParameter("estado") != null && request.getParameter("estado").equals("cerrado")) { %>
    <p class="exito">¡Has cerrado la sesión correctamente!</p>
<% } %>
    </div>
</body>
</html>