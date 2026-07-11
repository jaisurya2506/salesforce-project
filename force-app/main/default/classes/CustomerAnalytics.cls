/**
 * CustomerAnalytics class
 * Provides customer analytics and reporting
 */
public with sharing class CustomerAnalytics {
    
    /**
     * Get customer lifetime value
     * @param accountId - Account Id
     * @return Total revenue from customer
     */
    public static Decimal getCustomerLifetimeValue(Id accountId) {
        AggregateResult result = [SELECT SUM(Amount) total FROM Opportunity WHERE AccountId = :accountId];
        return (Decimal)result.get('total');
    }
    
    /**
     * Get customer health score
     * @param accountId - Account Id
     * @return Health score 1-100
     */
    public static Integer getCustomerHealthScore(Id accountId) {
        Account acc = [SELECT Id FROM Account WHERE Id = :accountId];
        Integer openCases = [SELECT COUNT() FROM Case WHERE AccountId = :accountId AND Status != 'Closed'];
        Integer opportunities = [SELECT COUNT() FROM Opportunity WHERE AccountId = :accountId AND StageName = 'Closed Won'];
        
        Integer score = 75 - (openCases * 5) + (opportunities * 2);
        return Math.max(0, Math.min(100, score));
    }
    
    /**
     * Get account revenue by period
     * @param accountId - Account Id
     * @return Revenue data
     */
    public static Map<String, Decimal> getRevenueByPeriod(Id accountId) {
        Map<String, Decimal> revenueMap = new Map<String, Decimal>();
        
        List<AggregateResult> results = [
            SELECT CALENDAR_YEAR(CreatedDate) year, SUM(Amount) total 
            FROM Opportunity 
            WHERE AccountId = :accountId AND IsClosed = true
            GROUP BY CALENDAR_YEAR(CreatedDate)
        ];
        
        for (AggregateResult ar : results) {
            String year = String.valueOf(ar.get('year'));
            revenueMap.put(year, (Decimal)ar.get('total'));
        }
        
        return revenueMap;
    }
}
