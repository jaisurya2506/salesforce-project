/**
 * Trigger: Document Auto-Verify
 */
trigger DocumentAutoVerify on StudentDocument__c (after insert) {
    for (StudentDocument__c doc : Trigger.new) {
        // Auto-verify certain document types
        if (doc.DocumentType__c == 'ID Copy') {
            doc.Status__c = 'Verified';
        }
    }
}
