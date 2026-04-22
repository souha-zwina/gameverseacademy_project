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
import java.util.List;

@WebServlet("/admin")
public class AdminController extends HttpServlet {

    private final ModService modService = new ModService();

    /** Affiche le dashboard admin avec tous les mods. */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdmin(request, response)) return;

        List<Mod> mods = modService.getAllMods();
        request.setAttribute("mods", mods);
        request.getRequestDispatcher("/admin.jsp").forward(request, response);
    }

    /** Traite les actions approve / reject. */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdmin(request, response)) return;

        String action  = request.getParameter("action");
        String modIdStr = request.getParameter("modId");

        if (modIdStr != null && action != null) {
            int modId = Integer.parseInt(modIdStr);
            if ("approve".equals(action)) {
                modService.approveMod(modId);
            } else if ("reject".equals(action)) {
                modService.rejectMod(modId);
            }
        }

        response.sendRedirect(request.getContextPath() + "/admin");
    }

    private boolean isAdmin(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("login") == null
                || !"ADMIN".equals(session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() + "/index.html");
            return false;
        }
        return true;
    }
}
