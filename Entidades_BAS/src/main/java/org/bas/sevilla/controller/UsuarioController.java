package org.bas.sevilla.controller;

import java.io.IOException;
import java.util.List;
import java.util.stream.Collectors;
import org.bas.sevilla.model.Usuario;
import org.bas.sevilla.service.SharePointService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/usuarios")
public class UsuarioController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private SharePointService service = new SharePointService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        Usuario sessionUser = (Usuario) request.getSession().getAttribute("usuario");
        if (sessionUser == null || !"ADMIN".equals(sessionUser.getRol())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Acceso denegado.");
            return;
        }

        try {
            List<Usuario> lista = service.obtenerTodosUsuarios();

            String filtroRol = request.getParameter("fRol");
            String filtroEntidad = request.getParameter("fEntidad");

            if (filtroRol != null && !filtroRol.isEmpty()) {
                lista = lista.stream()
                        .filter(u -> u.getRol().equals(filtroRol))
                        .collect(Collectors.toList());
            }
            if (filtroEntidad != null && !filtroEntidad.isEmpty()) {
                lista = lista.stream()
                        .filter(u -> u.getEntidadesRestringidas() != null && u.getEntidadesRestringidas().contains(filtroEntidad))
                        .collect(Collectors.toList());
            }

            request.setAttribute("usuarios", lista);
            request.getRequestDispatcher("/views/admin/alta-usuario.jsp").forward(request, response);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        Usuario sessionUser = (Usuario) request.getSession().getAttribute("usuario");
        if (sessionUser == null || !"ADMIN".equals(sessionUser.getRol())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Acceso denegado.");
            return;
        }

        String action = request.getParameter("action");

        try {
            if ("eliminar".equals(action)) {
                String id = request.getParameter("id");
                service.eliminarUsuario(id);
            } else if ("actualizar".equals(action)) {
                Usuario user = new Usuario();
                user.setId(request.getParameter("id"));
                user.setUsername(request.getParameter("email"));
                user.setEmail(request.getParameter("email"));
                user.setNombre(request.getParameter("nombre"));
                user.setEntidadesRestringidas(request.getParameter("codbas"));
                user.setRol(request.getParameter("rol"));
                user.setPassword(request.getParameter("password"));
                
                service.actualizarUsuario(user);
            } else {
                Usuario user = new Usuario();
                user.setUsername(request.getParameter("email"));
                user.setEmail(request.getParameter("email"));
                user.setNombre(request.getParameter("nombre"));
                user.setEntidadesRestringidas(request.getParameter("codbas"));
                user.setRol(request.getParameter("rol"));
                user.setPassword(request.getParameter("password"));
                
                service.crearUsuario(user);
            }
            response.sendRedirect(request.getContextPath() + "/admin/usuarios?exito=true");
        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/admin/usuarios?error=" + java.net.URLEncoder.encode(e.getMessage(), "UTF-8"));
        }
    }
}