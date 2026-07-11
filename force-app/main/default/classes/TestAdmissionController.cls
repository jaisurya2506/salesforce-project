/**
 * Test class for AdmissionController
 */
@isTest
public class TestAdmissionController {
    
    @isTest
    static void testCreateApplication() {
        // Create test student
        Student__c student = new Student__c(
            FirstName__c = 'John',
            LastName__c = 'Doe',
            Email__c = 'john@example.com'
        );
        insert student;
        
        // Create application
        Id appId = AdmissionController.createApplication(student.Id, 'Computer Science');
        System.assertNotEquals(null, appId);
    }
    
    @isTest
    static void testGetStudentApplications() {
        // Create test student
        Student__c student = new Student__c(
            FirstName__c = 'Jane',
            LastName__c = 'Smith',
            Email__c = 'jane@example.com'
        );
        insert student;
        
        // Get applications
        List<AdmissionApplication__c> apps = AdmissionController.getStudentApplications(student.Id);
        System.assertNotEquals(null, apps);
    }
    
    @isTest
    static void testSubmitApplication() {
        // Create test student
        Student__c student = new Student__c(
            FirstName__c = 'Bob',
            LastName__c = 'Johnson',
            Email__c = 'bob@example.com'
        );
        insert student;
        
        // Create application
        Id appId = AdmissionController.createApplication(student.Id, 'Engineering');
        
        // Submit application
        AdmissionController.submitApplication(appId);
        
        AdmissionApplication__c app = [SELECT Status__c FROM AdmissionApplication__c WHERE Id = :appId];
        System.assertEquals('Submitted', app.Status__c);
    }
}
