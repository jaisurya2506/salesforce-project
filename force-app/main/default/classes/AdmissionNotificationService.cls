/**
 * AdmissionNotificationService class
 * Sends notifications to students
 */
public with sharing class AdmissionNotificationService {
    
    /**
     * Send acceptance notification
     * @param applicationId - Application Id
     */
    public static void sendAcceptanceNotification(Id applicationId) {
        AdmissionApplication__c app = [SELECT StudentID__c FROM AdmissionApplication__c WHERE Id = :applicationId];
        Student__c student = [SELECT Email__c, FirstName__c FROM Student__c WHERE Id = :app.StudentID__c];
        
        Messaging.SingleEmailMessage message = new Messaging.SingleEmailMessage();
        message.toAddresses = new String[] { student.Email__c };
        message.subject = 'Congratulations! You have been accepted';
        message.plainTextBody = 'Dear ' + student.FirstName__c + ',\n\nWe are pleased to inform you that your application has been accepted.';
        
        Messaging.sendEmail(new Messaging.SingleEmailMessage[] { message });
    }
    
    /**
     * Send rejection notification
     * @param applicationId - Application Id
     */
    public static void sendRejectionNotification(Id applicationId) {
        AdmissionApplication__c app = [SELECT StudentID__c FROM AdmissionApplication__c WHERE Id = :applicationId];
        Student__c student = [SELECT Email__c, FirstName__c FROM Student__c WHERE Id = :app.StudentID__c];
        
        Messaging.SingleEmailMessage message = new Messaging.SingleEmailMessage();
        message.toAddresses = new String[] { student.Email__c };
        message.subject = 'Application Status Update';
        message.plainTextBody = 'Dear ' + student.FirstName__c + ',\n\nThank you for your application.';
        
        Messaging.sendEmail(new Messaging.SingleEmailMessage[] { message });
    }
}
