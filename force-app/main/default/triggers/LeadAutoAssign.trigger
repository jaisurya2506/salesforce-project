/**
 * Trigger: Lead Auto-assign
 */
trigger LeadAutoAssign on Lead (before insert, before update) {
    for (Lead lead : Trigger.new) {
        if (String.isEmpty(lead.OwnerId)) {
            lead.OwnerId = UserInfo.getUserId();
        }
    }
}
