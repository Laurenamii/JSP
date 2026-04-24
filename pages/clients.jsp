<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%
    request.setAttribute("currentPage", "clients");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>TransferMG – Clients</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<%@ include file="../nav.jsp" %>

<div class="main">
    <div class="topbar">
        <div>
            <div style="font-size:1.1rem;font-weight:600;">Clients</div>
            <div class="breadcrumb">Gestion &rsaquo; Clients</div>
        </div>
        <button class="btn btn-primary" onclick="openModal('modalAjout')">＋ Nouveau client</button>
    </div>

    <div class="content">

        <%-- Alertes --%>
        <% if (request.getAttribute("success") != null) { %>
            <div class="alert alert-success">✓ ${success}</div>
        <% } %>
        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-error">✗ ${error}</div>
        <% } %>

        <div class="card">
            <div class="card-header">
                <span class="card-title">👤 Liste des clients</span>
                <%-- Recherche LIKE --%>
                <form method="GET" action="${pageContext.request.contextPath}/ClientServlet">
                    <input type="hidden" name="action" value="search">
                    <div class="search-bar" style="margin:0">
                        <input type="text" name="q" placeholder="Rechercher un client…"
                               value="${param.q}" />
                        <button type="submit" class="btn btn-secondary btn-sm">🔍</button>
                        <% if (request.getParameter("q") != null && !request.getParameter("q").isEmpty()) { %>
                            <a href="${pageContext.request.contextPath}/pages/clients.jsp"
                               class="btn btn-secondary btn-sm">✕ Effacer</a>
                        <% } %>
                    </div>
                </form>
            </div>

            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>Téléphone</th>
                            <th>Nom</th>
                            <th>Sexe</th>
                            <th>Pays</th>
                            <th>Solde</th>
                            <th>Email</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% List<?> clients = (List<?>) request.getAttribute("clients");
                           if (clients == null || clients.isEmpty()) { %>
                        <tr>
                            <td colspan="7" style="text-align:center;color:var(--text-muted);padding:28px;">
                                Aucun client trouvé
                            </td>
                        </tr>
                        <% } %>
                        <%--
                        <c:forEach var="c" items="${clients}">
                        <tr>
                            <td class="text-mono">${c.numtel}</td>
                            <td>${c.nom}</td>
                            <td>
                                <span class="badge ${c.sexe == 'M' ? 'badge-blue' : 'badge-red'}">
                                    ${c.sexe == 'M' ? '♂ Homme' : '♀ Femme'}
                                </span>
                            </td>
                            <td>${c.pays}</td>
                            <td class="text-mono text-success">${c.solde} €</td>
                            <td>${c.mail}</td>
                            <td>
                                <div class="flex">
                                    <button class="btn btn-secondary btn-sm"
                                        onclick="openEdit('${c.numtel}','${c.nom}','${c.sexe}','${c.pays}','${c.solde}','${c.mail}')">
                                        ✏️
                                    </button>
                                    <form method="POST" action="${pageContext.request.contextPath}/ClientServlet"
                                          onsubmit="return confirm('Supprimer ce client ?')">
                                        <input type="hidden" name="action" value="delete">
                                        <input type="hidden" name="numtel" value="${c.numtel}">
                                        <button type="submit" class="btn btn-danger btn-sm">🗑</button>
                                    </form>
                                </div>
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

<!-- ═══ MODAL AJOUT ═══ -->
<div id="modalAjout" class="modal-backdrop">
    <div class="modal">
        <div class="modal-title">➕ Ajouter un client</div>
        <form method="POST" action="${pageContext.request.contextPath}/ClientServlet">
            <input type="hidden" name="action" value="create">
            <div class="form-grid">
                <div class="form-group">
                    <label>Numéro de téléphone *</label>
                    <input type="text" name="numtel" placeholder="ex: 0341234567" required>
                </div>
                <div class="form-group">
                    <label>Nom complet *</label>
                    <input type="text" name="nom" placeholder="Nom Prénom" required>
                </div>
                <div class="form-group">
                    <label>Sexe *</label>
                    <select name="sexe" required>
                        <option value="">-- Choisir --</option>
                        <option value="M">Masculin</option>
                        <option value="F">Féminin</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Pays *</label>
                    <input type="text" name="pays" placeholder="ex: Madagascar" required>
                </div>
                <div class="form-group">
                    <label>Solde initial (€)</label>
                    <input type="number" name="solde" value="0" min="0">
                </div>
                <div class="form-group">
                    <label>Email</label>
                    <input type="email" name="mail" placeholder="email@exemple.com">
                </div>
            </div>
            <div class="modal-actions">
                <button type="button" class="btn btn-secondary" onclick="closeModal('modalAjout')">Annuler</button>
                <button type="submit" class="btn btn-primary">Enregistrer</button>
            </div>
        </form>
    </div>
</div>

<!-- ═══ MODAL MODIFICATION ═══ -->
<div id="modalEdit" class="modal-backdrop">
    <div class="modal">
        <div class="modal-title">✏️ Modifier le client</div>
        <form method="POST" action="${pageContext.request.contextPath}/ClientServlet">
            <input type="hidden" name="action" value="update">
            <div class="form-grid">
                <div class="form-group">
                    <label>Numéro de téléphone</label>
                    <input type="text" id="edit-numtel" name="numtel" readonly
                           style="opacity:0.6;cursor:not-allowed;">
                </div>
                <div class="form-group">
                    <label>Nom complet *</label>
                    <input type="text" id="edit-nom" name="nom" required>
                </div>
                <div class="form-group">
                    <label>Sexe *</label>
                    <select id="edit-sexe" name="sexe" required>
                        <option value="M">Masculin</option>
                        <option value="F">Féminin</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Pays *</label>
                    <input type="text" id="edit-pays" name="pays" required>
                </div>
                <div class="form-group">
                    <label>Solde (€)</label>
                    <input type="number" id="edit-solde" name="solde" min="0">
                </div>
                <div class="form-group">
                    <label>Email</label>
                    <input type="email" id="edit-mail" name="mail">
                </div>
            </div>
            <div class="modal-actions">
                <button type="button" class="btn btn-secondary" onclick="closeModal('modalEdit')">Annuler</button>
                <button type="submit" class="btn btn-primary">Mettre à jour</button>
            </div>
        </form>
    </div>
</div>

<script>
function openModal(id) {
    document.getElementById(id).classList.add('open');
}
function closeModal(id) {
    document.getElementById(id).classList.remove('open');
}
function openEdit(numtel, nom, sexe, pays, solde, mail) {
    document.getElementById('edit-numtel').value = numtel;
    document.getElementById('edit-nom').value = nom;
    document.getElementById('edit-sexe').value = sexe;
    document.getElementById('edit-pays').value = pays;
    document.getElementById('edit-solde').value = solde;
    document.getElementById('edit-mail').value = mail;
    openModal('modalEdit');
}
// Fermer en cliquant sur le fond
document.querySelectorAll('.modal-backdrop').forEach(bd => {
    bd.addEventListener('click', e => {
        if (e.target === bd) bd.classList.remove('open');
    });
});
</script>

</body>
</html>
