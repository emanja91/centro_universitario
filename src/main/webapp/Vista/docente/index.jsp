<%-- 
    Document   : index
    Created on : 18/08/2025, 3:14:43 p. m.
    Author     : manja
--%>

<%@page import="Modelo.Usuario"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Proteger la página: si no hay sesión, redirigir al login
    Usuario usuarioLogueado = (Usuario) session.getAttribute("usuario");
    if (usuarioLogueado == null || usuarioLogueado.getRol() != 1) {
        response.sendRedirect(request.getContextPath()+"index.jsp?error=acceso");
        return;
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr" crossorigin="anonymous">
        <title>JSP Page</title>
    </head>
    <body>
        h1>Bienvenido, docente: <%= usuarioLogueado.getNombre() %></h1>
    <p>Este es el panel exclusivo para docente.</p>
    <a href="index.jsp">Cerrar Sesión</a>
    </body>
</html>
