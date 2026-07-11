/**
 * BatchNotifyAdmissionDecisions class
 * Batch job to send admission decisions
 */
public with sharing class BatchNotifyAdmissionDecisions implements Database.Batchable<sObject> {
    
    public Database.QueryLocator start(Database.BatchableContext bc) {
        return Database.getQueryLocator(
            'SELECT Id, Status__c, StudentID__c FROM AdmissionApplication__c WHERE Status__c IN (\'Accepted\', \'Rejected\')'
        );
    }
    
    public void execute(Database.BatchableContext bc, List<AdmissionApplication__c> records) {
        for (AdmissionApplication__c app : records) {
            if (app.Status__c == 'Accepted') {
                AdmissionNotificationService.sendAcceptanceNotification(app.Id);
            } else if (app.Status__c == 'Rejected') {
                AdmissionNotificationService.sendRejectionNotification(app.Id);
            }
        }
    }
    
    public void finish(Database.BatchableContext bc) {
        System.debug('Batch job completed - admission notifications sent');
    }
}
