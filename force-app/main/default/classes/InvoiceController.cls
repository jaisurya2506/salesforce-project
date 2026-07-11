/**
 * InvoiceController class
 * Controller for Invoice object operations
 */
public with sharing class InvoiceController {
    
    /**
     * Get all invoices
     * @return List of invoices
     */
    public static List<Invoice__c> getAllInvoices() {
        return [SELECT Id, InvoiceNumber__c, Amount__c, Status__c, AccountId__c FROM Invoice__c ORDER BY CreatedDate DESC];
    }
    
    /**
     * Get invoices by account
     * @param accountId - Account Id
     * @return List of invoices
     */
    public static List<Invoice__c> getInvoicesByAccount(Id accountId) {
        return [SELECT Id, InvoiceNumber__c, Amount__c, Status__c FROM Invoice__c WHERE AccountId__c = :accountId];
    }
    
    /**
     * Generate invoice PDF
     * @param invoiceId - Invoice Id
     * @return PDF content
     */
    public static String generateInvoicePDF(Id invoiceId) {
        Invoice__c invoice = [SELECT Id, InvoiceNumber__c, Amount__c FROM Invoice__c WHERE Id = :invoiceId];
        return 'Invoice PDF: ' + invoice.InvoiceNumber__c;
    }
}
