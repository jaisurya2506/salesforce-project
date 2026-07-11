/**
 * BatchAccountProcessor - Batch job for processing accounts
 */
global class BatchAccountProcessor implements Database.Batchable<sObject> {
    
    global Database.QueryLocator start(Database.BatchableContext bc) {
        return Database.getQueryLocator([SELECT Id, Name, Phone FROM Account]);
    }
    
    global void execute(Database.BatchableContext bc, List<Account> accounts) {
        for (Account acc : accounts) {
            if (String.isEmpty(acc.Phone)) {
                acc.Phone = 'Not Available';
            }
        }
        update accounts;
    }
    
    global void finish(Database.BatchableContext bc) {
        System.debug('Batch job completed');
    }
}
