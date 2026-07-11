/**
 * RESTApiHandler - REST API resource handler
 * Provides REST endpoints for external integrations
 */
@RestResource(urlMapping='/api/v1/accounts/*')
global with sharing class RESTApiHandler {
    
    /**
     * GET method - Retrieve account
     */
    @HttpGet
    global static Account getAccount() {
        RestRequest req = RestContext.request;
        String accountId = req.requestURI.substring(req.requestURI.lastIndexOf('/') + 1);
        
        Account acc = [SELECT Id, Name, Phone, Website, Industry FROM Account WHERE Id = :accountId];
        return acc;
    }
    
    /**
     * POST method - Create account
     */
    @HttpPost
    global static Id createAccount(String name, String phone, String website) {
        Account acc = new Account(Name = name, Phone = phone, Website = website);
        insert acc;
        return acc.Id;
    }
    
    /**
     * PUT method - Update account
     */
    @HttpPut
    global static void updateAccount(String name, String phone) {
        RestRequest req = RestContext.request;
        String accountId = req.requestURI.substring(req.requestURI.lastIndexOf('/') + 1);
        
        Account acc = new Account(Id = accountId, Name = name, Phone = phone);
        update acc;
    }
    
    /**
     * DELETE method - Delete account
     */
    @HttpDelete
    global static void deleteAccount() {
        RestRequest req = RestContext.request;
        String accountId = req.requestURI.substring(req.requestURI.lastIndexOf('/') + 1);
        
        Account acc = new Account(Id = accountId);
        delete acc;
    }
}
