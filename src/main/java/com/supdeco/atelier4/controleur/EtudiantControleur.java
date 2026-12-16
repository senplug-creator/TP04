package com.supdeco.atelier4.controleur;

import com.supdeco.atelier4.model.Etudiant;
import com.supdeco.atelier4.service.EtudiantService;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/etudiants")
public class EtudiantControleur extends HttpServlet {

    private EtudiantService service;

    @Override
    public void init() {
        service = new EtudiantService();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "liste";

        switch (action) {
            case "liste" -> listerEtudiants(req, resp);
            case "nouveau" -> req.getRequestDispatcher("/vues/form_etudiant.jsp").forward(req, resp);
            case "modifier" -> afficherFormulaireModification(req, resp);
            case "supprimer" -> {
                service.supprimer(Integer.parseInt(req.getParameter("id")));
                resp.sendRedirect(req.getContextPath() + "/etudiants?action=liste");
            }
            default -> resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        String idParam = req.getParameter("id");
        Etudiant e = new Etudiant(req.getParameter("nom"), req.getParameter("prenom"));

        boolean estModification = idParam != null && !idParam.isEmpty()
                && Integer.parseInt(idParam) > 0;

        if (estModification) {
            e.setId(Integer.parseInt(idParam));
            service.modifier(e);
        } else {
            service.ajouter(e);
        }

        resp.sendRedirect(req.getContextPath() + "/etudiants?action=liste");
    }

    private void listerEtudiants(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        List<Etudiant> etudiants = service.listerTous();
        req.setAttribute("etudiants", etudiants);
        req.getRequestDispatcher("/vues/liste_etudiants.jsp").forward(req, resp);
    }

    private void afficherFormulaireModification(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        Etudiant etudiant = service.chercherParId(id);
        if (etudiant == null) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }
        req.setAttribute("etudiant", etudiant);
        req.getRequestDispatcher("/vues/form_etudiant.jsp").forward(req, resp);
    }
}