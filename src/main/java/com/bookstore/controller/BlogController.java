package com.bookstore.controller;

import com.bookstore.dto.Message;
import com.bookstore.dto.UploadsDTO;
import com.bookstore.service.BlogService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/blog")
public class BlogController extends AbstractController {

    private final BlogService blogService;

    @Autowired
    public BlogController(BlogService blogService) {
        this.blogService = blogService;
    }

    @PostMapping(value = "/uploads", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    @PreAuthorize("hasRole('ROOT') or hasRole('ADMIN')")
    public ResponseEntity<?> uploadMultiFile(UploadsDTO uploads) {
        try {
            blogService.saveMultiFile(uploads);
            return ResponseEntity.ok(new Message("Uploaded files successfully"));
        } catch (Exception e) {
            e.printStackTrace();
            return ResponseEntity.badRequest().body(new Message("Some thing was wrong " + e.getMessage()));
        }
    }
}
