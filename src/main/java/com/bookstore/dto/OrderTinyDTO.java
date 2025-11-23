package com.bookstore.dto;

import com.bookstore.model.Order;
import org.springframework.beans.BeanUtils;

import java.util.ArrayList;

public class OrderTinyDTO extends AbstractDTO<Order> {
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

  public OrderTinyDTO build(Order order) {
    OrderTinyDTO orderTinyDTO = new OrderTinyDTO();
    BeanUtils.copyProperties(order, orderTinyDTO);
    return orderTinyDTO;
  }

  public ArrayList<OrderTinyDTO> build(ArrayList<Order> orders) {
    ArrayList<OrderTinyDTO> orderTinyDTOs = new ArrayList<>();
    orders.forEach(
        order -> {
          orderTinyDTOs.add(new OrderTinyDTO().build(order));
        });
    return orderTinyDTOs;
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
}
