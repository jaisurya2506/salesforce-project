/**
 * DataImportService class
 * Handles bulk data imports
 */
public with sharing class DataImportService {
    
    /**
     * Import accounts from external source
     * @param accountsData - JSON data
     * @return Number of imported records
     */
    public static Integer importAccounts(String accountsData) {
        List<Account> accountsToInsert = new List<Account>();
        
        // Parse JSON and create accounts
        List<Object> parsedData = (List<Object>)JSON.deserializeUntyped(accountsData);
        
        for (Object obj : parsedData) {
            Map<String, Object> accountMap = (Map<String, Object>)obj;
            Account acc = new Account(
                Name = (String)accountMap.get('name'),
                Phone = (String)accountMap.get('phone'),
                Website = (String)accountMap.get('website')
            );
            accountsToInsert.add(acc);
        }
        
        insert accountsToInsert;
        return accountsToInsert.size();
    }
    
    /**
     * Import contacts from external source
     * @param contactsData - JSON data
     * @return Number of imported records
     */
    public static Integer importContacts(String contactsData) {
        List<Contact> contactsToInsert = new List<Contact>();
        
        List<Object> parsedData = (List<Object>)JSON.deserializeUntyped(contactsData);
        
        for (Object obj : parsedData) {
            Map<String, Object> contactMap = (Map<String, Object>)obj;
            Contact con = new Contact(
                FirstName = (String)contactMap.get('firstName'),
                LastName = (String)contactMap.get('lastName'),
                Email = (String)contactMap.get('email')
            );
            contactsToInsert.add(con);
        }
        
        insert contactsToInsert;
        return contactsToInsert.size();
    }
}
