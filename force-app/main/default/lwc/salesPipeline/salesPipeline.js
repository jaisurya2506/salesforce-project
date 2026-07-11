import { LightningElement, api } from 'lwc';

export default class SalesPipeline extends LightningElement {
    @api recordId;
    
    pipelineData = [];
    totalAmount = 0;
    
    connectedCallback() {
        this.loadPipeline();
    }
    
    loadPipeline() {
        // Load sales pipeline
    }
}
