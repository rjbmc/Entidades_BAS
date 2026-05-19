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
import org.bas.sevilla.model.Beneficiario;
import org.bas.sevilla.service.SharePointService;

import java.io.IOException;
import java.util.List;

@WebServlet("/solicitantes")
public class SolicitanteController extends HttpServlet {
    
    private final SharePointService service = new SharePointService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Usuario sessionUser = (Usuario) session.getAttribute("usuario");

        if (sessionUser == null) {
            response.sendRedirect(request.getContextPath() + "/");
            return;
        }

        String action = request.getParameter("action");
        if (action == null) action = "listar";

        try {
            switch (action) {
                case "listar":
                    listar(request, response, sessionUser);
                    break;
                case "nuevo":
                    prepararAlta(request, response, sessionUser);
                    break;
                case "editar":
                    prepararEdicion(request, response, sessionUser);
                    break;
                case "baja":
                    ejecutarBaja(request, response);
                    break;
                default:
                    listar(request, response, sessionUser);
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error en el controlador de solicitantes");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        try {
            if ("insertar".equals(action)) {
                insertarSolicitante(request, response);
            } else if ("actualizar".equals(action)) {
                actualizarSolicitante(request, response);
            } else {
                // Si viene del botón POST de beneficiarios (el formulario invisible)
                doGet(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/solicitantes?error=1");
        }
    }

    // --- MÉTODOS DE APOYO (LOGICA DE NEGOCIO) ---

    private void listar(HttpServletRequest request, HttpServletResponse response, Usuario user) 
            throws ServletException, IOException {
        List<Solicitante> lista = service.obtenerSolicitantes(user.getEntidadesRestringidas());
        List<Entidad> entidades = service.obtenerEntidades(user.getEntidadesRestringidas());
        
        // Atributos para el JSP (fíjate que usamos 'solicitantes' para coincidir con el c:forEach)
        request.setAttribute("solicitantes", lista);
        request.setAttribute("entidades", entidades);
        request.getRequestDispatcher("/views/solicitantes/gestion-solicitantes.jsp").forward(request, response);
    }

    private void prepararAlta(HttpServletRequest request, HttpServletResponse response, Usuario user) 
            throws ServletException, IOException {
        List<Entidad> entidades = service.obtenerEntidades(user.getEntidadesRestringidas());
        request.setAttribute("entidades", entidades);
        request.getRequestDispatcher("/views/solicitantes/alta-solicitante.jsp").forward(request, response);
    }

    private void prepararEdicion(HttpServletRequest request, HttpServletResponse response, Usuario user) 
            throws ServletException, IOException {
        String id = request.getParameter("id");
        
        // Obtenemos el solicitante, sus beneficiarios y las entidades disponibles
        Solicitante s = service.obtenerSolicitantePorId(id); 
        List<Beneficiario> bens = service.obtenerBeneficiariosPorSolicitante(id);
        List<Entidad> ents = service.obtenerEntidades(user.getEntidadesRestringidas());

        request.setAttribute("solicitante", s);
        request.setAttribute("beneficiarios", bens);
        request.setAttribute("entidades", ents);
        
        request.getRequestDispatcher("/views/solicitantes/modificar-solicitante.jsp").forward(request, response);
    }

    private void insertarSolicitante(HttpServletRequest request, HttpServletResponse response) 
            throws Exception {
        Solicitante s = new Solicitante();
        s.setDni(request.getParameter("dni"));
        s.setNombre(request.getParameter("nombre"));
        s.setEdad(Integer.parseInt(request.getParameter("edad")));
        s.setNacionalidad(request.getParameter("nacionalidad"));
        s.setSituacion(request.getParameter("situacion"));
        s.setIdEntidad(request.getParameter("idEntidad"));

        service.crearSolicitante(s);
        response.sendRedirect(request.getContextPath() + "/solicitantes");
    }

    private void actualizarSolicitante(HttpServletRequest request, HttpServletResponse response) 
            throws Exception {
        Solicitante s = new Solicitante();
        s.setId(request.getParameter("id"));
        s.setDni(request.getParameter("dni"));
        s.setNombre(request.getParameter("nombre"));
        s.setEdad(Integer.parseInt(request.getParameter("edad")));
        s.setNacionalidad(request.getParameter("nacionalidad"));
        s.setSituacion(request.getParameter("situacion"));
        s.setIdEntidad(request.getParameter("idEntidad"));

        String estado = request.getParameter("estadoAltaBaja"); // "ALTA" o "BAJA"

        service.actualizarSolicitante(s, estado);
        response.sendRedirect(request.getContextPath() + "/solicitantes?action=editar&id=" + s.getId());
    }

    private void ejecutarBaja(HttpServletRequest request, HttpServletResponse response) 
            throws Exception {
        String id = request.getParameter("id");
        Solicitante s = service.obtenerSolicitantePorId(id);
        if (s != null) {
            service.actualizarSolicitante(s, "BAJA");
        }
        response.sendRedirect(request.getContextPath() + "/solicitantes");
    }
}