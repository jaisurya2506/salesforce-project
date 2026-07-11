/**
 * AdmissionAnalytics class
 * Analytics and reporting for admissions
 */
public with sharing class AdmissionAnalytics {
    
    /**
     * Get admission statistics
     * @return Statistics map
     */
    public static Map<String, Object> getAdmissionStats() {
        Map<String, Object> stats = new Map<String, Object>();
        
        Integer totalApplications = [SELECT COUNT() FROM AdmissionApplication__c];
        Integer acceptedCount = [SELECT COUNT() FROM AdmissionApplication__c WHERE Status__c = 'Accepted'];
        Integer rejectedCount = [SELECT COUNT() FROM AdmissionApplication__c WHERE Status__c = 'Rejected'];
        Integer underReviewCount = [SELECT COUNT() FROM AdmissionApplication__c WHERE Status__c = 'Under Review'];
        
        stats.put('totalApplications', totalApplications);
        stats.put('accepted', acceptedCount);
        stats.put('rejected', rejectedCount);
        stats.put('underReview', underReviewCount);
        stats.put('acceptanceRate', totalApplications > 0 ? (acceptedCount / totalApplications) * 100 : 0);
        
        return stats;
    }
    
    /**
     * Get program statistics
     * @return Program stats map
     */
    public static Map<String, Integer> getProgramStats() {
        Map<String, Integer> programStats = new Map<String, Integer>();
        
        List<AggregateResult> results = [
            SELECT Program__c, COUNT(Id) count
            FROM AdmissionApplication__c
            GROUP BY Program__c
        ];
        
        for (AggregateResult ar : results) {
            programStats.put((String)ar.get('Program__c'), (Integer)ar.get('count'));
        }
        
        return programStats;
    }
    
    /**
     * Get average application scores
     * @return Average scores
     */
    public static Map<String, Decimal> getAverageScores() {
        Map<String, Decimal> avgScores = new Map<String, Decimal>();
        
        List<AggregateResult> results = [
            SELECT AVG(HighSchoolGPA__c) avgGPA, AVG(SAT_Score__c) avgSAT
            FROM AdmissionApplication__c
        ];
        
        if (!results.isEmpty()) {
            avgScores.put('avgGPA', (Decimal)results[0].get('avgGPA'));
            avgScores.put('avgSAT', (Decimal)results[0].get('avgSAT'));
        }
        
        return avgScores;
    }
}
