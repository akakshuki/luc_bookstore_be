package com.bookstore.controller;

import com.bookstore.dto.CategoryDTO;
import com.bookstore.dto.Message;
import com.bookstore.service.CategoryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/category")
public class CategoryController {

    private final CategoryService categoryService;

    @Autowired
    public CategoryController(CategoryService categoryService) {
        this.categoryService = categoryService;
    }

    @GetMapping(value = {"", "/"})
    @PreAuthorize("hasRole('ROOT') or hasRole('ADMIN')")
    public ResponseEntity<?> getAllCategories(@RequestParam(value = "page", required = false, defaultValue = "1") int page,
                                              @RequestParam(value = "limit", required = false, defaultValue = "12") int limit) {
        try {
            return ResponseEntity.ok(categoryService.getCategories(page, limit));
        } catch (Exception e) {
            e.printStackTrace();
            return (ResponseEntity<?>) ResponseEntity.badRequest();
        }
    }

    @GetMapping(value = "/showToUser", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<?> getCategoriesShowUser() {
        try {
            return ResponseEntity.ok(categoryService.getCategoriesToShowUser());
        } catch (Exception e) {
            e.printStackTrace();
            return (ResponseEntity<?>) ResponseEntity.badRequest();
        }
    }

    @GetMapping(value = "/getById/{id}",
            produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<?> getCategoryByFriendlyUrl(@PathVariable int id) {
        try {
            return ResponseEntity.ok(categoryService.getCategoryById(id));
        } catch (Exception e) {
            e.printStackTrace();
            return (ResponseEntity<?>) ResponseEntity.badRequest();
        }
    }

    @PostMapping(value = "/delete/{id}")
    @PreAuthorize("hasRole('ROOT') or hasRole('ADMIN')")
    public ResponseEntity<?> deleteCategory(@PathVariable int id) {
        try {
            categoryService.deleteCategory(id);
            return ResponseEntity.ok(new Message("Delete category successfully"));
        } catch (Exception e) {
            e.printStackTrace();
            return ResponseEntity.badRequest().body(new Message("Some thing was wrong " + e.getMessage()));
        }
    }

    @PostMapping(value = "/saveOrUpdate")
    @PreAuthorize("hasRole('ROOT') or hasRole('ADMIN')")
    public ResponseEntity<?> saveOrUpdateProduct(@RequestBody CategoryDTO categoryDTO) {
        try {
            categoryService.saveOrUpdateCategory(categoryDTO);
            return ResponseEntity.ok(new Message("Add category successfully"));
        } catch (Exception e) {
            e.printStackTrace();
            return ResponseEntity.badRequest().body(new Message("Some thing was wrong " + e.getMessage()));
        }
    }
}

