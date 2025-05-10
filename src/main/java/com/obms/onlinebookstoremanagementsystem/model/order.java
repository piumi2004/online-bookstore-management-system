package com.obms.onlinebookstoremanagementsystem.model;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

public class order {
    private String orderId;
    private String customerId;
    private LocalDate orderDate;
    private double totalAmount;
    private double deliveryFee;
    private String shippingAddress;
    private List<Book> items;

    public order(){
    }

    public order(String orderId, String customerId, LocalDate orderDate, double totalAmount, double deliveryFee, String shippingAddress, List<Book> items) {
        this.orderId = orderId;
        this.customerId = customerId;
        this.orderDate = orderDate;
        this.totalAmount = totalAmount;
        this.deliveryFee = deliveryFee;
        this.shippingAddress = shippingAddress;
        this.items = items;
    }

    public String getOrderId() {
        return orderId;
    }

    public void setOrderId(String orderId) {
        this.orderId = orderId;
    }

    public String getCustomerId() {
        return customerId;
    }

    public void setCustomerId(String customerId) {
        this.customerId = customerId;
    }

    public LocalDate getOrderDate() {
        return orderDate;
    }

    public void setOrderDate(LocalDate orderDate) {
        this.orderDate = orderDate;
    }

    public double getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(double totalAmount) {
        this.totalAmount = totalAmount;
    }

    public double getDeliveryFee() {
        return deliveryFee;
    }

    public void setDeliveryFee(double deliveryFee) {
        this.deliveryFee = deliveryFee;
    }

    public String getShippingAddress() {
        return shippingAddress;
    }

    public void setShippingAddress(String shippingAddress) {
        this.shippingAddress = shippingAddress;
    }

    public List<Book> getItems() {
        return items;
    }

    public void setItems(List<Book> items) {
        this.items = items;
    }

    @Override
    public String toString() {
        return "order{" +
                "orderId='" + orderId + '\'' +
                ", customerId='" + customerId + '\'' +
                ", orderDate=" + orderDate +
                ", totalAmount=" + totalAmount +
                ", deliveryFee=" + deliveryFee +
                ", shippingAddress='" + shippingAddress + '\'' +
                ", items=" + items +
                '}';
    }
}
