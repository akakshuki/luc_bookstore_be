package com.bookstore.service;

import com.bookstore.dao.BlogDAO;
import com.bookstore.dto.UploadsDTO;
import com.bookstore.utils.FileUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import javax.transaction.Transactional;

@Service
@Transactional
public class BlogService {

    private final BlogDAO blogDAO;

    @Autowired
    public BlogService(BlogDAO blogDAO) {
        this.blogDAO = blogDAO;
    }

    public void saveMultiFile(UploadsDTO uploads) {
        new FileUtils("blogs").saveMultiFile(uploads);
    }
}
