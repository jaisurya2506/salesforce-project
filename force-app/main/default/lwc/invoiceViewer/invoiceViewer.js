import { LightningElement, api } from 'lwc';

export default class InvoiceViewer extends LightningElement {
    @api recordId;
    
    invoice = null;
    isLoading = false;
    
    connectedCallback() {
        this.loadInvoice();
    }
    
    loadInvoice() {
        this.isLoading = true;
        // Load invoice details
        this.isLoading = false;
    }
    
    handlePrint() {
        window.print();
    }
    
    handleDownloadPDF() {
        // Download PDF
    }
}
