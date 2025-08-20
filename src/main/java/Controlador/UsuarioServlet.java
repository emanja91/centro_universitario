/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Controlador;

import Modelo.Usuario;
import Modelo.UsuarioDao;

import java.io.IOException;

import jakarta.servlet.ServletException;

import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;

/**
 *
 * @author manja
 */
public class UsuarioServlet extends HttpServlet {

    private final UsuarioDao usuarioDao = new UsuarioDao();
    private final String ListarTodosUsuarios = "/Vista/admin/listar.jsp";
    private final String NuevoUsuario = "/Vista/admin/nuevo.jsp";
    private final String Home = "/Vista/admin/index.jsp";
    // para paginar en la tabla
    private final int reg_por_pagina = 5; // se puede ajustar el valor

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String accion = request.getParameter("accion");
        
        switch (accion) {
            case "listar":
                ListarTodosLosUsuarios(request, response);
                break;
            case "nuevo":
                NuevoUsuario(request, response);
                break;
            case "guardar":
                Guardar(request, response);
                break;
            case "dashboard":
                cargarDashboard(request,response);
                break;
            default:
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Accion no valida:" + accion);
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

    private void ListarTodosLosUsuarios(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

       
        int paginaActual = 1;
        if (request.getParameter("page") != null) {
            paginaActual = Integer.parseInt(request.getParameter("page"));
        }
        // Calcular el inicio y el fin de los registros para la consulta
        int inicio = (paginaActual - 1) * reg_por_pagina;

        // Obtener el total de registros para calcular el número de páginas
        int totalRegistros = usuarioDao.contarUsuarios();

        // Obtener la lista de usuarios para la página actual
        List<Usuario> usuarios = usuarioDao.listarUsuariosPaginado(inicio, reg_por_pagina);

        // Calcular el total de páginas
        int totalPaginas = (int) Math.ceil((double) totalRegistros / reg_por_pagina);

        // CORRECCIÓN: Usar la lista paginada 'usuarios'
        request.setAttribute("usuarios", usuarios);

        request.setAttribute("totalPaginas", totalPaginas);
        request.setAttribute("paginaActual", paginaActual);

        // Eliminé el contentType y characterEncoding porque no estás enviando un JSON.
        request.getRequestDispatcher(ListarTodosUsuarios).forward(request, response);
    }

    private void NuevoUsuario(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("usuario", new Usuario());
        request.getRequestDispatcher(NuevoUsuario).forward(request, response);
    }

    private void Guardar(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Usuario users = new Usuario();
        //users.setId(Integer.parseInt(request.getParameter("id")));
        users.setNombre(request.getParameter("nombre"));
        users.setUsuario(request.getParameter("usuario"));
        users.setClave(request.getParameter("clave"));
        users.setRol(Integer.parseInt(request.getParameter("rol")));
        int result = usuarioDao.RegistrarNuevoUsuario(users);
        if (result > 0) {
            request.getSession().setAttribute("success", "se ha guardado satisfactoriamente :)");
            response.sendRedirect(request.getContextPath() + "/UsuarioServlet?accion=listar");
        } else {
            request.setAttribute("usuario", users);
            request.getSession().setAttribute("error", "No se pudo guardar datos");
            request.getRequestDispatcher(NuevoUsuario).forward(request, response);
        }
    }
    // Dentro de tu clase UsuarioServlet...

/**
 * Prepara los datos para la vista del dashboard.
 */
private void cargarDashboard(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    // Contar usuarios por cada rol
    int adminCount = usuarioDao.contarUsuariosPorRol(1);
    int estudianteCount = usuarioDao.contarUsuariosPorRol(2);
    int docenteCount = usuarioDao.contarUsuariosPorRol(3);
    int funcionarioCount = usuarioDao.contarUsuariosPorRol(4);
    
    // (Opcional) Si tienes una tabla de calificaciones, puedes contar el total
    // int calificacionesCount = usuarioDao.contarCalificaciones();
    
    // Poner los conteos en el request
    request.setAttribute("adminCount", adminCount);
    request.setAttribute("estudianteCount", estudianteCount);
    request.setAttribute("docenteCount", docenteCount);
    request.setAttribute("funcionarioCount", funcionarioCount);
    // request.setAttribute("calificacionesCount", calificacionesCount);

    // Reenviar a la página del dashboard (ej: index.jsp)
    request.getRequestDispatcher(Home).forward(request, response);
}

}
