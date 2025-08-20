/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author manja
 */
public class UsuarioDao {

    public Usuario validar(String user, String pass) {
        Usuario usuario = null;
        String sql = "SELECT * FROM usuarios WHERE usuario = ? AND clave = ?";

        try (
                Connection conn = ConexionDao.ObtenerConexion(); PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, user);
            pstmt.setString(2, pass);

            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    usuario = new Usuario();
                    usuario.setId(rs.getInt("id"));
                    usuario.setNombre(rs.getString("nombre"));
                    usuario.setUsuario(rs.getString("usuario"));
                    usuario.setRol(rs.getInt("rol"));
                }
            }
        } catch (SQLException e) {
            System.err.println("Error al validar usuario: " + e.getMessage());
        }
        return usuario;
    }

    //listar usuarios
    public List<Usuario> ListarTodosLosUsuarios() {
        List<Usuario> lista = new ArrayList<>();
        String sql = "SELECT * FROM usuarios;";

        try (Connection conn = ConexionDao.ObtenerConexion(); PreparedStatement ps = conn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            //com.google.gson.JsonObject objetos = new JsonObject();
            while (rs.next()) {
                Usuario user = new Usuario();

                user.setId(rs.getInt("id"));
                user.setNombre(rs.getString("nombre"));
                user.setUsuario(rs.getString("usuario"));
                user.setRol(rs.getInt("rol"));
                lista.add(user);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return lista;
    }

    // Metodo para obtener el numero de registros totales
    public int contarUsuarios() {
        int total = 0;
        try {
            Connection conn = ConexionDao.ObtenerConexion();
            String sql = "SELECT COUNT(*) FROM usuarios";
            PreparedStatement stmt = conn.prepareStatement(sql);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                total = rs.getInt(1);
            }
        } catch (Exception e) {
            System.err.println("Error al contar usuarios: " + e.getMessage());
        }
        return total;
    }

    // Metodo para obtener usuarios por roles
    public int contarUsuariosPorRol(int rol) {
        int count = 0;
        try (Connection conn = ConexionDao.ObtenerConexion(); PreparedStatement pstmt = conn.prepareStatement("SELECT COUNT(*) FROM usuarios WHERE rol = ?")) {

            pstmt.setInt(1, rol);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    count = rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            System.err.println("Error al contar usuarios por rol: " + e.getMessage());
        }
        return count;
    }

    // Metodo para obtener una lista paginada de usuarios
    public List<Usuario> listarUsuariosPaginado(int inicio, int registrosPorPagina) {
        List<Usuario> lista = new ArrayList<>();
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            conn = ConexionDao.ObtenerConexion();

            // CORRECCIÓN: Usar la sintaxis LIMIT [inicio], [cantidad]
            String sql = "SELECT id, nombre, usuario, rol FROM usuarios ORDER BY id LIMIT ?, ?";

            pstmt = conn.prepareStatement(sql);

            // Pasa los parámetros en el orden correcto para esta sintaxis
            pstmt.setInt(1, inicio);
            pstmt.setInt(2, registrosPorPagina);

            rs = pstmt.executeQuery();
            while (rs.next()) {
                Usuario user = new Usuario();
                user.setId(rs.getInt("id"));
                user.setNombre(rs.getString("nombre"));
                user.setUsuario(rs.getString("usuario"));
                user.setRol(rs.getInt("rol"));
                lista.add(user);
            }
        } catch (SQLException e) {
            System.err.println("Error SQL al listar usuarios paginados: " + e.getMessage());
            e.printStackTrace(); // Esto te dará más detalles en la consola
        } finally {
            // Cierra los recursos para evitar fugas de memoria
            try {
                if (rs != null) {
                    rs.close();
                }
                if (pstmt != null) {
                    pstmt.close();
                }
                if (conn != null) {
                    conn.close();
                }
            } catch (SQLException ex) {
                System.err.println("Error al cerrar recursos: " + ex.getMessage());
            }
        }
        return lista;
    }

    // registrar usuario
    public int RegistrarNuevoUsuario(Usuario user) {
        int result = 0;

        try {
            Connection conn = ConexionDao.ObtenerConexion();
            String sql = "INSERT INTO usuarios(nombre,usuario,clave,rol) values (?,?,?,?)";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, user.getNombre());
            pstmt.setString(2, user.getUsuario());
            pstmt.setString(3, user.getClave());
            pstmt.setInt(4, user.getRol());
            result = pstmt.executeUpdate();
        } catch (SQLException e) {
            System.err.println("Error al validar usuario: " + e.getMessage());
        }
        return result;
    }

}
