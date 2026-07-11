/**
 * AgentForceHelper - Helper class for Agentforce operations
 */
public with sharing class AgentForceHelper {
    
    /**
     * Create interaction record
     * @param type - Interaction type
     * @param status - Status
     * @return Interaction Id
     */
    public static Id createInteraction(String type, String status) {
        Interaction__c interaction = new Interaction__c();
        interaction.InteractionType__c = type;
        interaction.Status__c = status;
        interaction.AgentId__c = UserInfo.getUserId();
        
        insert interaction;
        return interaction.Id;
    }
    
    /**
     * Get agent configuration
     * @param agentName - Agent name
     * @return Agent configuration
     */
    public static AgentConfig__c getAgentConfig(String agentName) {
        return [SELECT Id, AgentName__c, AgentType__c, IsActive__c FROM AgentConfig__c WHERE AgentName__c = :agentName LIMIT 1];
    }
    
    /**
     * Log interaction activity
     * @param interactionId - Interaction Id
     * @param message - Message
     */
    public static void logActivity(Id interactionId, String message) {
        System.debug('Interaction ' + interactionId + ': ' + message);
    }
}
