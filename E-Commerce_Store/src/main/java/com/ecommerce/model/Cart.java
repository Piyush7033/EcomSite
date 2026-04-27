package com.ecommerce.model;

import javax.persistence.*;
import java.util.*;

@Entity
@Table(name = "cart")
public class Cart {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    private String user;

    @OneToMany(mappedBy = "cart", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<CartItem> items = new ArrayList<>();

    private double total;

    // ✅ ADD ITEM
    public void addItem(CartItem newItem) {

        for (CartItem item : items) {
            if (item.getProduct().getId() == newItem.getProduct().getId()) {
                item.setQuantity(item.getQuantity() + 1);
                calculateTotal();
                return;
            }
        }

        newItem.setCart(this);
        items.add(newItem);
        calculateTotal();
    }

    // ✅ REMOVE ITEM
    public void removeItem(int productId) {
        items.removeIf(item -> item.getProduct().getId() == productId);
        calculateTotal();
    }

    // ✅ INCREMENT ITEM
    public void incrementItem(int productId) {

        for (CartItem item : items) {
            if (item.getProduct().getId() == productId) {
                item.setQuantity(item.getQuantity() + 1);
                break;
            }
        }

        calculateTotal();
    }

    // ✅ DECREMENT ITEM
    public void decrementItem(int productId) {

        Iterator<CartItem> iterator = items.iterator();

        while (iterator.hasNext()) {

            CartItem item = iterator.next();

            if (item.getProduct().getId() == productId) {

                if (item.getQuantity() > 1) {
                    item.setQuantity(item.getQuantity() - 1);
                } else {
                    iterator.remove(); // remove item if qty = 1
                }
                break;
            }
        }

        calculateTotal();
    }

    // ✅ FIXED TOTAL CALCULATION (IMPORTANT)
    public void calculateTotal() {
        total = 0;

        for (CartItem item : items) {
            total += item.getQuantity() * item.getProduct().getPrice();
        }
    }

    // GETTERS & SETTERS
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getUser() { return user; }
    public void setUser(String user) { this.user = user; }

    public List<CartItem> getItems() { return items; }
    public void setItems(List<CartItem> items) { this.items = items; }

    public double getTotal() { return total; }
    public void setTotal(double total) { this.total = total; }
}