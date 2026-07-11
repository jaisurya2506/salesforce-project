/**
 * CaseController class
 * Controller for Case object operations
 */
public with sharing class CaseController {
    
    /**
     * Get all cases
     * @return List of cases
     */
    public static List<Case> getAllCases() {
        return [SELECT Id, Subject, Status, Priority, AccountId, ContactId FROM Case ORDER BY CreatedDate DESC];
    }
    
    /**
     * Get cases by status
     * @param status - Case status
     * @return List of cases
     */
    public static List<Case> getCasesByStatus(String status) {
        return [SELECT Id, Subject, Priority, AccountId, ContactId FROM Case WHERE Status = :status];
    }
    
    /**
     * Create new case
     * @param subject - Case subject
     * @param accountId - Account Id
     * @return Case Id
     */
    public static Id createCase(String subject, Id accountId) {
        Case c = new Case(Subject = subject, AccountId = accountId, Status = 'New');
        insert c;
        return c.Id;
    }
}
