package services;
import model.Produit;
import java.util.List;

public interface ProduitService {
    List<Produit> findAll();
    Produit findById(Long id);
    void save(Produit p);
    void update(Produit p);
    void delete(Long id);
    
    List<Produit> searchByNom(String keyword);
}