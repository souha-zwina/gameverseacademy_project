package ma.ac.esi.gameverseacademy.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import ma.ac.esi.gameverseacademy.model.Mod;
import ma.ac.esi.gameverseacademy.service.ModService;

import java.io.IOException;

@WebServlet("/ModSubmitController")
public class ModSubmitController extends HttpServlet {

    private final ModService modService = new ModService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (!isAuthenticated(request, response)) return;
        request.getRequestDispatcher("/modSubmit.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAuthenticated(request, response)) return;

        Mod mod = new Mod();
        mod.setTitle(request.getParameter("title"));
        mod.setCategory(request.getParameter("category"));
        mod.setAuthor(request.getParameter("author"));
        mod.setDescription(request.getParameter("description"));

        boolean success = modService.submitMod(mod);

        if (success) {
            request.setAttribute("message", "Votre mod a été soumis et est en attente d'approbation par l'admin.");
        } else {
            request.setAttribute("error", "Erreur lors de la soumission. Vérifiez les champs.");
        }
        request.getRequestDispatcher("/modSubmit.jsp").forward(request, response);
    }

    private boolean isAuthenticated(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("login") == null) {
            response.sendRedirect(request.getContextPath() + "/index.html");
            return false;
        }
        return true;
    }
}
