import { LightningElement, api } from 'lwc';

export default class AIEvaluationDashboard extends LightningElement {
    @api applicationId;
    
    evaluation = null;
    isLoading = false;
    
    connectedCallback() {
        this.loadEvaluation();
    }
    
    loadEvaluation() {
        this.isLoading = true;
        // Load AI evaluation
        setTimeout(() => {
            this.isLoading = false;
        }, 1000);
    }
    
    getRecommendationClass() {
        if (!this.evaluation) return '';
        
        switch(this.evaluation.recommendation) {
            case 'Strong Accept':
                return 'slds-badge slds-theme_success';
            case 'Accept':
                return 'slds-badge slds-theme_info';
            case 'Maybe':
                return 'slds-badge slds-theme_warning';
            case 'Reject':
                return 'slds-badge slds-theme_error';
            default:
                return 'slds-badge';
        }
    }
}
