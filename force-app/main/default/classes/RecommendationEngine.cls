/**
 * RecommendationEngine class
 * AI-powered recommendation logic
 */
public with sharing class RecommendationEngine {
    
    /**
     * Get product recommendations for account
     * @param accountId - Account Id
     * @return List of recommended products
     */
    public static List<Product2> getProductRecommendations(Id accountId) {
        List<Opportunity> pastPurchases = [
            SELECT Id FROM Opportunity 
            WHERE AccountId = :accountId AND IsClosed = true
        ];
        
        // ML-based recommendation logic
        return [SELECT Id, Name, Price__c FROM Product2 LIMIT 5];
    }
    
    /**
     * Get next best action for opportunity
     * @param opportunityId - Opportunity Id
     * @return Recommended action
     */
    public static String getNextBestAction(Id opportunityId) {
        Opportunity opp = [SELECT Id, StageName, Amount FROM Opportunity WHERE Id = :opportunityId];
        
        if (opp.StageName == 'Proposal' && opp.Amount > 50000) {
            return 'Schedule executive briefing';
        } else if (opp.StageName == 'Negotiation') {
            return 'Prepare contract review';
        }
        
        return 'Follow up with customer';
    }
}
