@isTest
public class TestInvoiceController {
    
    @isTest
    static void testGetAllInvoices() {
        List<Invoice__c> invoices = InvoiceController.getAllInvoices();
        System.assertNotEquals(null, invoices);
    }
    
    @isTest
    static void testGetInvoicesByAccount() {
        Account acc = new Account(Name = 'Test Account');
        insert acc;
        
        List<Invoice__c> invoices = InvoiceController.getInvoicesByAccount(acc.Id);
        System.assertNotEquals(null, invoices);
    }
}
