/**
 * CaseTrigger
 * Trigger on Case object to handle business logic
 */
trigger CaseTrigger on Case (before insert, before update, after insert, after update) {
    
    if (Trigger.isBefore && (Trigger.isInsert || Trigger.isUpdate)) {
        // Before insert/update logic
        for (Case c : Trigger.new) {
            // Set default values or validate data
            if (String.isBlank(c.Description)) {
                c.Description = 'Case created on ' + System.now();
            }
        }
    }
    
    if (Trigger.isAfter && (Trigger.isInsert || Trigger.isUpdate)) {
        // After insert/update logic
        List<Case> updatedCases = Trigger.new;
        // Perform additional operations if needed
    }
}
