<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%
    request.setAttribute("currentPage", "envois");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>TransferMG – Envois</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<%@ include file="../nav.jsp" %>

<div class="main">
    <div class="topbar">
        <div>
            <div style="font-size:1.1rem;font-weight:600;">Envois d'argent</div>
            <div class="breadcrumb">Gestion &rsaquo; Envois</div>
        </div>
        <button class="btn btn-primary" onclick="openModal('modalEnvoi')">📤 Nouvel envoi</button>
    </div>

    <div class="content">

        <% if (request.getAttribute("success") != null) { %>
            <div class="alert alert-success">✓ ${success}</div>
        <% } %>
        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-error">✗ ${error}</div>
        <% } %>

        <!-- Recherche par date -->
        <div class="card">
            <div class="card-header">
                <span class="card-title">🔍 Rechercher par date</span>
            </div>
            <form method="GET" action="${pageContext.request.contextPath}/EnvoiServlet">
                <input type="hidden" name="action" value="searchDate">
                <div class="form-grid" style="margin-bottom:16px;">
                    <div class="form-group">
                        <label>Date de début</label>
                        <input type="date" name="dateDebut" value="${param.dateDebut}">
                    </div>
                    <div class="form-group">
                        <label>Date de fin</label>
                        <input type="date" name="dateFin" value="${param.dateFin}">
                    </div>
                    <div class="form-group">
                        <label>Numéro envoyeur (optionnel)</label>
                        <input type="text" name="numEnvoyeur" placeholder="ex: 0341234567"
                               value="${param.numEnvoyeur}">
                    </div>
                </div>
                <div class="flex">
                    <button type="submit" class="btn btn-primary btn-sm">🔍 Rechercher</button>
                    <a href="${pageContext.request.contextPath}/pages/envois.jsp"
                       class="btn btn-secondary btn-sm">✕ Réinitialiser</a>
                </div>
            </form>
        </div>

        <!-- Liste des envois -->
        <div class="card">
            <div class="card-header">
                <span class="card-title">📤 Liste des envois</span>
                <span class="text-muted" style="font-size:0.8rem;">
                    ${totalEnvois != null ? totalEnvois : '0'} opération(s)
                </span>
            </div>
            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Envoyeur</th>
                            <th>Récepteur</th>
                            <th>Montant envoyé</th>
                            <th>Frais</th>
                            <th>Montant reçu</th>
                            <th>Date</th>
                            <th>Raison</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% List<?> envois = (List<?>) request.getAttribute("envois");
                           if (envois == null || envois.isEmpty()) { %>
                        <tr>
                            <td colspan="9" style="text-align:center;color:var(--text-muted);padding:28px;">
                                Aucun envoi trouvé
                            </td>
                        </tr>
                        <% } %>
                        <%--
                        <c:forEach var="e" items="${envois}">
                        <tr>
                            <td class="text-mono"><span class="badge badge-blue">${e.idEnv}</span></td>
                            <td>${e.numEnvoyeur}</td>
                            <td>${e.numRecepteur}</td>
                            <td class="text-mono text-danger">−${e.montant} €</td>
                            <td class="text-mono text-warning">${e.frais} €</td>
                            <td class="text-mono text-success">+${e.montantRecu} Ar</td>
                            <td>${e.date}</td>
                            <td>${e.raison}</td>
                            <td>
                                <form method="POST" action="${pageContext.request.contextPath}/EnvoiServlet"
                                      onsubmit="return confirm('Supprimer cet envoi ?')">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="idEnv" value="${e.idEnv}">
                                    <button type="submit" class="btn btn-danger btn-sm">🗑</button>
                                </form>
                            </td>
                        </tr>
                        </c:forEach>
                        --%>
                    </tbody>
                </table>
            </div>
        </div>

    </div>
</div>

<!-- MODAL NOUVEL ENVOI -->
<div id="modalEnvoi" class="modal-backdrop">
    <div class="modal">
        <div class="modal-title">📤 Effectuer un envoi</div>
        <div class="alert alert-info" style="margin-bottom:16px;">
            ⚠️ L'envoi se fait toujours vers un pays étranger.
            Le solde de l'envoyeur sera débité (montant + frais),
            et le récepteur recevra le montant converti en Ariary.
        </div>
        <form method="POST" action="${pageContext.request.contextPath}/EnvoiServlet">
            <input type="hidden" name="action" value="create">
            <div class="form-grid">
                <div class="form-group">
                    <label>ID Envoi *</label>
                    <input type="text" name="idEnv" placeholder="ex: ENV001" required>
                </div>
                <div class="form-group">
                    <label>Numéro Envoyeur *</label>
                    <input type="text" name="numEnvoyeur" placeholder="ex: 0341234567" required>
                </div>
                <div class="form-group">
                    <label>Numéro Récepteur *</label>
                    <input type="text" name="numRecepteur" placeholder="ex: 0321234567" required>
                </div>
                <div class="form-group">
                    <label>Montant à envoyer (€) *</label>
                    <input type="number" name="montant" placeholder="ex: 50" min="1" step="0.01" required>
                </div>
                <div class="form-group" style="grid-column: 1 / -1;">
                    <label>Raison du transfert *</label>
                    <input type="text" name="raison" placeholder="ex: Cadeau, Médicaments…" required>
                </div>
            </div>
            <div class="modal-actions">
                <button type="button" class="btn btn-secondary" onclick="closeModal('modalEnvoi')">Annuler</button>
                <button type="submit" class="btn btn-primary">✅ Confirmer l'envoi</button>
            </div>
        </form>
    </div>
</div>

<script>
function openModal(id) { document.getElementById(id).classList.add('open'); }
function closeModal(id) { document.getElementById(id).classList.remove('open'); }
document.querySelectorAll('.modal-backdrop').forEach(bd =>
    bd.addEventListener('click', e => { if (e.target === bd) bd.classList.remove('open'); })
);
</script>
</body>
</html>
