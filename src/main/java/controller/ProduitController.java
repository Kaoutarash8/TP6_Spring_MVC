package controller;



import model.Produit;
import services.ProduitService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/produits")
public class ProduitController {

    @Autowired
    private ProduitService produitService;

    @GetMapping
    public String list(Model model) {
        model.addAttribute("produits", produitService.findAll());
        return "list";
    }
    @GetMapping("/rechercher")
    public String search(@RequestParam("keyword") String keyword, Model model) {
        if (keyword == null || keyword.trim().isEmpty()) {
            return "redirect:/produits";
        }
        model.addAttribute("produits", produitService.searchByNom(keyword));
        model.addAttribute("keyword", keyword);
        return "list";
    }

    @GetMapping("/nouveau")
    public String showForm(Model model) {
        model.addAttribute("produit", new Produit());
        return "form";
    }

    @PostMapping("/sauvegarder")
    public String save(@ModelAttribute Produit produit) {
        if (produit.getId() == null || produit.getId() == 0)
            produitService.save(produit);
        else
            produitService.update(produit);
        return "redirect:/produits";
    }

    @GetMapping("/modifier/{id}")
    public String showEdit(@PathVariable Long id, Model model) {
        model.addAttribute("produit", produitService.findById(id));
        return "form";
    }

    @GetMapping("/detail/{id}")
    public String detail(@PathVariable Long id, Model model) {
        model.addAttribute("produit", produitService.findById(id));
        return "detail";
    }

    @GetMapping("/supprimer/{id}")
    public String delete(@PathVariable Long id) {
        produitService.delete(id);
        return "redirect:/produits";
    }
}