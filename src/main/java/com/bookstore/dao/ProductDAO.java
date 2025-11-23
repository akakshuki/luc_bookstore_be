package com.bookstore.dao;

import com.bookstore.model.Product;
import org.hibernate.criterion.DetachedCriteria;
import org.hibernate.criterion.Projections;
import org.hibernate.criterion.Restrictions;
import org.springframework.stereotype.Repository;

import java.util.ArrayList;
import java.util.List;

@Repository(value = "productDAO")
public class ProductDAO extends AbstractDAO<Product> {

    public ArrayList<Product>  getProductsShowToHome() {
        try {
            DetachedCriteria c = DetachedCriteria.forClass(Product.class).setProjection(Projections.rowCount())
                    .add(Restrictions.eq("showToHome", true));
            return new ArrayList<>((ArrayList<Product>) findByCriteria(c));
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    @SuppressWarnings("unchecked")
    public List<Product> findByName(String name) {
        return (List<Product>) findByLikeAnotherString(Product.class, "name", name);
    }
}
