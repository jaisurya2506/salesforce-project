/**
 * ContactController class
 * Controller for Contact object operations
 */
public with sharing class ContactController {
    
    /**
     * Get all contacts
     * @return List of contacts
     */
    public static List<Contact> getAllContacts() {
        return [SELECT Id, FirstName, LastName, Email, Phone, AccountId FROM Contact ORDER BY LastName];
    }
    
    /**
     * Get contacts for account
     * @param accountId - Account Id
     * @return List of contacts for the account
     */
    public static List<Contact> getContactsByAccount(Id accountId) {
        return [SELECT Id, FirstName, LastName, Email, Phone FROM Contact WHERE AccountId = :accountId];
    }
    
    /**
     * Create new contact
     * @param firstName - First name
     * @param lastName - Last name
     * @param accountId - Account Id
     * @return Contact Id
     */
    public static Id createContact(String firstName, String lastName, Id accountId) {
        Contact con = new Contact(FirstName = firstName, LastName = lastName, AccountId = accountId);
        insert con;
        return con.Id;
    }
}
