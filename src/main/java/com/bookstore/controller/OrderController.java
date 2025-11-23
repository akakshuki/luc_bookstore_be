package com.bookstore.controller;

import com.bookstore.dto.Message;
import com.bookstore.dto.OrderDTO;
import com.bookstore.service.OrderService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/order")
public class OrderController extends AbstractController {

  private final OrderService orderService;

  @Autowired
  public OrderController(OrderService orderService) {
    this.orderService = orderService;
  }

  @GetMapping(value = {"", "/"})
  @PreAuthorize("hasRole('ROOT') or hasRole('ADMIN')")
  public ResponseEntity<?> getAllOrders(
      @RequestParam(value = "page", required = false, defaultValue = "1") int page,
      @RequestParam(value = "limit", required = false, defaultValue = "12") int limit) {
    try {
      return ResponseEntity.ok(orderService.getOrders(page, limit));
    } catch (Exception e) {
      e.printStackTrace();
      return (ResponseEntity<?>) ResponseEntity.badRequest();
    }
  }

  @GetMapping(value = "/getUserOrders/{userId}")
  public ResponseEntity<?> getUserOrders(@PathVariable int userId) {
    try {
      return ResponseEntity.ok(orderService.getOrdersByUser(userId));
    } catch (Exception e) {
      e.printStackTrace();
      return (ResponseEntity<?>) ResponseEntity.badRequest();
    }
  }

  @GetMapping(value = "/getById/{id}", produces = MediaType.APPLICATION_JSON_VALUE)
  public ResponseEntity<?> getCategoryByFriendlyUrl(@PathVariable int id) {
    try {
      return ResponseEntity.ok(orderService.getOrderById(id));
    } catch (Exception e) {
      e.printStackTrace();
      return (ResponseEntity<?>) ResponseEntity.badRequest();
    }
  }

  @PostMapping(value = "/delete/{id}")
  @PreAuthorize("hasRole('ROOT') or hasRole('ADMIN')")
  public ResponseEntity<?> deleteCategory(@PathVariable int id) {
    try {
      orderService.deleteOrder(id);
      return ResponseEntity.ok(new Message("Delete order successfully"));
    } catch (Exception e) {
      e.printStackTrace();
      return ResponseEntity.badRequest()
          .body(new Message("Some thing was wrong " + e.getMessage()));
    }
  }

  @PostMapping(value = "/saveOrUpdate")
  public ResponseEntity<?> saveOrUpdateProduct(@RequestBody OrderDTO orderDTO) {
    try {
      return ResponseEntity.ok(orderService.saveOrUpdateOrder(orderDTO));
    } catch (Exception e) {
      e.printStackTrace();
      return ResponseEntity.badRequest()
          .body(new Message("Some thing was wrong " + e.getMessage()));
    }
  }
}
