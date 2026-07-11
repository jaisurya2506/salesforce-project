/**
 * SalesCloudHelper class
 * Handles sales cloud operations
 */
public with sharing class SalesCloudHelper {
    
    /**
     * Get sales pipeline
     * @return Sales pipeline data
     */
    public static List<Map<String, Object>> getSalesPipeline() {
        List<Map<String, Object>> pipeline = new List<Map<String, Object>>();
        
        List<AggregateResult> results = [
            SELECT StageName, SUM(Amount) total, COUNT(Id) count
            FROM Opportunity
            WHERE IsClosed = false
            GROUP BY StageName
            ORDER BY StageName
        ];
        
        for (AggregateResult ar : results) {
            Map<String, Object> stageData = new Map<String, Object>();
            stageData.put('stage', ar.get('StageName'));
            stageData.put('amount', ar.get('total'));
            stageData.put('count', ar.get('count'));
            pipeline.add(stageData);
        }
        
        return pipeline;
    }
    
    /**
     * Forecast revenue
     * @param months - Number of months to forecast
     * @return Forecasted revenue
     */
    public static Decimal forecastRevenue(Integer months) {
        List<Opportunity> opportunities = [
            SELECT Amount, CloseDate FROM Opportunity 
            WHERE IsClosed = false AND CloseDate <= :System.today().addMonths(months)
        ];
        
        Decimal totalForecast = 0;
        for (Opportunity opp : opportunities) {
            totalForecast += opp.Amount;
        }
        
        return totalForecast;
    }
}
