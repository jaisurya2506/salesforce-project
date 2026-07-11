/**
 * ServiceCloudHelper class
 * Handles service cloud operations
 */
public with sharing class ServiceCloudHelper {
    
    /**
     * Create service request
     * @param subject - Request subject
     * @param description - Request description
     * @return Service Request Id
     */
    public static Id createServiceRequest(String subject, String description) {
        Case serviceCase = new Case(
            Subject = subject,
            Description = description,
            Status = 'New',
            Priority = 'Medium'
        );
        insert serviceCase;
        return serviceCase.Id;
    }
    
    /**
     * Get service metrics
     * @return Service metrics map
     */
    public static Map<String, Integer> getServiceMetrics() {
        Map<String, Integer> metrics = new Map<String, Integer>();
        
        Integer openCases = [SELECT COUNT() FROM Case WHERE Status != 'Closed'];
        Integer highPriorityCases = [SELECT COUNT() FROM Case WHERE Priority = 'High' AND Status != 'Closed'];
        Integer averageResolutionTime = 24; // hours
        
        metrics.put('openCases', openCases);
        metrics.put('highPriority', highPriorityCases);
        metrics.put('avgResolutionTime', averageResolutionTime);
        
        return metrics;
    }
}
