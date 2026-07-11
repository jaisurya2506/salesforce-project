/**
 * OrderController class
 * Controller for Order object operations
 */
public with sharing class OrderController {
    
    /**
     * Get all orders
     * @return List of orders
     */
    public static List<Order> getAllOrders() {
        return [SELECT Id, OrderNumber, Amount, Status, AccountId, CreatedDate FROM Order ORDER BY CreatedDate DESC];
    }
    
    /**
     * Get orders by status
     * @param status - Order status
     * @return List of orders
     */
    public static List<Order> getOrdersByStatus(String status) {
        return [SELECT Id, OrderNumber, Amount, Status, AccountId FROM Order WHERE Status = :status];
    }
    
    /**
     * Create new order
     * @param accountId - Account Id
     * @param amount - Order amount
     * @return Order Id
     */
    public static Id createOrder(Id accountId, Decimal amount) {
        Order ord = new Order(AccountId = accountId, Amount = amount, Status = 'Draft');
        insert ord;
        return ord.Id;
    }
}
