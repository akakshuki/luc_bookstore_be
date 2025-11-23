package com.bookstore.dto;

import com.bookstore.model.Category;
import org.springframework.beans.BeanUtils;

import java.util.ArrayList;

public class ProductCategoryDTO extends AbstractDTO<Category> {
    private String description;
    private String slug;

    public ProductCategoryDTO build(Category category) {
        ProductCategoryDTO productCategoryDTO = new ProductCategoryDTO();
        BeanUtils.copyProperties(category, productCategoryDTO);
        return productCategoryDTO;
    }

    public ArrayList<ProductCategoryDTO> build(ArrayList<Category> categories) {
        ArrayList<ProductCategoryDTO> productCategoryDTOs = new ArrayList<>();
        categories.forEach(category -> {
            productCategoryDTOs.add(new ProductCategoryDTO().build(category));
        });
        return productCategoryDTOs;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getSlug() {
        return slug;
    }

    public void setSlug(String slug) {
        this.slug = slug;
    }
}
