<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%
    request.setAttribute("currentPage", "releve");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>TransferMG – Relevé d'opération</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<%@ include file="../nav.jsp" %>

<div class="main">
    <div class="topbar">
        <div>
            <div style="font-size:1.1rem;font-weight:600;">Relevé d'opération</div>
            <div class="breadcrumb">Rapports &rsaquo; Relevé mensuel</div>
        </div>
    </div>

    <div class="content">

        <!-- Formulaire de sélection -->
        <div class="card">
            <div class="card-header">
                <span class="card-title">🔍 Paramètres du relevé</span>
            </div>
            <form method="GET" action="${pageContext.request.contextPath}/ReleveServlet">
                <input type="hidden" name="action" value="afficher">
                <div class="form-grid" style="margin-bottom:20px;">
                    <div class="form-group">
                        <label>Numéro du client envoyeur *</label>
                        <input type="text" name="numtel" placeholder="ex: 0341234567"
                               value="${param.numtel}" required>
                    </div>
                    <div class="form-group">
                        <label>Mois *</label>
                        <select name="mois" required>
                            <option value="">-- Choisir --</option>
                            <option value="1"  <%= "1".equals(param.mois) ? "selected" : "" %>>Janvier</option>
                            <option value="2"  <%= "2".equals(param.mois) ? "selected" : "" %>>Février</option>
                            <option value="3"  <%= "3".equals(param.mois) ? "selected" : "" %>>Mars</option>
                            <option value="4"  <%= "4".equals(param.mois) ? "selected" : "" %>>Avril</option>
                            <option value="5"  <%= "5".equals(param.mois) ? "selected" : "" %>>Mai</option>
                            <option value="6"  <%= "6".equals(param.mois) ? "selected" : "" %>>Juin</option>
                            <option value="7"  <%= "7".equals(param.mois) ? "selected" : "" %>>Juillet</option>
                            <option value="8"  <%= "8".equals(param.mois) ? "selected" : "" %>>Août</option>
                            <option value="9"  <%= "9".equals(param.mois) ? "selected" : "" %>>Septembre</option>
                            <option value="10" <%= "10".equals(param.mois) ? "selected" : "" %>>Octobre</option>
                            <option value="11" <%= "11".equals(param.mois) ? "selected" : "" %>>Novembre</option>
                            <option value="12" <%= "12".equals(param.mois) ? "selected" : "" %>>Décembre</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Année *</label>
                        <input type="number" name="annee" placeholder="ex: 2024"
                               value="${param.annee != null ? param.annee : '2024'}"
                               min="2020" max="2099" required>
                    </div>
                </div>
                <div class="flex">
                    <button type="submit" class="btn btn-primary">📋 Afficher le relevé</button>
                </div>
            </form>
        </div>

        <!-- Résultats du relevé -->
        <% if (request.getAttribute("client") != null) { %>

        <div class="releve-header">
            <div class="flex" style="justify-content:space-between;flex-wrap:wrap;gap:16px;">
                <div>
                    <div style="font-size:1.3rem;font-weight:700;color:var(--accent);">
                        📄 Relevé — ${moisLabel} ${annee}
                    </div>
                    <div style="margin-top:8px;color:var(--text-dim);font-size:0.875rem;">
                        <span class="text-mono">${client.numtel}</span> &nbsp;·&nbsp;
                        ${client.nom} &nbsp;·&nbsp;
                        ${client.sexe == 'M' ? 'Masculin' : 'Féminin'}
                    </div>
                </div>
                <!-- Bouton générer PDF : pointe sur votre servlet qui utilise iText/OpenPDF -->
                <a href="${pageContext.request.contextPath}/ReleveServlet?action=pdf&numtel=${param.numtel}&mois=${param.mois}&annee=${param.annee}"
                   class="btn btn-success">
                    📥 Télécharger PDF
                </a>
            </div>

            <div class="releve-total">
                <div>
                    <div class="text-muted" style="font-size:0.75rem;">SOLDE ACTUEL</div>
                    <div class="text-mono" style="font-size:1.4rem;font-weight:700;color:var(--success);">
                        ${client.solde} €
                    </div>
                </div>
                <div style="text-align:right;">
                    <div class="text-muted" style="font-size:0.75rem;">TOTAL DÉBIT CE MOIS</div>
                    <div class="text-mono" style="font-size:1.4rem;font-weight:700;color:var(--danger);">
                        −${totalDebit} €
                    </div>
                </div>
            </div>
        </div>

        <!-- Tableau des opérations -->
        <div class="card">
            <div class="card-header">
                <span class="card-title">Opérations du mois</span>
                <span class="badge badge-blue">${nombreOps} opération(s)</span>
            </div>
            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>Date</th>
                            <th>Raison</th>
                            <th>Nom du récepteur</th>
                            <th>N° Récepteur</th>
                            <th>Montant (€)</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% List<?> operations = (List<?>) request.getAttribute("operations");
                           if (operations == null || operations.isEmpty()) { %>
                        <tr>
                            <td colspan="5" style="text-align:center;color:var(--text-muted);padding:24px;">
                                Aucune opération ce mois-ci
                            </td>
                        </tr>
                        <% } %>
                        <%--
                        <c:forEach var="op" items="${operations}">
                        <tr>
                            <td class="text-mono">${op.date}</td>
                            <td>${op.raison}</td>
                            <td>${op.nomRecepteur}</td>
                            <td class="text-mono">${op.numRecepteur}</td>
                            <td class="text-mono text-danger">−${op.montant} €</td>
                        </tr>
                        </c:forEach>
                        --%>
                    </tbody>
                </table>
            </div>
        </div>

        <% } %>

    </div>
</div>

</body>
</html>
