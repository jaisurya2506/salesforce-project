import { LightningElement, api } from 'lwc';

export default class AccountList extends LightningElement {
    @api recordId;
    
    columns = [
        { label: 'Name', fieldName: 'Name', type: 'text' },
        { label: 'Phone', fieldName: 'Phone', type: 'phone' },
        { label: 'Website', fieldName: 'Website', type: 'url' },
        { label: 'Industry', fieldName: 'Industry', type: 'text' }
    ];
    
    data = [];
    isLoading = false;
    error = null;
    
    connectedCallback() {
        this.loadAccounts();
    }
    
    loadAccounts() {
        this.isLoading = true;
        // Load accounts data
        this.isLoading = false;
    }
}
