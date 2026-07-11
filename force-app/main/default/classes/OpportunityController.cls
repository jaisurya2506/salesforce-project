/**
 * OpportunityController class
 * Controller for Opportunity object operations
 */
public with sharing class OpportunityController {
    
    /**
     * Get all opportunities
     * @return List of opportunities
     */
    public static List<Opportunity> getAllOpportunities() {
        return [SELECT Id, Name, Amount, StageName, CloseDate, AccountId FROM Opportunity ORDER BY CloseDate];
    }
    
    /**
     * Get opportunities by stage
     * @param stageName - Stage name
     * @return List of opportunities
     */
    public static List<Opportunity> getOpportunitiesByStage(String stageName) {
        return [SELECT Id, Name, Amount, CloseDate, AccountId FROM Opportunity WHERE StageName = :stageName];
    }
    
    /**
     * Get opportunities for account
     * @param accountId - Account Id
     * @return List of opportunities
     */
    public static List<Opportunity> getOpportunitiesByAccount(Id accountId) {
        return [SELECT Id, Name, Amount, StageName, CloseDate FROM Opportunity WHERE AccountId = :accountId];
    }
}
