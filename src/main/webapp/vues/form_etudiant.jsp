<%@ page contentType="text/html;charset=UTF-8" %>
<%@ include file="commun/header.jsp" %>

<h1 class="mb-4">
    <% if (request.getAttribute("etudiant") != null) { %>
    <i class="bi bi-pencil-square"></i> Modifier l'étudiant
    <% } else { %>
    <i class="bi bi-person-plus-fill"></i> Ajouter un étudiant
    <% } %>
</h1>

<form method="post" action="etudiants" class="needs-validation" novalidate>
    <input type="hidden" name="id" value="${not empty etudiant ? etudiant.id : 0}">

    <div class="mb-3">
        <label class="form-label">Nom</label>
        <input type="text" name="nom" class="form-control" required minlength="2"
               value="${etudiant.nom}">
        <div class="invalid-feedback">Le nom est obligatoire (2 caractères minimum).</div>
    </div>
    <div class="mb-3">
        <label class="form-label">Prénom</label>
        <input type="text" name="prenom" class="form-control" required minlength="2"
               value="${etudiant.prenom}">
        <div class="invalid-feedback">Le prénom est obligatoire (2 caractères minimum).</div>
    </div>
    <button type="submit" class="btn btn-success">
        <i class="bi bi-save"></i> Enregistrer
    </button>
    <a href="etudiants?action=liste" class="btn btn-secondary">Annuler</a>
</form>

<script>
    // Validation Bootstrap côté client
    (() => {
        'use strict';
        const forms = document.querySelectorAll('.needs-validation');
        Array.from(forms).forEach(form => {
            form.addEventListener('submit', event => {
                if (!form.checkValidity()) {
                    event.preventDefault();
                    event.stopPropagation();
                }
                form.classList.add('was-validated');
            }, false);
        });
    })();
</script>

<%@ include file="commun/footer.jsp" %>