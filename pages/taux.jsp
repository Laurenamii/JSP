<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%
    request.setAttribute("currentPage", "taux");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>TransferMG – Taux de change</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<%@ include file="../nav.jsp" %>

<div class="main">
    <div class="topbar">
        <div>
            <div style="font-size:1.1rem;font-weight:600;">Taux de change</div>
            <div class="breadcrumb">Gestion &rsaquo; Taux</div>
        </div>
        <button class="btn btn-primary" onclick="openModal('modalAjout')">＋ Nouveau taux</button>
    </div>

    <div class="content">

        <% if (request.getAttribute("success") != null) { %>
            <div class="alert alert-success">✓ ${success}</div>
        <% } %>

        <div class="alert alert-info">
            💱 Exemple : Montant1 = 1 Euro → Montant2 = 4 800 Ariary
        </div>

        <div class="card">
            <div class="card-header">
                <span class="card-title">💱 Liste des taux</span>
            </div>
            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>ID Taux</th>
                            <th>Montant 1 (€ Euro)</th>
                            <th>Montant 2 (Ariary)</th>
                            <th>Taux appliqué</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% List<?> taux = (List<?>) request.getAttribute("taux");
                           if (taux == null || taux.isEmpty()) { %>
                        <tr>
                            <td colspan="5" style="text-align:center;color:var(--text-muted);padding:28px;">
                                Aucun taux enregistré
                            </td>
                        </tr>
                        <% } %>
                        <%--
                        <c:forEach var="t" items="${taux}">
                        <tr>
                            <td class="text-mono badge badge-blue">${t.idtaux}</td>
                            <td class="text-mono">${t.montant1} €</td>
                            <td class="text-mono text-success">${t.montant2} Ar</td>
                            <td class="text-mono">1 € = <strong>${t.montant2 / t.montant1}</strong> Ar</td>
                            <td>
                                <div class="flex">
                                    <button class="btn btn-secondary btn-sm"
                                        onclick="openEdit('${t.idtaux}','${t.montant1}','${t.montant2}')">✏️</button>
                                    <form method="POST" action="${pageContext.request.contextPath}/TauxServlet"
                                          onsubmit="return confirm('Supprimer ce taux ?')">
                                        <input type="hidden" name="action" value="delete">
                                        <input type="hidden" name="idtaux" value="${t.idtaux}">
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

<!-- MODAL AJOUT -->
<div id="modalAjout" class="modal-backdrop">
    <div class="modal">
        <div class="modal-title">➕ Ajouter un taux</div>
        <form method="POST" action="${pageContext.request.contextPath}/TauxServlet">
            <input type="hidden" name="action" value="create">
            <div class="form-grid">
                <div class="form-group">
                    <label>ID Taux *</label>
                    <input type="text" name="idtaux" placeholder="ex: TX001" required>
                </div>
                <div class="form-group">
                    <label>Montant 1 (€ Euro) *</label>
                    <input type="number" name="montant1" placeholder="ex: 1" min="1" required>
                </div>
                <div class="form-group">
                    <label>Montant 2 (Ariary) *</label>
                    <input type="number" name="montant2" placeholder="ex: 4800" min="1" required>
                </div>
            </div>
            <div class="modal-actions">
                <button type="button" class="btn btn-secondary" onclick="closeModal('modalAjout')">Annuler</button>
                <button type="submit" class="btn btn-primary">Enregistrer</button>
            </div>
        </form>
    </div>
</div>

<!-- MODAL EDIT -->
<div id="modalEdit" class="modal-backdrop">
    <div class="modal">
        <div class="modal-title">✏️ Modifier le taux</div>
        <form method="POST" action="${pageContext.request.contextPath}/TauxServlet">
            <input type="hidden" name="action" value="update">
            <div class="form-grid">
                <div class="form-group">
                    <label>ID Taux</label>
                    <input type="text" id="edit-idtaux" name="idtaux" readonly style="opacity:0.6">
                </div>
                <div class="form-group">
                    <label>Montant 1 (€ Euro) *</label>
                    <input type="number" id="edit-montant1" name="montant1" required>
                </div>
                <div class="form-group">
                    <label>Montant 2 (Ariary) *</label>
                    <input type="number" id="edit-montant2" name="montant2" required>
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
function openModal(id) { document.getElementById(id).classList.add('open'); }
function closeModal(id) { document.getElementById(id).classList.remove('open'); }
function openEdit(id, m1, m2) {
    document.getElementById('edit-idtaux').value = id;
    document.getElementById('edit-montant1').value = m1;
    document.getElementById('edit-montant2').value = m2;
    openModal('modalEdit');
}
document.querySelectorAll('.modal-backdrop').forEach(bd =>
    bd.addEventListener('click', e => { if (e.target === bd) bd.classList.remove('open'); })
);
</script>
</body>
</html>
