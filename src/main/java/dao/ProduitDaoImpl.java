package dao;


import model.Produit;
import org.hibernate.SessionFactory;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;

@Transactional
public class ProduitDaoImpl implements ProduitDao {

 
 private SessionFactory sessionFactory;

 public void setSessionFactory(SessionFactory sessionFactory) {
     this.sessionFactory = sessionFactory;
 }

 public List<Produit> findAll() {
     return sessionFactory.getCurrentSession()
         .createQuery("FROM Produit", Produit.class).list();
 }

 public Produit findById(Long id) {
     return sessionFactory.getCurrentSession().get(Produit.class, id);
 }

 public void save(Produit p) {
     sessionFactory.getCurrentSession().save(p);
 }

 public void update(Produit p) {
     sessionFactory.getCurrentSession().update(p);
 }

 public void delete(Long id) {
     Produit p = findById(id);
     if (p != null)
         sessionFactory.getCurrentSession().delete(p);
 }
 
 public List<Produit> searchByNom(String keyword) {
     String hql = "FROM Produit WHERE nom LIKE :keyword";
     return sessionFactory.getCurrentSession()
         .createQuery(hql, Produit.class)
         .setParameter("keyword", "%" + keyword + "%")
         .list();
 }
}