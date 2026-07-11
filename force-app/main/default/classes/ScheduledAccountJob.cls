/**
 * ScheduledAccountJob - Scheduled job for account processing
 */
global class ScheduledAccountJob implements Schedulable {
    
    global void execute(SchedulableContext sc) {
        BatchAccountProcessor batch = new BatchAccountProcessor();
        Database.executeBatch(batch, 200);
    }
}
