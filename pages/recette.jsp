<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    request.setAttribute("currentPage", "recette");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>TransferMG – Recette opérateur</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<%@ include file="../nav.jsp" %>

<div class="main">
    <div class="topbar">
        <div>
            <div style="font-size:1.1rem;font-weight:600;">Recette de l'opérateur</div>
            <div class="breadcrumb">Rapports &rsaquo; Recette</div>
        </div>
    </div>

    <div class="content">

        <!-- Résumé global -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-label">RECETTE TOTALE (TOUS TEMPS)</div>
                <div class="stat-value text-accent">${recetteTotal != null ? recetteTotal : '—'} €</div>
                <div class="stat-sub">Somme de tous les frais d'envoi</div>
            </div>
            <div class="stat-card green">
                <div class="stat-label">NOMBRE D'OPÉRATIONS</div>
                <div class="stat-value text-success">${nbOperations != null ? nbOperations : '—'}</div>
                <div class="stat-sub">Envois effectués</div>
            </div>
            <div class="stat-card orange">
                <div class="stat-label">FRAIS MOYEN PAR OP.</div>
                <div class="stat-value" style="color:var(--warning);">
                    ${fraisMoyen != null ? fraisMoyen : '—'} €
                </div>
                <div class="stat-sub">Moyenne des frais</div>
            </div>
        </div>

        <!-- Filtrage par période -->
        <div class="card">
            <div class="card-header">
                <span class="card-title">📅 Recette par période</span>
            </div>
            <form method="GET" action="${pageContext.request.contextPath}/RecetteServlet">
                <input type="hidden" name="action" value="periode">
                <div class="form-grid" style="margin-bottom:16px;">
                    <div class="form-group">
                        <label>Date de début</label>
                        <input type="date" name="dateDebut" value="${param.dateDebut}">
                    </div>
                    <div class="form-group">
                        <label>Date de fin</label>
                        <input type="date" name="dateFin" value="${param.dateFin}">
                    </div>
                </div>
                <button type="submit" class="btn btn-primary btn-sm">📊 Calculer</button>
            </form>

            <% if (request.getAttribute("recettePeriode") != null) { %>
            <div class="divider"></div>
            <div class="releve-total">
                <div>
                    <div class="text-muted" style="font-size:0.75rem;">RECETTE SUR LA PÉRIODE</div>
                    <div class="text-mono" style="font-size:1.5rem;font-weight:700;color:var(--accent);">
                        ${recettePeriode} €
                    </div>
                </div>
                <div>
                    <div class="text-muted" style="font-size:0.75rem;">OPÉRATIONS</div>
                    <div class="text-mono" style="font-size:1.5rem;font-weight:700;">
                        ${nbOpsPeriode}
                    </div>
                </div>
            </div>
            <% } %>
        </div>

        <!-- Détail par envoi -->
        <div class="card">
            <div class="card-header">
                <span class="card-title">📋 Détail des recettes</span>
            </div>
            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>ID Envoi</th>
                            <th>Envoyeur</th>
                            <th>Montant transféré (€)</th>
                            <th>Frais perçus (€)</th>
                            <th>Date</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% java.util.List<?> recetteDetail = (java.util.List<?>) request.getAttribute("recetteDetail");
                           if (recetteDetail == null || recetteDetail.isEmpty()) { %>
                        <tr>
                            <td colspan="5" style="text-align:center;color:var(--text-muted);padding:28px;">
                                Aucune donnée disponible
                            </td>
                        </tr>
                        <% } %>
                        <%--
                        <c:forEach var="r" items="${recetteDetail}">
                        <tr>
                            <td class="text-mono"><span class="badge badge-blue">${r.idEnv}</span></td>
                            <td>${r.numEnvoyeur}</td>
                            <td class="text-mono">${r.montant} €</td>
                            <td class="text-mono text-success">+${r.frais} €</td>
                            <td>${r.date}</td>
                        </tr>
                        </c:forEach>
                        --%>
                    </tbody>
                </table>
            </div>
        </div>

    </div>
</div>

</body>
</html>
