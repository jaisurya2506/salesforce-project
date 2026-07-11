import { LightningElement, api } from 'lwc';

export default class ApplicationReviewConsole extends LightningElement {
    @api recordId;
    
    application = null;
    evaluation = null;
    isLoading = false;
    
    connectedCallback() {
        this.loadApplicationData();
    }
    
    loadApplicationData() {
        this.isLoading = true;
        // Load application and evaluation data
        setTimeout(() => {
            this.isLoading = false;
        }, 1000);
    }
    
    handleAccept() {
        // Update application to Accepted
        console.log('Application accepted');
    }
    
    handleReject() {
        // Update application to Rejected
        console.log('Application rejected');
    }
    
    handleRequestMoreInfo() {
        // Request additional information
        console.log('Requesting more info');
    }
}
