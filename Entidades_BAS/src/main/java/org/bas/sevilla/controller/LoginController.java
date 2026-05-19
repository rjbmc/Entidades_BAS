package org.bas.sevilla.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.bas.sevilla.model.Usuario;
import org.bas.sevilla.service.SharePointService;
import java.io.IOException;

@WebServlet("/login")
public class LoginController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private SharePointService service = new SharePointService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String userParam = request.getParameter("email");
        String passParam = request.getParameter("password");

        try {
            Usuario usuario = service.validarUsuario(userParam, passParam);

            if (usuario != null) {
                HttpSession session = request.getSession();
                session.setAttribute("usuario", usuario); // Guardamos el objeto completo (con su Rol y Restricciones)
                session.setAttribute("restricciones", usuario.getEntidadesRestringidas());

                // Redirigimos al controlador del menú
                response.sendRedirect(request.getContextPath() + "/menu");
            } else {
                response.sendRedirect("index.jsp?error=1");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("index.jsp?error=2");
        }
    }
}