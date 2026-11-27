package com.tap.DaoImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.tap.Dao.OrderItemDao;
import com.tap.model.OrderItem;
import com.tap.util.DBConnection;

public class OrderItemDaoImpl implements OrderItemDao {

    private static final String INSERT_ORDER_ITEM = 
            "INSERT INTO orderitem (orderId, menuId, quantity, itemtotal) "
          + "VALUES (?, ?, ?, ?)";

    private static final String GET_ORDER_ITEM = 
            "SELECT * FROM orderitem WHERE orderItemId = ?";

    private static final String GET_ITEMS_BY_ORDER_ID = 
            "SELECT * FROM orderitem WHERE orderId = ?";

    private static final String GET_ALL_ITEMS = 
            "SELECT * FROM orderitem";

    private static final String UPDATE_ORDER_ITEM = 
            "UPDATE orderitem SET quantity = ?, itemTotal = ? WHERE orderItemId = ?";

    private static final String DELETE_ORDER_ITEM = 
            "DELETE FROM orderitem WHERE orderItemId = ?";

    @Override
    public void addOrderItem(OrderItem item) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(INSERT_ORDER_ITEM)) {

            ps.setInt(1, item.getOrderId());
            ps.setInt(2, item.getMenuId());
            ps.setInt(3, item.getQuantity());
            ps.setDouble(4, item.getItemTotal());

            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public OrderItem getOrderItem(int orderItemId) {
        OrderItem item = null;
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(GET_ORDER_ITEM)) {

            ps.setInt(1, orderItemId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                item = extractOrderItem(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return item;
    }

    @Override
    public List<OrderItem> getOrderItemsByOrderId(int orderId) {
        List<OrderItem> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(GET_ITEMS_BY_ORDER_ID)) {

            ps.setInt(1, orderId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                list.add(extractOrderItem(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public List<OrderItem> getAllOrderItems() {
        List<OrderItem> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(GET_ALL_ITEMS);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(extractOrderItem(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public void updateOrderItem(OrderItem item) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(UPDATE_ORDER_ITEM)) {

            ps.setInt(1, item.getQuantity());
            ps.setDouble(2, item.getItemTotal());
            ps.setInt(3, item.getOrderItemId());

            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteOrderItem(int orderItemId) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(DELETE_ORDER_ITEM)) {
            ps.setInt(1, orderItemId);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    private OrderItem extractOrderItem(ResultSet rs) throws SQLException {
        return new OrderItem(
            rs.getInt("orderItemId"),
            rs.getInt("orderId"),
            rs.getInt("menuId"),
            rs.getInt("quantity"),
            rs.getDouble("itemTotal")
        );
    }
}
