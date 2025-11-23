package com.bookstore.service;

import com.bookstore.dao.CategoryDAO;
import com.bookstore.dto.CategoryDTO;
import com.bookstore.dto.PagingDTO;
import com.bookstore.dto.ProductCategoryDTO;
import com.bookstore.model.Category;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;

@Service
@Transactional
public class CategoryService {

    private final CategoryDAO categoryDAO;

    @Autowired
    public CategoryService(CategoryDAO categoryDAO) {
        this.categoryDAO = categoryDAO;
    }

    public ArrayList<ProductCategoryDTO> getCategoriesToShowUser() {
        return new ProductCategoryDTO().build(categoryDAO.getCategoriesToShow());
    }

    public CategoryDTO getCategoryById(int id) {
        return new CategoryDTO().build(categoryDAO.getById(Category.class, id));
    }

    public PagingDTO<CategoryDTO> getCategories(int page, int limit) {
        return new PagingDTO<>(
                new CategoryDTO().build((ArrayList<Category>) categoryDAO.getInPage(Category.class, page, limit)),
                categoryDAO.getRowCount(Category.class), page, limit
        );
    }

    public void saveOrUpdateCategory(CategoryDTO categoryDTO) {
        Category category = new Category().rebuild(categoryDTO);
        categoryDAO.merge(category);
    }

    public void deleteCategory(int id) {
        Category category = categoryDAO.getById(Category.class, id);
        if( category == null) throw new RuntimeException("Can't find category");
        categoryDAO.delete(category);
    }
}
