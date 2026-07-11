/**
 * AdmissionController class
 * Handles admission application operations
 */
public with sharing class AdmissionController {
    
    /**
     * Get all applications for a student
     * @param studentId - Student Id
     * @return List of applications
     */
    public static List<AdmissionApplication__c> getStudentApplications(Id studentId) {
        return [SELECT Id, ApplicationID__c, Program__c, Status__c, HighSchoolGPA__c, SAT_Score__c FROM AdmissionApplication__c WHERE StudentID__c = :studentId];
    }
    
    /**
     * Create new admission application
     * @param studentId - Student Id
     * @param program - Program name
     * @return Application Id
     */
    public static Id createApplication(Id studentId, String program) {
        AdmissionApplication__c app = new AdmissionApplication__c(
            StudentID__c = studentId,
            Program__c = program,
            Status__c = 'Draft',
            ApplicationDate__c = DateTime.now()
        );
        insert app;
        return app.Id;
    }
    
    /**
     * Submit application
     * @param applicationId - Application Id
     */
    public static void submitApplication(Id applicationId) {
        AdmissionApplication__c app = [SELECT Id, Status__c FROM AdmissionApplication__c WHERE Id = :applicationId];
        app.Status__c = 'Submitted';
        update app;
    }
    
    /**
     * Get application details
     * @param applicationId - Application Id
     * @return Application details
     */
    public static AdmissionApplication__c getApplicationDetails(Id applicationId) {
        return [SELECT Id, ApplicationID__c, StudentID__c, Program__c, Status__c, HighSchoolGPA__c, SAT_Score__c, DocumentsSubmitted__c, EssaySubmitted__c FROM AdmissionApplication__c WHERE Id = :applicationId];
    }
}
