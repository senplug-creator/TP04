<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8">
  <title>Gestion des Étudiants - Supdeco</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4">
  <div class="container">
    <a class="navbar-brand" href="${pageContext.request.contextPath}/etudiants?action=liste">
      <img src="${pageContext.request.contextPath}/images/logo-supdeco.png" alt="Logo SUPDECO" width="80">
    </a>
    <div class="navbar-nav">
      <a class="nav-link" href="${pageContext.request.contextPath}/etudiants?action=liste">Étudiants</a>
    </div>
  </div>
</nav>
<div class="container">