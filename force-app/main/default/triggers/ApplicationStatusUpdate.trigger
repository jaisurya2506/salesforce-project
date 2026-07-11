/**
 * Trigger: Application Status Update
 */
trigger ApplicationStatusUpdate on AdmissionApplication__c (after update) {
    for (AdmissionApplication__c app : Trigger.new) {
        if (app.Status__c == 'Under Review') {
            // Trigger AI evaluation
            AIAdmissionEvaluator.evaluateApplication(app.Id);
        }
    }
}
