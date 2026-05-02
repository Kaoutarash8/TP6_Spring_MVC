<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
  <title>Détail Produit</title>
  <link rel="stylesheet"
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">
<div class="container mt-4" style="max-width:500px">
  <h2>🔍 Détail du Produit</h2>
  <div class="card mt-3">
    <div class="card-body">
      <p><strong>ID :</strong> <c:out value="${produit.id}"/></p>
      <p><strong>Nom :</strong> <c:out value="${produit.nom}"/></p>
      <p><strong>Description :</strong> <c:out value="${produit.description}"/></p>
      <p><strong>Prix :</strong> <c:out value="${produit.prix}"/> MAD</p>
      <p><strong>Stock :</strong> <c:out value="${produit.stock}"/></p>
    </div>
  </div>

  <a href="<c:url value='/produits'/>" class="btn btn-secondary mt-3">← Retour</a>
  <a href="<c:url value='/produits/modifier/${produit.id}'/>"
     class="btn btn-warning mt-3">Modifier</a>
</div>
</body>
</html>