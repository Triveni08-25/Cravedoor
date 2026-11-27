package com.tap.model;

import java.util.Collection;
import java.util.LinkedHashMap;
import java.util.Map;

public class Cart {

    private Map<Integer, CartItem> items;

    public Cart() {
        items = new LinkedHashMap<>();
    }

    // Add item to cart
    public boolean addItem(Menu menu) {

        int menuId = menu.getMenuId();

        // If item already exists, increase quantity
        if (items.containsKey(menuId)) {

            CartItem existingItem = items.get(menuId);

            existingItem.setQuantity(
                    existingItem.getQuantity() + 1
            );

        } else {

            CartItem cartItem = new CartItem(menu, 1);

            items.put(menuId, cartItem);
        }

        return true;
    }

    // Update quantity
    public void updateQuantity(int menuId, int quantity) {

        if (items.containsKey(menuId)) {

            if (quantity <= 0) {

                removeItem(menuId);

            } else {

                CartItem cartItem = items.get(menuId);

                cartItem.setQuantity(quantity);
            }
        }
    }

    // Remove item from cart
    public void removeItem(int menuId) {

        items.remove(menuId);
    }

    // Get all cart items
    public Collection<CartItem> getItems() {

        return items.values();
    }

    // Calculate total amount
    public double getTotal() {

        double total = 0;

        for (CartItem cartItem : items.values()) {

            total += cartItem.getSubtotal();
        }

        return total;
    }

    // Clear cart
    public void clear() {

        items.clear();
    }

    @Override
    public String toString() {

        return "Cart [items=" + items + "]";
    }
}