<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
  <title>Formulaire Produit</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body>

<div class="container mt-4" style="max-width:500px">

  <c:choose>
    <c:when test="${empty produit.id}">
      <h2>Nouveau Produit</h2>
    </c:when>
    <c:otherwise>
      <h2>Modifier Produit</h2>
    </c:otherwise>
  </c:choose>

  <form action="<c:url value='/produits/sauvegarder'/>" method="post">

    <input type="hidden" name="id" value="<c:out value='${produit.id}'/>">

    <div class="mb-3">
      <label>Nom</label>
      <input type="text" name="nom" value="<c:out value='${produit.nom}'/>" class="form-control" required>
    </div>

    <div class="mb-3">
      <label>Description</label>
      <textarea name="description" class="form-control"><c:out value="${produit.description}"/></textarea>
    </div>

    <div class="mb-3">
      <label>Prix (MAD)</label>
      <input type="number" step="0.01" name="prix" value="<c:out value='${produit.prix}'/>" class="form-control" required>
    </div>

    <div class="mb-3">
      <label>Stock</label>
      <input type="number" name="stock" value="<c:out value='${produit.stock}'/>" class="form-control" required>
    </div>

    <button type="submit" class="btn btn-primary">Sauvegarder</button>
    <a href="<c:url value='/produits'/>" class="btn btn-secondary">Annuler</a>

  </form>
</div>

</body>
</html>