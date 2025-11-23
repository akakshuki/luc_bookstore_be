package com.bookstore.dao;

import com.bookstore.model.Order;
import org.springframework.stereotype.Repository;

import java.util.ArrayList;
import java.util.List;

@Repository(value = "orderDAO")
public class OrderDAO extends AbstractDAO<Order> {

    public List<Order> getUserOrders(int userId) {
        return (List<Order>) entityManager
                .createQuery("SELECT O from Order O where O.createdBy = " + userId).getResultList();
    }
}
