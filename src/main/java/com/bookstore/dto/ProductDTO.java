package com.bookstore.dto;

import com.bookstore.model.Product;
import org.springframework.beans.BeanUtils;

import java.util.ArrayList;

public class ProductDTO extends AbstractDTO<Product> {
    private double price;
    private double discount;
    private String image;
    private String slug;
    private String description;
    private boolean showToHome;
    private ProductCategoryDTO category;

    public ProductDTO build(Product product) {
        ProductDTO productDTO = new ProductDTO();
        BeanUtils.copyProperties(product, productDTO);
        productDTO.setCategory(new ProductCategoryDTO().build(product.getCategory()));
        return productDTO;
    }

    public ArrayList<ProductDTO> build(ArrayList<Product> products) {
        ArrayList<ProductDTO> productDTOs = new ArrayList<>();
        products.forEach(product -> {
            productDTOs.add(new ProductDTO().build(product));
        });
        return productDTOs;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public double getDiscount() {
        return discount;
    }

    public void setDiscount(double discount) {
        this.discount = discount;
    }

    public String getImage() {
        return image;
    }

    public void setImage(String image) {
        this.image = image;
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

    public boolean isShowToHome() {
        return showToHome;
    }

    public void setShowToHome(boolean showToHome) {
        this.showToHome = showToHome;
    }

    public ProductCategoryDTO getCategory() {
        return category;
    }

    public void setCategory(ProductCategoryDTO category) {
        this.category = category;
    }
}
