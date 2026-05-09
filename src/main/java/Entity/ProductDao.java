package Entity;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Repository
public class ProductDao {

    @Autowired
    private HibernateTemplate hibernateTemplate;

    @Transactional
    public void AddProduct(Product product){

        hibernateTemplate.save(product);
        System.out.println("Dao hit hua");
    }

    public Product GetProduct(int id){

        Object pro = hibernateTemplate.get(Product.class, id);
        return (Product) pro;
    }

    public List<Product> GetAllProduct(){
        List<Product> p = hibernateTemplate.loadAll(Product.class);

        return p;
    }

    @Transactional
    public void UpdateProdct(Product product){

       hibernateTemplate.update(product);

    }

    @Transactional
    public void DeleteProduct(int id){
        Product product = hibernateTemplate.get(Product.class, id);
        hibernateTemplate.delete(product);
    }



}
