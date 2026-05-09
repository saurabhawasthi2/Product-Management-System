package ProductController;

import Entity.Product;
import Entity.ProductDao;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;

import java.util.List;


@Controller
public class MainControler {

    @Autowired
    private ProductDao productDao;

        @GetMapping("/")
        public String home(Model model){

            List<Product> props = productDao.GetAllProduct();
            model.addAttribute("products",props);
            return "home";
        }


        @GetMapping("/add-product")
        public String addProduct(){

            return "Productform";
        }


        @PostMapping("save-product")
        public String SaveProduct(@ModelAttribute("product")Product product)
        {
            System.out.println(product);
            productDao.AddProduct(product);
            return "redirect:/";
        }


        @GetMapping("/delete/{id}")
        public String deleteProduct(@PathVariable("id") int id)
        {

            productDao.DeleteProduct(id);


            return "redirect:/";
        }

    @GetMapping("/update/{id}")
    public String updateForm(@PathVariable("id") int id,
                             Model model)
    {

            Product product = this.productDao.GetProduct(id);

            model.addAttribute("product", product);

            return "update_product";
    }


    // Update Product
    @PostMapping("/update_product")
    public String updateProduct(@ModelAttribute Product product)
    {

            this.productDao.UpdateProdct(product);

            return "redirect:/";
    }
}
