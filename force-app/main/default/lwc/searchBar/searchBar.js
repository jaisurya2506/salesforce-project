import { LightningElement, api } from 'lwc';

export default class SearchBar extends LightningElement {
    searchTerm = '';
    searchResults = [];
    
    handleSearchChange(event) {
        this.searchTerm = event.target.value;
    }
    
    handleSearch() {
        if (this.searchTerm.length >= 3) {
            this.performGlobalSearch();
        }
    }
    
    performGlobalSearch() {
        // Perform SOSL search
        console.log('Searching for:', this.searchTerm);
    }
}
