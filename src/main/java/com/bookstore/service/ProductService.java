package com.bookstore.service;

import com.bookstore.dao.CategoryDAO;
import com.bookstore.dao.ProductDAO;
import com.bookstore.dto.PagingDTO;
import com.bookstore.dto.ProductDTO;
import com.bookstore.dto.UploadDTO;
import com.bookstore.dto.UploadsDTO;
import com.bookstore.model.Category;
import com.bookstore.model.Product;
import com.bookstore.utils.FileUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import java.util.ArrayList;

@Service
@Transactional
public class ProductService {

    private final ProductDAO productDAO;
    private final CategoryDAO categoryDAO;

    @Autowired
    public ProductService(ProductDAO productDAO, CategoryDAO categoryDAO) {
        this.productDAO = productDAO;
        this.categoryDAO = categoryDAO;
    }

    public ProductDTO getProductById(int id) {
        return new ProductDTO().build(productDAO.getById(Product.class, id));
    }

    public ArrayList<ProductDTO> searchProduct(String name) {
        return new ProductDTO().build(new ArrayList<>(productDAO.findByName(name)));
    }

    public ArrayList<ProductDTO> getProductsShowToHome() {
        return new ProductDTO().build(productDAO.getProductsShowToHome());
    }

    public void saveMultiFile(UploadsDTO uploads) {
        new FileUtils("products").saveMultiFile(uploads);
    }

    public void saveSingleFile(UploadDTO upload) {
        new FileUtils("products").save(upload);
    }

    public PagingDTO<ProductDTO> getAllProduct(int page, int limit) {
        return new PagingDTO<>(new ProductDTO()
                .build((ArrayList<Product>) productDAO.getInPage(Product.class, page, limit)),
                productDAO.getRowCount(Product.class), page, limit);
    }

    public void saveOrUpdateProduct(ProductDTO dto) {
        Product product = new Product().rebuild(dto);
        if(dto.getCategory() != null && dto.getCategory().getId() > 0) {
            Category category = categoryDAO.getById(Category.class, dto.getCategory().getId());
            product.setCategory(category);
        }
        productDAO.merge(product);
    }

    public void deleteProduct(int id) {
        Product product = productDAO.getById(Product.class, id);
        if(product == null) throw new RuntimeException("Can't find product");
        String[] images = product.getImage().split("/");
        productDAO.delete(product);
        FileUtils fileUtils = new FileUtils("products");
        fileUtils.delete(images[images.length - 1]);
    }
}
