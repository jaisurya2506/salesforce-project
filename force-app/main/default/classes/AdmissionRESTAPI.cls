/**
 * AdmissionRESTAPI class
 * REST API for admission system
 */
@RestResource(urlMapping='/admission/*')
global with sharing class AdmissionRESTAPI {
    
    @HttpPost
    global static Id createStudentApplication(String firstName, String lastName, String email, String program, Decimal gpa, Integer satScore) {
        try {
            // Create student
            Student__c student = new Student__c(
                FirstName__c = firstName,
                LastName__c = lastName,
                Email__c = email
            );
            insert student;
            
            // Create application
            AdmissionApplication__c app = new AdmissionApplication__c(
                StudentID__c = student.Id,
                Program__c = program,
                HighSchoolGPA__c = gpa,
                SAT_Score__c = satScore,
                Status__c = 'Submitted'
            );
            insert app;
            
            return app.Id;
        } catch (Exception e) {
            System.debug('Error creating application: ' + e.getMessage());
            return null;
        }
    }
    
    @HttpGet
    global static AdmissionApplication__c getApplication(String applicationId) {
        return [SELECT Id, ApplicationID__c, Program__c, Status__c, HighSchoolGPA__c, SAT_Score__c FROM AdmissionApplication__c WHERE Id = :applicationId];
    }
}
