package com.bookstore.dto;

import com.bookstore.model.Order;
import org.springframework.beans.BeanUtils;

import java.util.ArrayList;

public class OrderDTO extends AbstractDTO<Order> {
  private String province;
  private String district;
  private String ward;
  private String street;
  private String phone;
  private String note;
  private int total;
  private int status;
  private double totalSalePrice;
  private double totalOriginalSalePrice;
  private ArrayList<OrderItemDTO> orderDetails;

  public OrderDTO build(Order order) {
    OrderDTO orderDTO = new OrderDTO();
    BeanUtils.copyProperties(order, orderDTO);
    orderDTO.setOrderDetails(new OrderItemDTO().build(new ArrayList<>(order.getOrderItems())));
    return orderDTO;
  }

  public ArrayList<OrderDTO> build(ArrayList<Order> orders) {
    ArrayList<OrderDTO> orderDTOs = new ArrayList<>();
    orders.forEach(
        order -> {
          orderDTOs.add(new OrderDTO().build(order));
        });
    return orderDTOs;
  }

  public String getProvince() {
    return province;
  }

  public void setProvince(String province) {
    this.province = province;
  }

  public String getDistrict() {
    return district;
  }

  public void setDistrict(String district) {
    this.district = district;
  }

  public String getWard() {
    return ward;
  }

  public void setWard(String ward) {
    this.ward = ward;
  }

  public int getStatus() {
    return status;
  }

  public void setStatus(int status) {
    this.status = status;
  }

  public String getStreet() {
    return street;
  }

  public void setStreet(String street) {
    this.street = street;
  }

  public String getPhone() {
    return phone;
  }

  public void setPhone(String phone) {
    this.phone = phone;
  }

  public String getNote() {
    return note;
  }

  public void setNote(String note) {
    this.note = note;
  }

  public int getTotal() {
    return total;
  }

  public void setTotal(int total) {
    this.total = total;
  }

  public double getTotalSalePrice() {
    return totalSalePrice;
  }

  public void setTotalSalePrice(double totalSalePrice) {
    this.totalSalePrice = totalSalePrice;
  }

  public double getTotalOriginalSalePrice() {
    return totalOriginalSalePrice;
  }

  public void setTotalOriginalSalePrice(double totalOriginalSalePrice) {
    this.totalOriginalSalePrice = totalOriginalSalePrice;
  }

  public ArrayList<OrderItemDTO> getOrderDetails() {
    return orderDetails;
  }

  public void setOrderDetails(ArrayList<OrderItemDTO> orderDetails) {
    this.orderDetails = orderDetails;
  }
}
