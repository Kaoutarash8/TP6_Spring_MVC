<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
  <title>Produits</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body>

<div class="container mt-4">
  <h2>Gestion des Produits</h2>
  
  <!-- Formulaire de recherche -->
  <form action="${pageContext.request.contextPath}/produits/rechercher" method="get" class="row g-3 mb-3">
    <div class="col-auto">
      <input type="text" name="keyword" class="form-control" placeholder="Rechercher par nom..." value="${keyword}">
    </div>
    <div class="col-auto">
      <button type="submit" class="btn btn-primary">Rechercher</button>
    </div>
    <div class="col-auto">
      <a href="${pageContext.request.contextPath}/produits" class="btn btn-secondary">Tous les produits</a>
    </div>
  </form>
  
  <a href="${pageContext.request.contextPath}/produits/nouveau" class="btn btn-primary my-3">Nouveau</a>

  <!-- Affichage du résultat de recherche -->
  <c:if test="${not empty keyword}">
    <p class="alert alert-info">Résultats pour : <strong>${keyword}</strong></p>
  </c:if>

  <table class="table table-bordered">
    <thead class="table-primary">
      <tr>
        <th>ID</th><th>Nom</th><th>Prix</th><th>Stock</th><th>Actions</th>
      </tr>
    </thead>
    <tbody>
      <c:forEach var="p" items="${produits}">
        <tr>
          <td>${p.id}</td>
          <td>${p.nom}</td>
          <td>${p.prix} MAD</td>
          <td>${p.stock}</td>
          <td>

            <a href="${pageContext.request.contextPath}/produits/modifier/${p.id}" class="btn btn-primary btn-sm">Modifier</a>
            <a href="${pageContext.request.contextPath}/produits/supprimer/${p.id}" class="btn btn-primary btn-sm" onclick="return confirm('Supprimer ?')">Supprimer</a>
           </td>
         </tr>
      </c:forEach>
      <c:if test="${empty produits}">
        <tr><td colspan="5" class="text-center">Aucun produit.</td></tr>
      </c:if>
    </tbody>
  </table>
</div>

</body>
</html>