/**
 * EmailNotificationService class
 * Handles email notifications
 */
public with sharing class EmailNotificationService {
    
    /**
     * Send case notification
     * @param caseId - Case Id
     * @param recipientEmail - Recipient email
     */
    public static void sendCaseNotification(Id caseId, String recipientEmail) {
        Case c = [SELECT Id, Subject, Status FROM Case WHERE Id = :caseId];
        
        Messaging.SingleEmailMessage message = new Messaging.SingleEmailMessage();
        message.toAddresses = new String[] { recipientEmail };
        message.subject = 'Case Update: ' + c.Subject;
        message.plainTextBody = 'Your case ' + c.Id + ' status is: ' + c.Status;
        
        Messaging.sendEmail(new Messaging.SingleEmailMessage[] { message });
    }
    
    /**
     * Send opportunity notification
     * @param opportunityId - Opportunity Id
     * @param recipientEmail - Recipient email
     */
    public static void sendOpportunityNotification(Id opportunityId, String recipientEmail) {
        Opportunity opp = [SELECT Id, Name, StageName FROM Opportunity WHERE Id = :opportunityId];
        
        Messaging.SingleEmailMessage message = new Messaging.SingleEmailMessage();
        message.toAddresses = new String[] { recipientEmail };
        message.subject = 'Opportunity Update: ' + opp.Name;
        message.plainTextBody = 'Opportunity ' + opp.Name + ' is now in stage: ' + opp.StageName;
        
        Messaging.sendEmail(new Messaging.SingleEmailMessage[] { message });
    }
}
