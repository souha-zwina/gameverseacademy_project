<%@page import="java.util.List"%>
<%@page import="ma.ac.esi.gameverseacademy.model.Mod"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>GameVerse Academy — Mods</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Arial, sans-serif; background: #0f0f1a; color: #fff; min-height: 100vh; }
        .navbar { background: #1a1a2e; padding: 15px 40px; display: flex; align-items: center; justify-content: space-between; border-bottom: 2px solid #2a2a4a; }
        .navbar .logo { font-size: 22px; font-weight: bold; color: #4A90D9; }
        .navbar .logo span { color: #fff; }
        .navbar .nav-right { display: flex; align-items: center; gap: 15px; }
        .user-label { color: #aaa; font-size: 14px; }
        .btn-submit { padding: 8px 18px; background: #4A90D9; color: white; border: none; border-radius: 6px; cursor: pointer; font-size: 14px; font-weight: bold; text-decoration: none; }
        .btn-submit:hover { background: #3a7bc8; }
        .logout-btn { padding: 8px 18px; background: transparent; color: #aaa; border: 1px solid #444; border-radius: 6px; cursor: pointer; font-size: 14px; }
        .logout-btn:hover { background: #444; color: white; }
        .filters { background: #1a1a2e; padding: 20px 40px; display: flex; align-items: center; gap: 15px; border-bottom: 1px solid #2a2a4a; }
        .filter-btn { padding: 8px 20px; border-radius: 20px; border: none; cursor: pointer; font-weight: bold; font-size: 14px; }
        .filter-btn.nouveau  { background: #3a7bd5; color: white; }
        .filter-btn.tendances{ background: #e8572a; color: white; }
        .filter-btn.populaire{ background: #f0a500; color: white; }
        .container { max-width: 1200px; margin: 40px auto; padding: 0 20px; }
        .grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 25px; }
        .card { background: #1a1a2e; border-radius: 12px; overflow: hidden; border: 1px solid #2a2a4a; transition: transform 0.2s, box-shadow 0.2s; }
        .card:hover { transform: translateY(-5px); box-shadow: 0 10px 30px rgba(74,144,217,0.3); }
        .card-img-fallback { width: 100%; height: 180px; background: linear-gradient(135deg,#1e3a5f,#2a2a4a); display: flex; align-items: center; justify-content: center; font-size: 48px; }
        .card-body { padding: 15px; }
        .card-category { display: inline-block; padding: 3px 12px; border-radius: 12px; font-size: 12px; font-weight: bold; margin-bottom: 10px; }
        .gameplay   { background: #1e3a5f; color: #4A90D9; border: 1px solid #4A90D9; }
        .graphisme  { background: #3a1e5f; color: #a04ad9; border: 1px solid #a04ad9; }
        .contenu    { background: #1e5f3a; color: #4ad97a; border: 1px solid #4ad97a; }
        .audio      { background: #5f3a1e; color: #d9844a; border: 1px solid #d9844a; }
        .autre      { background: #3a3a3a; color: #aaa; border: 1px solid #aaa; }
        .card-title { font-size: 18px; font-weight: bold; margin-bottom: 10px; }
        .card-info  { display: flex; align-items: center; gap: 8px; font-size: 13px; color: #aaa; margin-bottom: 6px; }
        .avatar     { width: 22px; height: 22px; border-radius: 50%; background: #4A90D9; display: flex; align-items: center; justify-content: center; font-size: 11px; font-weight: bold; color: white; flex-shrink: 0; }
        .card-description { font-size: 13px; color: #bbb; margin: 10px 0; line-height: 1.5; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; }
        .card-footer { display: flex; justify-content: space-between; align-items: center; margin-top: 12px; padding-top: 12px; border-top: 1px solid #2a2a4a; }
        .empty { text-align: center; padding: 80px; color: #555; font-size: 18px; }
    </style>
</head>
<body>

<div class="navbar">
    <div class="logo">🎮 GameVerse <span>Academy</span></div>
    <div class="nav-right">
        <span class="user-label">👤 <%= session.getAttribute("login") %></span>
        <a href="<%= request.getContextPath() %>/ModSubmitController" class="btn-submit">+ Soumettre un mod</a>
        <form action="<%= request.getContextPath() %>/LogoutController" method="post" style="margin:0">
            <button type="submit" class="logout-btn">Déconnexion</button>
        </form>
    </div>
</div>

<div class="filters">
    <button class="filter-btn nouveau">⭐ Nouveau</button>
    <button class="filter-btn tendances">🔥 Tendances</button>
    <button class="filter-btn populaire">⭐ Populaire</button>
</div>

<div class="container">
<%
    List<Mod> mods = (List<Mod>) request.getAttribute("mods");
    if (mods == null || mods.isEmpty()) {
%>
    <div class="empty">Aucun mod approuvé disponible pour le moment.</div>
<%
    } else {
%>
<div class="grid">
<%
    for (Mod mod : mods) {
        String cat = mod.getCategory() != null ? mod.getCategory().toLowerCase() : "";
        String catClass = "autre";
        if      (cat.contains("gameplay"))  catClass = "gameplay";
        else if (cat.contains("graphi"))    catClass = "graphisme";
        else if (cat.contains("contenu"))   catClass = "contenu";
        else if (cat.contains("audio") || cat.contains("son")) catClass = "audio";

        String emoji = "🎮";
        if      (cat.contains("graphi"))                     emoji = "🎨";
        else if (cat.contains("contenu"))                    emoji = "📦";
        else if (cat.contains("audio") || cat.contains("son")) emoji = "🎵";

        String author = mod.getAuthor() != null ? mod.getAuthor() : "?";
        String initiale = author.length() > 0 ? String.valueOf(author.charAt(0)).toUpperCase() : "?";
%>
<div class="card">
    <div class="card-img-fallback"><%= emoji %></div>
    <div class="card-body">
        <span class="card-category <%= catClass %>">
            <%= mod.getCategory() != null ? mod.getCategory() : "Autre" %>
        </span>
        <div class="card-title"><%= mod.getTitle() %></div>
        <div class="card-info">
            <div class="avatar"><%= initiale %></div>
            <%= author %>
        </div>
        <% if (mod.getDescription() != null && !mod.getDescription().isEmpty()) { %>
        <div class="card-description"><%= mod.getDescription() %></div>
        <% } %>
        <div class="card-footer">
            <span style="font-size:13px;color:#aaa;">⬇️ <%= mod.getDownloads() %></span>
            <span style="font-size:12px;color:#4CAF50;font-weight:bold;">✅ Approuvé</span>
        </div>
    </div>
</div>
<% } %>
</div>
<% } %>
</div>

</body>
</html>
