package com.bookstore.dao;

import com.bookstore.model.Category;
import org.hibernate.criterion.DetachedCriteria;
import org.hibernate.criterion.Projections;
import org.hibernate.criterion.Restrictions;
import org.springframework.stereotype.Repository;

import java.util.ArrayList;

@Repository(value = "categoryDAO")
public class CategoryDAO extends AbstractDAO<Category> {

    public ArrayList<Category> getCategoriesToShow() {
        try {
            DetachedCriteria c = DetachedCriteria.forClass(Category.class).setProjection(Projections.rowCount())
                    .add(Restrictions.eq("displayToUser", true));
            return new ArrayList<>((ArrayList<Category>) findByCriteria(c));
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
