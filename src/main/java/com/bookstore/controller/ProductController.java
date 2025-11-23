package com.bookstore.controller;

import com.bookstore.dto.Message;
import com.bookstore.dto.ProductDTO;
import com.bookstore.dto.UploadDTO;
import com.bookstore.dto.UploadsDTO;
import com.bookstore.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/product")
public class ProductController extends AbstractController {
    private final ProductService productService;

    @Autowired
    public ProductController(ProductService productService) {
        this.productService = productService;
    }

    @GetMapping(value = {"", "/"})
    @PreAuthorize("hasRole('ROOT') or hasRole('ADMIN')")
    public ResponseEntity<?> getAllProducts(@RequestParam(value = "page", required = false, defaultValue = "1") int page,
                                            @RequestParam(value = "limit", required = false, defaultValue = "12") int limit) {
        try {
            return ResponseEntity.ok(productService.getAllProduct(page, limit));
        } catch (Exception e) {
            e.printStackTrace();
            return (ResponseEntity<?>) ResponseEntity.badRequest();
        }
    }

    @GetMapping(value = "/showToHome", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<?> getProductShowToHome() {
        try {
            return ResponseEntity.ok(productService.getProductsShowToHome());
        } catch (Exception e) {
            e.printStackTrace();
            return (ResponseEntity<?>) ResponseEntity.badRequest();
        }
    }

    @GetMapping(value = "/getById/{id}",
            produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<?> getProductById(@PathVariable int id) {
        try {
            return ResponseEntity.ok(productService.getProductById(id));
        } catch (Exception e) {
            e.printStackTrace();
            return (ResponseEntity<?>) ResponseEntity.badRequest();
        }
    }

    @GetMapping(value = "/search",
            produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<?> searchProduct(@RequestParam(value = "keyword", required = false) String keyword) {
        try {
            return ResponseEntity.ok(productService.searchProduct(keyword));
        } catch (Exception e) {
            e.printStackTrace();
            return (ResponseEntity<?>) ResponseEntity.badRequest();
        }
    }

    @PostMapping(value = "/uploads", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    public ResponseEntity<?> uploadMultiFile(UploadsDTO uploads) {
        try {
            productService.saveMultiFile(uploads);
            return ResponseEntity.ok(new Message("Uploaded files successfully"));
        } catch (Exception e) {
            e.printStackTrace();
            return ResponseEntity.badRequest().body(new Message("Some thing was wrong " + e.getMessage()));
        }
    }

    @PostMapping(value = "/upload", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    public ResponseEntity<?> uploadMultiFile(UploadDTO upload) {
        try {
            productService.saveSingleFile(upload);
            return ResponseEntity.ok(new UploadDTO("images/products/" + upload.getName()));
        } catch (Exception e) {
            e.printStackTrace();
            return ResponseEntity.badRequest().body(new Message("Some thing was wrong " + e.getMessage()));
        }
    }

    @PostMapping(value = "/delete/{id}")
    @PreAuthorize("hasRole('ROOT') or hasRole('ADMIN')")
    public ResponseEntity<?> deleteProduct(@PathVariable int id) {
        try {
            productService.deleteProduct(id);
            return ResponseEntity.ok(new Message("Delete product successfully"));
        } catch (Exception e) {
            e.printStackTrace();
            return ResponseEntity.badRequest().body(new Message("Some thing was wrong " + e.getMessage()));
        }
    }

    @PostMapping(value = "/saveOrUpdate")
    @PreAuthorize("hasRole('ROOT') or hasRole('ADMIN')")
    public ResponseEntity<?> saveOrUpdateProduct(@RequestBody ProductDTO productDTO) {
        try {
            productService.saveOrUpdateProduct(productDTO);
            return ResponseEntity.ok(new Message("Add product successfully"));
        } catch (Exception e) {
            e.printStackTrace();
            return ResponseEntity.badRequest().body(new Message("Some thing was wrong " + e.getMessage()));
        }
    }
}