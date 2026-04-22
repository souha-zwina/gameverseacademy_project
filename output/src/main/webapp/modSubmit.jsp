<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Soumettre un mod — GameVerse Academy</title>
<style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body { font-family: 'Segoe UI', Arial, sans-serif; background: #0f0f1a; color: #CDD6F4; min-height: 100vh; }
    .navbar { background: #1a1a2e; padding: 15px 40px; display: flex; align-items: center; justify-content: space-between; border-bottom: 2px solid #2a2a4a; }
    .logo { font-size: 20px; font-weight: bold; color: #4A90D9; }
    .logo span { color: #fff; }
    .back-btn { padding: 8px 18px; background: transparent; color: #aaa; border: 1px solid #444; border-radius: 6px; cursor: pointer; font-size: 14px; text-decoration: none; }
    .back-btn:hover { background: #444; color: white; }
    .container { max-width: 600px; margin: 60px auto; background: #1a1a2e; padding: 36px; border-radius: 12px; border: 1px solid #2a2a4a; }
    h1 { color: #4A90D9; margin-bottom: 8px; font-size: 22px; }
    .subtitle { color: #888; font-size: 14px; margin-bottom: 28px; }
    label { display: block; margin-top: 18px; font-weight: bold; font-size: 13px; color: #aaa; text-transform: uppercase; letter-spacing: 1px; margin-bottom: 6px; }
    input, select, textarea {
        width: 100%; padding: 11px 14px;
        background: #0f0f1a; color: #CDD6F4;
        border: 1px solid #3a3a5a; border-radius: 8px; font-size: 14px;
    }
    input:focus, select:focus, textarea:focus { outline: none; border-color: #4A90D9; }
    textarea { height: 120px; resize: vertical; }
    .btn-submit { margin-top: 28px; width: 100%; padding: 13px; background: #4A90D9; color: white; border: none; border-radius: 8px; cursor: pointer; font-size: 15px; font-weight: bold; }
    .btn-submit:hover { background: #3a7bc8; }
    .success { background: #0d2e12; border: 1px solid #4CAF50; color: #4CAF50; padding: 14px; border-radius: 8px; margin-bottom: 20px; }
    .error   { background: #2e0d0d; border: 1px solid #e8572a; color: #e8572a; padding: 14px; border-radius: 8px; margin-bottom: 20px; }
    .note { font-size: 13px; color: #888; margin-top: 16px; text-align: center; }
</style>
</head>
<body>

<div class="navbar">
    <div class="logo">🎮 GameVerse <span>Academy</span></div>
    <a href="<%= request.getContextPath() %>/mods" class="back-btn">← Retour aux mods</a>
</div>

<div class="container">
    <h1>Soumettre un mod</h1>
    <p class="subtitle">Votre mod sera soumis à l'approbation de l'administrateur avant d'être visible.</p>

    <%
        String message = (String) request.getAttribute("message");
        String error   = (String) request.getAttribute("error");
    %>
    <% if (message != null) { %><div class="success">✅ <%= message %></div><% } %>
    <% if (error   != null) { %><div class="error">❌ <%= error %></div><% } %>

    <form action="<%= request.getContextPath() %>/ModSubmitController" method="post">

        <label for="title">Titre du mod *</label>
        <input type="text" id="title" name="title" placeholder="Ex: Ultra HD Texture Pack" required>

        <label for="category">Catégorie</label>
        <select id="category" name="category">
            <option value="Gameplay">Gameplay</option>
            <option value="Graphisme">Graphisme</option>
            <option value="Audio">Audio</option>
            <option value="Contenu">Contenu</option>
            <option value="Autre">Autre</option>
        </select>

        <label for="author">Auteur</label>
        <input type="text" id="author" name="author" placeholder="Votre pseudo"
               value="<%= session.getAttribute("login") != null ? session.getAttribute("login") : "" %>">

        <label for="description">Description</label>
        <textarea id="description" name="description"
                  placeholder="Décrivez votre mod en quelques phrases..."></textarea>

        <button type="submit" class="btn-submit">🚀 Soumettre le mod</button>
    </form>

    <p class="note">⏳ Après soumission, l'admin examinera votre mod avant de le rendre public.</p>
</div>

</body>
</html>
