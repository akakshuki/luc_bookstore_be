package com.bookstore.model;

import com.bookstore.dao.CategoryDAO;
import com.bookstore.dto.CategoryDTO;
import org.springframework.beans.BeanUtils;

import javax.persistence.*;
import java.util.Set;

@Entity
@Table(name = "category")
public class Category extends AbstractModel {

    @Column(name = "show_to_footer")
    private boolean showToFooter;

    @Column(name = "slug")
    private String slug;

    @Column(name = "description")
    private String description;

    @OneToMany(fetch = FetchType.LAZY, mappedBy = "category", cascade = CascadeType.ALL)
    private Set<Product> products;

    public Category rebuild(CategoryDTO categoryDTO) {
        Category category = new Category();
        BeanUtils.copyProperties(categoryDTO,category);
        return category;
    }

    public boolean isShowToFooter() {
        return showToFooter;
    }

    public void setShowToFooter(boolean showToFooter) {
        this.showToFooter = showToFooter;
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

    public Set<Product> getProducts() {
        return products;
    }

    public void setProducts(Set<Product> products) {
        this.products = products;
    }
}
