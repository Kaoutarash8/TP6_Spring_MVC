package services;


import dao.ProduitDao;
import model.Produit;
import java.util.List;

public class ProduitServiceImpl implements ProduitService {


 private ProduitDao produitDao;

 public void setProduitDao(ProduitDao produitDao) {
     this.produitDao = produitDao;
 }

 public List<Produit> findAll()     { return produitDao.findAll(); }
 public Produit findById(Long id)   { return produitDao.findById(id); }
 public void save(Produit p)        { produitDao.save(p); }
 public void update(Produit p)      { produitDao.update(p); }
 public void delete(Long id)        { produitDao.delete(id); }
 public List<Produit> searchByNom(String keyword) {   return produitDao.searchByNom(keyword);}
}