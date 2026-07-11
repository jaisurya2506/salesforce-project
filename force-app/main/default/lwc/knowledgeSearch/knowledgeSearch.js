import { LightningElement } from 'lwc';

export default class KnowledgeSearch extends LightningElement {
    searchTerm = '';
    searchResults = [];
    
    handleSearchChange(event) {
        this.searchTerm = event.target.value;
    }
    
    handleSearch() {
        if (this.searchTerm) {
            this.performSearch();
        }
    }
    
    performSearch() {
        // Search knowledge articles
        console.log('Searching for:', this.searchTerm);
    }
}
