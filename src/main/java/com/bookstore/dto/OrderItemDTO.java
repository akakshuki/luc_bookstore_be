package com.bookstore.dto;

import com.bookstore.model.OrderItem;

import java.util.ArrayList;

public class OrderItemDTO {
    private int orderId;
    private ProductDTO product;
    private int count;

    public OrderItemDTO build(OrderItem item) {
        OrderItemDTO orderItemDTO = new OrderItemDTO();
        orderItemDTO.setOrderId(item.getOrder().getId());
        orderItemDTO.setCount(item.getCount());
        if(item.getProduct() != null) orderItemDTO.setProduct(new ProductDTO().build(item.getProduct()));
        return orderItemDTO;
    }

    public ArrayList<OrderItemDTO> build(ArrayList<OrderItem> orderItems) {
        ArrayList<OrderItemDTO> orderItemDTOs = new ArrayList<>();
        orderItems.forEach(orderItem -> {
            orderItemDTOs.add(new OrderItemDTO().build(orderItem));
        });
        return orderItemDTOs;
    }

    public int getOrderId() {
        return orderId;
    }

    public void setOrderId(int orderId) {
        this.orderId = orderId;
    }

    public int getCount() {
        return count;
    }

    public void setCount(int count) {
        this.count = count;
    }

    public ProductDTO getProduct() {
        return product;
    }

    public void setProduct(ProductDTO product) {
        this.product = product;
    }
}
