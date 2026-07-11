import { LightningElement, api } from 'lwc';

export default class AgentDashboard extends LightningElement {
    @api recordId;
    
    agentStats = {
        activeChats: 0,
        availableAgents: 0,
        averageHandleTime: 0
    };
    
    connectedCallback() {
        this.loadAgentMetrics();
    }
    
    loadAgentMetrics() {
        // Load metrics from AgentForce
    }
}
