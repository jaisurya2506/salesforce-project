/**
 * AccountController class
 * Controller for Account object operations
 */
public with sharing class AccountController {
    
    /**
     * Get all accounts
     * @return List of accounts
     */
    public static List<Account> getAllAccounts() {
        return [SELECT Id, Name, Phone, Website, Industry FROM Account ORDER BY Name];
    }
    
    /**
     * Get account by Id
     * @param accountId - Account Id
     * @return Account record
     */
    public static Account getAccountById(Id accountId) {
        return [SELECT Id, Name, Phone, Website, Industry, Description FROM Account WHERE Id = :accountId];
    }
    
    /**
     * Create new account
     * @param accountName - Account name
     * @return Account Id
     */
    public static Id createAccount(String accountName) {
        Account acc = new Account(Name = accountName);
        insert acc;
        return acc.Id;
    }
}
