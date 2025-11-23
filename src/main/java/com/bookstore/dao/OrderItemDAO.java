package com.bookstore.dao;

import com.bookstore.model.OrderItem;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;

@Repository(value = "orderItemDAO")
@Transactional(rollbackFor = Exception.class)
public class OrderItemDAO {
    @PersistenceContext
    protected EntityManager entityManager;

    public void merge(OrderItem orderItem) {
        try {
            entityManager.merge(orderItem);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
