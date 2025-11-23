package com.bookstore.dto;

import com.bookstore.model.Category;
import org.springframework.beans.BeanUtils;

import java.util.ArrayList;

public class CategoryDTO extends AbstractDTO<Category> {
    private boolean showToFooter;
    private String slug;
    private String description;
    private ArrayList<ProductDTO> products;

    public CategoryDTO build(Category category) {
        CategoryDTO categoryDTO = new CategoryDTO();
        BeanUtils.copyProperties(category, categoryDTO);
        categoryDTO.setProducts(new ProductDTO().build(new ArrayList<>(category.getProducts())));
        return categoryDTO;
    }

    public ArrayList<CategoryDTO> build(ArrayList<Category> categories) {
        ArrayList<CategoryDTO> categoryDTOs = new ArrayList<>();
        categories.forEach(category -> {
            categoryDTOs.add(new CategoryDTO().build(category));
        });
        return categoryDTOs;
    }

    public String getSlug() {
        return slug;
    }

    public void setSlug(String slug) {
        this.slug = slug;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public boolean isShowToFooter() {
        return showToFooter;
    }

    public void setShowToFooter(boolean showToFooter) {
        this.showToFooter = showToFooter;
    }

    public ArrayList<ProductDTO> getProducts() {
        return products;
    }

    public void setProducts(ArrayList<ProductDTO> products) {
        this.products = products;
    }
}
