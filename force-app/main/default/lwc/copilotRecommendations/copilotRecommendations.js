import { LightningElement, api } from 'lwc';

export default class CopilotRecommendations extends LightningElement {
    @api recordId;
    
    recommendations = [];
    isLoading = false;
    
    connectedCallback() {
        this.loadRecommendations();
    }
    
    loadRecommendations() {
        this.isLoading = true;
        // Load AI recommendations
        setTimeout(() => {
            this.isLoading = false;
        }, 2000);
    }
}
