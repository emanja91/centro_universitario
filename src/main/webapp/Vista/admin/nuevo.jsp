<%-- 
    Document   : nuevo
    Created on : 18/08/2025, 3:45:56 p. m.
    Author     : manja
--%>

<%@page import="Modelo.Usuario"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Proteger la página: si no hay sesión, redirigir al login
    Usuario usuarioLogueado = (Usuario) session.getAttribute("usuario");
    if (usuarioLogueado == null || usuarioLogueado.getRol() != 1) {
        response.sendRedirect(request.getContextPath() + "index.jsp?error=acceso");
        return;
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Sistema Información Académica SIA | Registrar nuevo usuario</title>
    </head>
    <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <!-- Bootstrap Icons -->
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
  <style>
    body {
      min-height: 100vh;
      display: flex;
    }

    /* Sidebar */
    .sidebar {
      min-width: 250px;
      max-width: 250px;
      height: 100vh;
      background-color: #343a40;
      color: white;
      transition: all 0.3s;
      position: fixed;
      top: 0;
      left: 0;
      padding-top: 60px;
    }

    .sidebar.collapsed {
      margin-left: -250px;
    }

    .sidebar a {
      color: white;
      text-decoration: none;
    }

    .sidebar .nav-link:hover {
      background-color: #495057;
    }

    /* Navbar superior */
    .navbar-custom {
      z-index: 1000;
      width: 100%;
    }

    .toggle-btn {
      cursor: pointer;
    }

    /* Contenido principal */
    .content {
      flex-grow: 1;
      padding: 20px;
      transition: margin-left 0.3s;
      margin-left: 250px;
    }

    .content.expanded {
      margin-left: 0;
    }

    /* Cards height uniforme */
    .card h5 {
      font-weight: bold;
    }
  </style>
</head>
<body>

  <!-- Sidebar -->
  <div id="sidebar" class="sidebar d-flex flex-column">
    <h4 class="text-center py-3">Dashboard</h4>
    <ul class="nav flex-column">
      <li class="nav-item">
        <a class="nav-link" data-bs-toggle="collapse" href="#submenu1" role="button" aria-expanded="false" aria-controls="submenu1">
          Gestión de Usuarios
        </a>
        <div class="collapse" id="submenu1">
          <ul class="nav flex-column ms-3">
            <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/UsuarioServlet?accion=nuevo">Agregar Usuario</a></li>
            <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/UsuarioServlet?accion=listar">Listar Usuarios</a></li>
          </ul>
        </div>
      </li>
      <li class="nav-item">
        <a class="nav-link" data-bs-toggle="collapse" href="#submenu2" role="button" aria-expanded="false" aria-controls="submenu2">
          Gestión de Citas
        </a>
        <div class="collapse" id="submenu2">
          <ul class="nav flex-column ms-3">
            <li class="nav-item"><a class="nav-link" href="#">Agendar Cita</a></li>
            <li class="nav-item"><a class="nav-link" href="#">Listar Citas</a></li>
          </ul>
        </div>
      </li>
      <li class="nav-item">
        <a class="nav-link" href="#">Reportes</a>
      </li>
    </ul>
  </div>

  <!-- Navbar superior -->
  <nav class="navbar navbar-expand-lg navbar-dark bg-dark fixed-top navbar-custom">
    <div class="container-fluid">
      <!-- Botón colapsar sidebar -->
      <span class="navbar-toggler toggle-btn" id="toggleSidebar">
        <i class="bi bi-list" style="font-size: 1.5rem;"></i>
      </span>

      <span class="navbar-brand ms-3">Mi Dashboard</span>

      <ul class="navbar-nav ms-auto">
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
            Bienvenido, Administrador: <%= usuarioLogueado.getNombre() %>
          </a>
          <ul class="dropdown-menu dropdown-menu-end">
            <li><a class="dropdown-item" href="#">Actualizar Perfil</a></li>
            <li><hr class="dropdown-divider"></li>
            <li><a class="dropdown-item" href="<%= request.getContextPath() %>/LogoutServlet">Cerrar Sesión</a></li>
          </ul>
        </li>
      </ul>
    </div>
  </nav>

  <!-- Contenido principal con cards -->
  <div id="content" class="content">
    <h1 class="mb-4 py-3 mt-3">Bienvenido al Dashboard</h1>

    
    <div class="row mt-4">
        <div class="col-md-12">
            <div  class="card mt-4">
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/UsuarioServlet?accion=guardar" method="POST">
                        <div class="mb-3">
                            <label>Nombre completo del usuario:</label>
                            <input type="text" id="nombre" name="nombre" class="form-control" required="" placeholder="Digite nombre completo del usuario">
                        </div>
                        <div class="mb-3">
                            <label>Username:</label>
                            <input type="text" id="usuario" name="usuario" class="form-control" required="" placeholder="Digite username del usuario">
                        </div>
                        <div class="mb-3">
                            <label>Clave de usuario:</label>
                            <input type="password" id="clave" name="clave" class="form-control" required="" placeholder="Digite clave de usuario">
                        </div>
                        <div class="mb-3">
                            <label>Rol de usuario:</label>
                            <input type="number" id="rol" name="rol" class="form-control" required="">
                        </div>
                        <div class="mb-3">
                            <input type="hidden" name="id" value="${usuario.id}">
                            <input type="hidden" name="accion" value="guardar">
                            <button class="btn btn-primary">
                                Guardar
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
  </div>

  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

  <script>
    const toggleBtn = document.getElementById('toggleSidebar');
    const sidebar = document.getElementById('sidebar');
    const content = document.getElementById('content');

    toggleBtn.addEventListener('click', () => {
      sidebar.classList.toggle('collapsed');
      content.classList.toggle('expanded');
    });
  </script>

</body>
</html>

