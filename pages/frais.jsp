<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%
    request.setAttribute("currentPage", "frais");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>TransferMG – Frais d'envoi</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<%@ include file="../nav.jsp" %>

<div class="main">
    <div class="topbar">
        <div>
            <div style="font-size:1.1rem;font-weight:600;">Frais d'envoi</div>
            <div class="breadcrumb">Gestion &rsaquo; Frais</div>
        </div>
        <button class="btn btn-primary" onclick="openModal('modalAjout')">＋ Nouveau barème</button>
    </div>

    <div class="content">

        <% if (request.getAttribute("success") != null) { %>
            <div class="alert alert-success">✓ ${success}</div>
        <% } %>

        <div class="alert alert-info">
            💡 Exemple : de 1 € à 10 € → Frais : 0,5 €
        </div>

        <div class="card">
            <div class="card-header">
                <span class="card-title">💸 Barème des frais</span>
            </div>
            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Montant min (€)</th>
                            <th>Montant max (€)</th>
                            <th>Frais appliqués (€)</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% List<?> frais = (List<?>) request.getAttribute("frais");
                           if (frais == null || frais.isEmpty()) { %>
                        <tr>
                            <td colspan="5" style="text-align:center;color:var(--text-muted);padding:28px;">
                                Aucun barème enregistré
                            </td>
                        </tr>
                        <% } %>
                        <%--
                        <c:forEach var="f" items="${frais}">
                        <tr>
                            <td class="text-mono"><span class="badge badge-blue">${f.idfrais}</span></td>
                            <td class="text-mono">${f.montant1} €</td>
                            <td class="text-mono">${f.montant2} €</td>
                            <td class="text-mono text-warning">${f.frais} €</td>
                            <td>
                                <div class="flex">
                                    <button class="btn btn-secondary btn-sm"
                                        onclick="openEdit('${f.idfrais}','${f.montant1}','${f.montant2}','${f.frais}')">✏️</button>
                                    <form method="POST" action="${pageContext.request.contextPath}/FraisServlet"
                                          onsubmit="return confirm('Supprimer ce barème ?')">
                                        <input type="hidden" name="action" value="delete">
                                        <input type="hidden" name="idfrais" value="${f.idfrais}">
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
        <div class="modal-title">➕ Nouveau barème de frais</div>
        <form method="POST" action="${pageContext.request.contextPath}/FraisServlet">
            <input type="hidden" name="action" value="create">
            <div class="form-grid">
                <div class="form-group">
                    <label>ID Frais *</label>
                    <input type="text" name="idfrais" placeholder="ex: FR001" required>
                </div>
                <div class="form-group">
                    <label>Montant min (€) *</label>
                    <input type="number" name="montant1" placeholder="ex: 1" min="0" required>
                </div>
                <div class="form-group">
                    <label>Montant max (€) *</label>
                    <input type="number" name="montant2" placeholder="ex: 10" min="1" required>
                </div>
                <div class="form-group">
                    <label>Frais (€) *</label>
                    <input type="number" name="frais" placeholder="ex: 0.5" min="0" step="0.01" required>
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
        <div class="modal-title">✏️ Modifier le barème</div>
        <form method="POST" action="${pageContext.request.contextPath}/FraisServlet">
            <input type="hidden" name="action" value="update">
            <div class="form-grid">
                <div class="form-group">
                    <label>ID Frais</label>
                    <input type="text" id="edit-idfrais" name="idfrais" readonly style="opacity:0.6">
                </div>
                <div class="form-group">
                    <label>Montant min (€) *</label>
                    <input type="number" id="edit-m1" name="montant1" required>
                </div>
                <div class="form-group">
                    <label>Montant max (€) *</label>
                    <input type="number" id="edit-m2" name="montant2" required>
                </div>
                <div class="form-group">
                    <label>Frais (€) *</label>
                    <input type="number" id="edit-frais" name="frais" step="0.01" required>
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
function openEdit(id, m1, m2, fr) {
    document.getElementById('edit-idfrais').value = id;
    document.getElementById('edit-m1').value = m1;
    document.getElementById('edit-m2').value = m2;
    document.getElementById('edit-frais').value = fr;
    openModal('modalEdit');
}
document.querySelectorAll('.modal-backdrop').forEach(bd =>
    bd.addEventListener('click', e => { if (e.target === bd) bd.classList.remove('open'); })
);
</script>
</body>
</html>
