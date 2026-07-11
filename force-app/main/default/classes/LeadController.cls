/**
 * LeadController class
 * Controller for Lead object operations
 */
public with sharing class LeadController {
    
    /**
     * Get all leads
     * @return List of leads
     */
    public static List<Lead> getAllLeads() {
        return [SELECT Id, FirstName, LastName, Email, Phone, Company, Status FROM Lead ORDER BY CreatedDate DESC];
    }
    
    /**
     * Get leads by status
     * @param status - Lead status
     * @return List of leads
     */
    public static List<Lead> getLeadsByStatus(String status) {
        return [SELECT Id, FirstName, LastName, Email, Phone, Company FROM Lead WHERE Status = :status];
    }
    
    /**
     * Convert lead to account and contact
     * @param leadId - Lead Id
     * @return Database.LeadConvertResult
     */
    public static Database.LeadConvertResult convertLead(Id leadId) {
        Database.LeadConvert lc = new Database.LeadConvert();
        lc.setLeadId(leadId);
        lc.setConvertedStatus('Qualified');
        
        Database.LeadConvertResult lcr = Database.convertLead(lc);
        return lcr;
    }
}
