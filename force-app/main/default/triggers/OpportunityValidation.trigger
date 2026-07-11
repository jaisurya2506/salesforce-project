/**
 * Trigger: Opportunity Validation
 */
trigger OpportunityValidation on Opportunity (before insert, before update) {
    for (Opportunity opp : Trigger.new) {
        if (opp.Amount <= 0) {
            opp.addError('Amount must be greater than zero');
        }
        if (opp.CloseDate < System.today()) {
            opp.addError('Close date must be in the future');
        }
    }
}
