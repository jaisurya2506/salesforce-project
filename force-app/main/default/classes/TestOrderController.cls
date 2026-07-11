@isTest
public class TestOrderController {
    
    @isTest
    static void testGetAllOrders() {
        // Test data setup
        List<Order> orders = OrderController.getAllOrders();
        System.assertNotEquals(null, orders);
    }
    
    @isTest
    static void testGetOrdersByStatus() {
        List<Order> orders = OrderController.getOrdersByStatus('Draft');
        System.assertNotEquals(null, orders);
    }
    
    @isTest
    static void testCreateOrder() {
        // Create test account
        Account acc = new Account(Name = 'Test Account');
        insert acc;
        
        // Create order
        Id orderId = OrderController.createOrder(acc.Id, 5000);
        System.assertNotEquals(null, orderId);
    }
}
