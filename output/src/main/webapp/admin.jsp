<%@page import="java.util.List"%>
<%@page import="ma.ac.esi.gameverseacademy.model.Mod"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Admin — GameVerse Academy</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Arial, sans-serif; background: #0f0f1a; color: #fff; min-height: 100vh; }
        .navbar { background: #1a1a2e; padding: 15px 40px; display: flex; align-items: center; justify-content: space-between; border-bottom: 2px solid #e8572a; }
        .navbar .logo { font-size: 22px; font-weight: bold; color: #e8572a; }
        .navbar .logo span { color: #fff; }
        .nav-right { display: flex; align-items: center; gap: 15px; }
        .admin-badge { background: #e8572a; color: white; padding: 4px 12px; border-radius: 12px; font-size: 13px; font-weight: bold; }
        .logout-btn { padding: 8px 18px; background: transparent; color: #aaa; border: 1px solid #444; border-radius: 6px; cursor: pointer; font-size: 14px; }
        .logout-btn:hover { background: #444; color: white; }
        .container { max-width: 1100px; margin: 40px auto; padding: 0 20px; }
        h1 { font-size: 24px; margin-bottom: 10px; color: #e8572a; }
        .stats { display: flex; gap: 20px; margin-bottom: 30px; }
        .stat-box { background: #1a1a2e; border-radius: 10px; padding: 16px 24px; border: 1px solid #2a2a4a; text-align: center; flex: 1; }
        .stat-box .num { font-size: 32px; font-weight: bold; }
        .stat-box .lbl { font-size: 13px; color: #aaa; margin-top: 4px; }
        .stat-pending  { border-color: #f0a500; }
        .stat-approved { border-color: #4CAF50; }
        .num-pending   { color: #f0a500; }
        .num-approved  { color: #4CAF50; }
        table { width: 100%; border-collapse: collapse; background: #1a1a2e; border-radius: 12px; overflow: hidden; }
        th { background: #16213e; padding: 14px 16px; text-align: left; font-size: 13px; color: #aaa; text-transform: uppercase; letter-spacing: 1px; }
        td { padding: 14px 16px; border-bottom: 1px solid #2a2a4a; font-size: 14px; vertical-align: middle; }
        tr:last-child td { border-bottom: none; }
        tr:hover td { background: #1e2a3e; }
        .badge { display: inline-block; padding: 3px 12px; border-radius: 12px; font-size: 12px; font-weight: bold; }
        .badge-pending  { background: #3a2e00; color: #f0a500; border: 1px solid #f0a500; }
        .badge-approved { background: #0d2e12; color: #4CAF50; border: 1px solid #4CAF50; }
        .btn-approve { padding: 6px 14px; background: #4CAF50; color: white; border: none; border-radius: 6px; cursor: pointer; font-size: 13px; margin-right: 6px; }
        .btn-approve:hover { background: #388E3C; }
        .btn-reject  { padding: 6px 14px; background: #e8572a; color: white; border: none; border-radius: 6px; cursor: pointer; font-size: 13px; }
        .btn-reject:hover { background: #c0392b; }
        .desc { color: #aaa; font-size: 13px; max-width: 300px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
        .empty { text-align: center; padding: 60px; color: #555; font-size: 16px; }
    </style>
</head>
<body>

<div class="navbar">
    <div class="logo">🛡️ Admin <span>GameVerse Academy</span></div>
    <div class="nav-right">
        <span class="admin-badge">👑 ADMIN</span>
        <span style="color:#aaa;font-size:14px;"><%= session.getAttribute("login") %></span>
        <form action="<%= request.getContextPath() %>/LogoutController" method="post" style="margin:0">
            <button type="submit" class="logout-btn">Déconnexion</button>
        </form>
    </div>
</div>

<div class="container">
    <h1>Gestion des mods</h1>

<%
    List<Mod> mods = (List<Mod>) request.getAttribute("mods");
    long pendingCount  = mods == null ? 0 : mods.stream().filter(m -> "PENDING".equals(m.getStatus())).count();
    long approvedCount = mods == null ? 0 : mods.stream().filter(m -> "APPROVED".equals(m.getStatus())).count();
%>

    <div class="stats">
        <div class="stat-box stat-pending">
            <div class="num num-pending"><%= pendingCount %></div>
            <div class="lbl">⏳ En attente</div>
        </div>
        <div class="stat-box stat-approved">
            <div class="num num-approved"><%= approvedCount %></div>
            <div class="lbl">✅ Approuvés</div>
        </div>
        <div class="stat-box">
            <div class="num"><%= mods == null ? 0 : mods.size() %></div>
            <div class="lbl">📦 Total</div>
        </div>
    </div>

<%
    if (mods == null || mods.isEmpty()) {
%>
    <div class="empty">Aucun mod soumis pour l'instant.</div>
<%
    } else {
%>
    <table>
        <tr>
            <th>#</th>
            <th>Titre</th>
            <th>Catégorie</th>
            <th>Auteur</th>
            <th>Description</th>
            <th>Statut</th>
            <th>Actions</th>
        </tr>
<%
        for (Mod mod : mods) {
            String badgeClass = "PENDING".equals(mod.getStatus()) ? "badge-pending" : "badge-approved";
            String badgeLabel = "PENDING".equals(mod.getStatus()) ? "⏳ En attente" : "✅ Approuvé";
%>
        <tr>
            <td><%= mod.getId() %></td>
            <td><strong><%= mod.getTitle() %></strong></td>
            <td><%= mod.getCategory() != null ? mod.getCategory() : "-" %></td>
            <td><%= mod.getAuthor() != null ? mod.getAuthor() : "-" %></td>
            <td class="desc"><%= mod.getDescription() != null ? mod.getDescription() : "-" %></td>
            <td><span class="badge <%= badgeClass %>"><%= badgeLabel %></span></td>
            <td>
                <% if ("PENDING".equals(mod.getStatus())) { %>
                <form action="<%= request.getContextPath() %>/admin" method="post" style="display:inline">
                    <input type="hidden" name="modId"  value="<%= mod.getId() %>">
                    <input type="hidden" name="action" value="approve">
                    <button type="submit" class="btn-approve">✔ Approuver</button>
                </form>
                <% } %>
                <form action="<%= request.getContextPath() %>/admin" method="post" style="display:inline">
                    <input type="hidden" name="modId"  value="<%= mod.getId() %>">
                    <input type="hidden" name="action" value="reject">
                    <button type="submit" class="btn-reject"
                            onclick="return confirm('Supprimer ce mod ?')">✖ Rejeter</button>
                </form>
            </td>
        </tr>
<% } %>
    </table>
<% } %>
</div>

</body>
</html>
