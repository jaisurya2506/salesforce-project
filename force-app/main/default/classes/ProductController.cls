/**
 * ProductController class
 * Controller for Product object operations
 */
public with sharing class ProductController {
    
    /**
     * Get all products
     * @return List of products
     */
    public static List<Product2> getAllProducts() {
        return [SELECT Id, Name, Description, Price__c, SKU FROM Product2 WHERE IsActive = true];
    }
    
    /**
     * Search products
     * @param keyword - Search keyword
     * @return List of matching products
     */
    public static List<Product2> searchProducts(String keyword) {
        String searchKey = '%' + keyword + '%';
        return [SELECT Id, Name, Description, Price__c FROM Product2 WHERE Name LIKE :searchKey];
    }
    
    /**
     * Get product details
     * @param productId - Product Id
     * @return Product details
     */
    public static Product2 getProductDetails(Id productId) {
        return [SELECT Id, Name, Description, Price__c, SKU FROM Product2 WHERE Id = :productId];
    }
}
