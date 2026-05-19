package org.bas.sevilla.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import org.bas.sevilla.model.Entidad;
import org.bas.sevilla.model.Solicitante;
import org.bas.sevilla.model.Usuario;
import org.bas.sevilla.service.SharePointService;

import java.io.IOException;
import java.util.List;
import java.util.stream.Collectors;

@WebServlet("/admin/entidades")
public class EntidadController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private SharePointService sharePointService;

    @Override
    public void init() throws ServletException {
        this.sharePointService = new SharePointService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Usuario usuarioLogueado = (Usuario) session.getAttribute("usuario");
        
        if (usuarioLogueado == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String restricciones = usuarioLogueado.getEntidadesRestringidas();

        try {
            List<Entidad> lista = sharePointService.obtenerEntidades(restricciones);
            request.setAttribute("listaEntidades", lista);
            request.getRequestDispatcher("/views/entidades/lista-entidades.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error al listar entidades: " + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Usuario usuarioLogueado = (Usuario) session.getAttribute("usuario");
        
        if (usuarioLogueado == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String restricciones = usuarioLogueado.getEntidadesRestringidas();
        String action = request.getParameter("action");

        try {
            if ("detalle".equals(action)) {
                String idEntidad = request.getParameter("id");
                if (idEntidad == null || idEntidad.trim().isEmpty()) {
                    response.sendRedirect(request.getContextPath() + "/admin/entidades");
                    return;
                }

                List<Entidad> todasMisEntidades = sharePointService.obtenerEntidades(restricciones);
                Entidad entidadSeleccionada = todasMisEntidades.stream()
                        .filter(e -> e.getId().equals(idEntidad))
                        .findFirst()
                        .orElse(null);

                if (entidadSeleccionada == null) {
                    response.sendError(HttpServletResponse.SC_FORBIDDEN, "No tienes permisos para ver esta entidad o no existe.");
                    return;
                }

                List<Solicitante> solicitantesDeEntidad = sharePointService.obtenerSolicitantes(null).stream()
                        .filter(s -> s.getIdEntidad() != null && s.getIdEntidad().equals(entidadSeleccionada.getCodigo()))
                        .collect(Collectors.toList());

                request.setAttribute("entidad", entidadSeleccionada);
                request.setAttribute("solicitantes", solicitantesDeEntidad);
                
                request.getRequestDispatcher("/views/entidades/detalle-entidad.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/entidades");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error al procesar la acción: " + e.getMessage());
        }
    }
}