<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String currentP = (String) request.getAttribute("currentPage");
    if (currentP == null) currentP = "";
%>
<aside class="sidebar">
    <div class="sidebar-logo">
        <div class="brand">Transfer<span>MG</span></div>
        <div class="text-muted" style="font-size:0.72rem; margin-top:4px;">Gestion des transferts</div>
    </div>

    <nav class="nav-section">
        <div class="nav-label">Principal</div>
        <a href="${pageContext.request.contextPath}/dashboard.jsp"
           class="nav-item <%= "dashboard".equals(currentP) ? "active" : "" %>">
            <span class="icon">⬡</span> Tableau de bord
        </a>

        <div class="nav-label" style="margin-top:12px;">Gestion</div>
        <a href="${pageContext.request.contextPath}/pages/clients.jsp"
           class="nav-item <%= "clients".equals(currentP) ? "active" : "" %>">
            <span class="icon">👤</span> Clients
        </a>
        <a href="${pageContext.request.contextPath}/pages/taux.jsp"
           class="nav-item <%= "taux".equals(currentP) ? "active" : "" %>">
            <span class="icon">💱</span> Taux de change
        </a>
        <a href="${pageContext.request.contextPath}/pages/frais.jsp"
           class="nav-item <%= "frais".equals(currentP) ? "active" : "" %>">
            <span class="icon">💸</span> Frais d'envoi
        </a>
        <a href="${pageContext.request.contextPath}/pages/envois.jsp"
           class="nav-item <%= "envois".equals(currentP) ? "active" : "" %>">
            <span class="icon">📤</span> Envois
        </a>

        <div class="nav-label" style="margin-top:12px;">Rapports</div>
        <a href="${pageContext.request.contextPath}/pages/releve.jsp"
           class="nav-item <%= "releve".equals(currentP) ? "active" : "" %>">
            <span class="icon">📄</span> Relevé d'opération
        </a>
        <a href="${pageContext.request.contextPath}/pages/recette.jsp"
           class="nav-item <%= "recette".equals(currentP) ? "active" : "" %>">
            <span class="icon">📊</span> Recette opérateur
        </a>
    </nav>

    <div style="padding:16px 20px; border-top:1px solid var(--border); font-size:0.75rem; color:var(--text-muted);">
        TransferMG &copy; 2024
    </div>
</aside>
