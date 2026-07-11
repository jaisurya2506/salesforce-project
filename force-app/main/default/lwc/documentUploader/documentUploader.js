import { LightningElement, api } from 'lwc';

export default class DocumentUploader extends LightningElement {
    @api studentId;
    
    documentTypes = [
        { label: 'Transcript', value: 'Transcript' },
        { label: 'Essay', value: 'Essay' },
        { label: 'Recommendation Letter', value: 'Recommendation Letter' },
        { label: 'ID Copy', value: 'ID Copy' }
    ];
    
    selectedDocType = '';
    uploadedDocuments = [];
    
    handleDocTypeChange(event) {
        this.selectedDocType = event.target.value;
    }
    
    handleFileUpload(event) {
        const files = event.detail.files;
        console.log('Files selected:', files);
    }
    
    loadDocuments() {
        // Load uploaded documents
    }
}
