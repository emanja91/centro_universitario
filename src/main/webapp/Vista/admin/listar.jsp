<%-- 
    Document   : listar
    Created on : 18/08/2025, 3:45:45 p. m.
    Author     : manja
--%>

<%@page import="Modelo.Usuario"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>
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
        <title>Sistema Información Académica SIA | Listado de Usuarios registrados</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr" crossorigin="anonymous">
        <link href="${pageContext.request.contextPath}/Public/css/brands.min.css" rel="stylesheet" type="text/css"/>
        <link href="${pageContext.request.contextPath}/Public/css/fontawesome.min.css" rel="stylesheet" type="text/css"/>
        <link href="${pageContext.request.contextPath}/Public/css/regular.min.css" rel="stylesheet" type="text/css"/>
        <link href="${pageContext.request.contextPath}/Public/css/solid.min.css" rel="stylesheet" type="text/css"/>
        <link href="${pageContext.request.contextPath}/Public/css/all.min.css" rel="stylesheet" type="text/css"/>
    </head>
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
                        <li class="nav-item"><a class="nav-link" href="#">Agregar Usuario</a></li>
                        <li class="nav-item"><a class="nav-link" href="#">Listar Usuarios</a></li>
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
                        Bienvenido, Administrador: <%= usuarioLogueado.getNombre()%>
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

        <div class="row g-4">
            <!-- Card Administradores -->
            <div class="col-md-3 col-sm-6">
                <div class="card text-white bg-primary h-100">
                    <div class="card-body">
                        <h5 class="card-title">Administradores</h5>
                        <i class="fa-solid fa-user-tie"></i>
                        <p class="card-text fs-2">5</p>
                    </div>
                </div>
            </div>

            <!-- Card Usuarios -->
            <div class="col-md-3 col-sm-6">
                <div class="card text-white bg-success h-100">
                    <div class="card-body">

                        <h5 class="card-title">Estudiantes</h5>
                        <i class="fa-solid fa-school"></i>
                        <p class="card-text fs-2">120</p>
                    </div>
                </div>
            </div>

            <!-- Card Docentes -->
            <div class="col-md-3 col-sm-6">
                <div class="card text-white bg-warning h-100">
                    <div class="card-body">
                        <h5 class="card-title">Docentes</h5>
                        <i class="fa-solid fa-chalkboard-user"></i>
                        <p class="card-text fs-2">25</p>
                    </div>
                </div>
            </div>

            <!-- Card Calificaciones -->
            <div class="col-md-3 col-sm-6">
                <div class="card text-white bg-danger h-100">
                    <div class="card-body">
                        <h5 class="card-title">Funcionarios</h5>
                        <i class="fa-solid fa-people-group"></i>
                        <p class="card-text fs-2">500</p>
                    </div>
                </div>
            </div>
            <div class="row mt-4">
                <div class="col-md-12">
                    <div class="card mt-4">
                        <div class="card-body">

                            <h2><center>Listado de Usuarios Registrados en la base de datos</center></h2>
                            <hr/>
                            <a href="${pageContext.request.contextPath}/UsuarioServlet?accion=dashboard" class="btn btn-danger">
                                <i class="fa-solid fa-arrow-left"></i> Volver atras
                            </a>
                            <jsp:include page="../componentes/Mensajes.jsp"/>
                            <table class ="table  table-striped table-hover">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Nombre</th>
                                        <th>Usuario</th>
                                        <th>Rol</th>

                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${usuarios}" var="item">
                                        <tr>
                                            <td>${item.id}</td>
                                            <td>${item.nombre}</td>
                                            <td>${item.usuario}</td>

                                            <td>
                                                <c:choose>
                                                    <c:when test="${item.rol==1}">Administrador</c:when>
                                                    <c:when test="${item.rol==2}">Estudiante</c:when>
                                                    <c:when test="${item.rol==3}">Docente</c:when>
                                                    <c:when test="${item.rol==4}">Funcionario</c:when>
                                                </c:choose>
                                            </td>

                                        </tr>
                                    </c:forEach>
                                    <c:if test="${usuarios.size()==0}">
                                        <tr>
                                            <td colspan="5"> No hay Registros</td>
                                        </tr>
                                    </c:if>
                                </tbody>
                            </table>
                            <nav>
                                <ul class="pagination justify-content-center">
                                    <li class="page-item <c:if test="${paginaActual == 1}">disabled</c:if>">
                                        <a class="page-link" href="${pageContext.request.contextPath}/UsuarioServlet?accion=listar&page=${paginaActual - 1}">Anterior</a>
                                    </li>

                                    <c:forEach begin="1" end="${totalPaginas}" var="i">
                                        <li class="page-item <c:if test="${i == paginaActual}">active</c:if>">
                                            <a class="page-link" href="${pageContext.request.contextPath}/UsuarioServlet?accion=listar&page=${i}">${i}</a>
                                        </li>
                                    </c:forEach>

                                    <li class="page-item <c:if test="${paginaActual == totalPaginas}">disabled</c:if>">
                                        <a class="page-link" href="${pageContext.request.contextPath}/UsuarioServlet?accion=listar&page=${paginaActual + 1}">Siguiente</a>
                                    </li>
                                </ul>
                            </nav>
                        </div>

                    </div>
                </div>
            </div>
        </div>
        <script src="${pageContext.request.contextPath}/Public/js/all.min.js" type="text/javascript"></script>
        <script src="${pageContext.request.contextPath}/Public/js/brands.min.js" type="text/javascript"></script>
        <script src="${pageContext.request.contextPath}/Public/js/fontawesome.min.js" type="text/javascript"></script>
        <script src="${pageContext.request.contextPath}/Public/js/regular.min.js" type="text/javascript"></script>
        <script src="${pageContext.request.contextPath}/Public/js/solid.min.js" type="text/javascript"></script>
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
