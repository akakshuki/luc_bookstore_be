package com.bookstore.dao;

import com.bookstore.model.Blog;
import org.springframework.stereotype.Repository;

@Repository("blogDAO")
public class BlogDAO extends AbstractDAO<Blog> {
}
