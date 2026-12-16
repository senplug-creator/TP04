<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="commun/header.jsp" %>

<h1 class="mb-4"><i class="bi bi-people-fill"></i> Liste des étudiants</h1>

<c:if test="${not empty sessionScope.messageFlash}">
  <div class="alert alert-${sessionScope.typeFlash} alert-dismissible fade show" role="alert">
    <c:choose>
      <c:when test="${sessionScope.typeFlash == 'success'}"><i class="bi bi-check-circle-fill"></i></c:when>
      <c:otherwise><i class="bi bi-exclamation-triangle-fill"></i></c:otherwise>
    </c:choose>
      ${sessionScope.messageFlash}
    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
  </div>
  <c:remove var="messageFlash" scope="session"/>
  <c:remove var="typeFlash" scope="session"/>
</c:if>

<a href="etudiants?action=nouveau" class="btn btn-primary mb-3">
  <i class="bi bi-plus-lg"></i> Ajouter un étudiant
</a>

<table class="table table-striped table-hover align-middle">
  <thead class="table-dark">
  <tr>
    <th>ID</th>
    <th>Nom</th>
    <th>Prénom</th>
    <th>Actions</th>
  </tr>
  </thead>
  <tbody>
  <c:forEach var="etudiant" items="${etudiants}">
    <tr>
      <td>${etudiant.id}</td>
      <td>${etudiant.nom}</td>
      <td>${etudiant.prenom}</td>
      <td>
        <a href="etudiants?action=modifier&id=${etudiant.id}" class="btn btn-sm btn-outline-secondary">
          <i class="bi bi-pencil-square"></i>
        </a>
        <a href="etudiants?action=supprimer&id=${etudiant.id}"
           class="btn btn-sm btn-outline-danger"
           onclick="return confirm('Confirmer la suppression ?');">
          <i class="bi bi-trash"></i>
        </a>
      </td>
    </tr>
  </c:forEach>
  </tbody>
</table>

<c:if test="${empty etudiants}">
  <p class="text-muted"><i class="bi bi-info-circle"></i> Aucun étudiant enregistré.</p>
</c:if>

<%@ include file="commun/footer.jsp" %>