package org.bas.sevilla.controller;

import org.bas.sevilla.model.Beneficiario;
import org.bas.sevilla.service.SharePointService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet("/beneficiarios")
public class BeneficiarioController extends HttpServlet {

    private final SharePointService spService = new SharePointService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("usuario") == null) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }

        String action = request.getParameter("action");
        String idSolicitante = request.getParameter("idSolicitante");

        if ("eliminar".equals(action)) {
            String idBen = request.getParameter("id");
            try {
                spService.eliminarBeneficiario(idBen);
            } catch (Exception e) {
                e.printStackTrace();
            }
            response.sendRedirect(request.getContextPath() + "/beneficiarios?idSolicitante=" + idSolicitante);
            return;
        }

        if (idSolicitante != null && !idSolicitante.isEmpty()) {
            List<Beneficiario> lista = spService.obtenerBeneficiariosPorSolicitante(idSolicitante);
            request.setAttribute("beneficiarios", lista);
            request.setAttribute("idSolicitante", idSolicitante);
            request.getRequestDispatcher("/views/beneficiarios/beneficiarios.jsp").forward(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/solicitantes");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String idSolicitante = request.getParameter("idSolicitante");
        
        Beneficiario b = new Beneficiario();
        b.setDni(request.getParameter("dni"));
        b.setNombre(request.getParameter("nombre"));
        b.setRelacion(request.getParameter("relacion"));
        b.setSexo(request.getParameter("sexo"));
        b.setIdSolicitante(idSolicitante);
        
        String fechaStr = request.getParameter("fechaNacimiento");
        if (fechaStr != null && !fechaStr.isEmpty()) {
            b.setFechaNacimiento(LocalDate.parse(fechaStr));
        }

        try {
            spService.crearBeneficiario(b);
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect(request.getContextPath() + "/beneficiarios?idSolicitante=" + idSolicitante);
    }
}