package com.bookstore.model;

import com.bookstore.dto.OrderDTO;
import org.springframework.beans.BeanUtils;

import javax.persistence.*;
import java.util.ArrayList;
import java.util.Set;

@Entity
@Table(name = "orders")
public class Order extends AbstractModel {
  @Column(name = "provice")
  private String province;

  @Column(name = "district")
  private String district;

  @Column(name = "ward")
  private String ward;

  @Column(name = "street")
  private String street;

  @Column(name = "phone")
  private String phone;

  @Column(name = "note")
  private String note;

  @Column(name = "total")
  private int total;

  @Column(name = "status")
  private int status;

  @Column(name = "totalSalePrice")
  private double totalSalePrice;

  @Column(name = "totalOriginalSalePrice")
  private double totalOriginalSalePrice;

  @OneToMany(fetch = FetchType.LAZY, mappedBy = "order", cascade = CascadeType.ALL)
  private Set<OrderItem> orderItems;

  public static Order rebuild(OrderDTO orderDTO) {
    Order order = new Order();
    BeanUtils.copyProperties(orderDTO, order);
    return order;
  }

  public static ArrayList<Order> rebuild(ArrayList<OrderDTO> orderDTOs) {
    ArrayList<Order> orders = new ArrayList<>();
    orderDTOs.forEach(
        orderDTO -> {
          orders.add(Order.rebuild(orderDTO));
        });
    return orders;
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

  public String getStreet() {
    return street;
  }

  public void setStreet(String street) {
    this.street = street;
  }

  public int getStatus() {
    return status;
  }

  public void setStatus(int status) {
    this.status = status;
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

  public Set<OrderItem> getOrderItems() {
    return orderItems;
  }

  public void setOrderItems(Set<OrderItem> orderItems) {
    this.orderItems = orderItems;
  }
}
