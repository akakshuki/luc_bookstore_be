package com.bookstore.service;

import com.bookstore.dao.OrderDAO;
import com.bookstore.dao.OrderItemDAO;
import com.bookstore.dao.ProductDAO;
import com.bookstore.dto.OrderDTO;
import com.bookstore.dto.OrderTinyDTO;
import com.bookstore.dto.PagingDTO;
import com.bookstore.model.Order;
import com.bookstore.model.OrderItem;
import com.bookstore.model.Product;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import javax.transaction.Transactional;
import java.util.ArrayList;

@Service
@Transactional
public class OrderService {

  private final OrderDAO orderDAO;
  private final ProductDAO productDAO;
  private final OrderItemDAO orderItemDAO;

  @Autowired
  public OrderService(OrderDAO orderDAO, ProductDAO productDAO, OrderItemDAO orderItemDAO) {
    this.orderDAO = orderDAO;
    this.productDAO = productDAO;
    this.orderItemDAO = orderItemDAO;
  }

  public PagingDTO<OrderTinyDTO> getOrders(int page, int limit) {
    return new PagingDTO<OrderTinyDTO>(
        new OrderTinyDTO().build((ArrayList<Order>) orderDAO.getInPage(Order.class, page, limit)),
        orderDAO.getRowCount(Order.class),
        page,
        limit);
  }

  public ArrayList<OrderDTO> getOrdersByUser(int userId) {
    return new OrderDTO().build((ArrayList<Order>) orderDAO.getUserOrders(userId));
  }

  public OrderDTO getOrderById(int id) {
    return new OrderDTO().build(orderDAO.getById(Order.class, id));
  }

  public int saveOrUpdateOrder(OrderDTO orderDTO) {
    Order order = Order.rebuild(orderDTO);
    Order savedOrder = orderDAO.merge(order);

    if (orderDTO.getOrderDetails() != null && orderDTO.getOrderDetails().size() > 0) {
      orderDTO
          .getOrderDetails()
          .forEach(
              orderItemDTO -> {
                OrderItem orderItem = new OrderItem();
                Product product =
                    productDAO.getById(Product.class, orderItemDTO.getProduct().getId());
                orderItem.setProduct(product);
                orderItem.setOrder(savedOrder);
                BeanUtils.copyProperties(orderItemDTO, orderItem);
                orderItemDAO.merge(orderItem);
              });
    }
    return savedOrder.getId();
  }

  public void deleteOrder(int id) {
    Order order = orderDAO.getById(Order.class, id);
    if (order == null) throw new RuntimeException("Can't find order");
    orderDAO.delete(order);
  }
}
