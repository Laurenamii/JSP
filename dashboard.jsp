<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%
    request.setAttribute("currentPage", "dashboard");
    // Ces valeurs viennent normalement de votre Servlet/DAO
    // Exemple : int totalClients = (int) request.getAttribute("totalClients");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>TransferMG – Tableau de bord</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<%@ include file="nav.jsp" %>

<div class="main">
    <div class="topbar">
        <div>
            <div class="topbar h1" style="font-size:1.1rem;font-weight:600;">Tableau de bord</div>
            <div class="breadcrumb">Vue générale du système</div>
        </div>
        <a href="${pageContext.request.contextPath}/pages/envois.jsp" class="btn btn-primary">
            ＋ Nouvel envoi
        </a>
    </div>

    <div class="content">

        <%-- Messages de succès/erreur --%>
        <% if (request.getAttribute("success") != null) { %>
            <div class="alert alert-success">✓ ${success}</div>
        <% } %>

        <%-- Statistiques --%>
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-label">CLIENTS INSCRITS</div>
                <div class="stat-value text-accent">${totalClients != null ? totalClients : '—'}</div>
                <div class="stat-sub">Comptes actifs</div>
            </div>
            <div class="stat-card green">
                <div class="stat-label">ENVOIS CE MOIS</div>
                <div class="stat-value text-success">${envoisMois != null ? envoisMois : '—'}</div>
                <div class="stat-sub">Transactions</div>
            </div>
            <div class="stat-card purple">
                <div class="stat-label">RECETTE TOTALE</div>
                <div class="stat-value" style="color:var(--accent2);">
                    ${recetteTotal != null ? recetteTotal : '—'} €
                </div>
                <div class="stat-sub">Somme des frais</div>
            </div>
            <div class="stat-card orange">
                <div class="stat-label">TAUX ACTUEL</div>
                <div class="stat-value" style="color:var(--warning);">4 800</div>
                <div class="stat-sub">Ariary / Euro</div>
            </div>
        </div>

        <%-- Derniers envois --%>
        <div class="card">
            <div class="card-header">
                <span class="card-title">📤 Derniers envois</span>
                <a href="${pageContext.request.contextPath}/pages/envois.jsp" class="btn btn-secondary btn-sm">
                    Voir tout
                </a>
            </div>
            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Envoyeur</th>
                            <th>Récepteur</th>
                            <th>Montant</th>
                            <th>Date</th>
                            <th>Raison</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%-- À remplacer par une boucle JSTL/Java sur votre liste --%>
                        <% List<?> dernierEnvois = (List<?>) request.getAttribute("dernierEnvois");
                           if (dernierEnvois == null || dernierEnvois.isEmpty()) { %>
                        <tr>
                            <td colspan="6" style="text-align:center; color:var(--text-muted); padding:24px;">
                                Aucun envoi enregistré
                            </td>
                        </tr>
                        <% } %>
                        <%-- Exemple avec forEach JSTL :
                        <c:forEach var="e" items="${dernierEnvois}">
                            <tr>
                                <td class="text-mono">${e.idEnv}</td>
                                <td>${e.nomEnvoyeur}</td>
                                <td>${e.nomRecepteur}</td>
                                <td class="text-success text-mono">${e.montant} €</td>
                                <td>${e.date}</td>
                                <td>${e.raison}</td>
                            </tr>
                        </c:forEach>
                        --%>
                    </tbody>
                </table>
            </div>
        </div>

    </div><!-- /content -->
</div><!-- /main -->

</body>
</html>
