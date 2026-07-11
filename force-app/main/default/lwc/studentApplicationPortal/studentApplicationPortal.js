import { LightningElement, api } from 'lwc';

export default class StudentApplicationPortal extends LightningElement {
    @api studentId;
    
    applications = [];
    newApplication = {
        program: '',
        highSchoolGPA: 0,
        satScore: 0
    };
    
    connectedCallback() {
        this.loadApplications();
    }
    
    loadApplications() {
        // Load student applications
        console.log('Loading applications for student:', this.studentId);
    }
    
    handleProgramChange(event) {
        this.newApplication.program = event.target.value;
    }
    
    handleGPAChange(event) {
        this.newApplication.highSchoolGPA = event.target.value;
    }
    
    handleSATChange(event) {
        this.newApplication.satScore = event.target.value;
    }
    
    handleCreateApplication() {
        // Create new application
        console.log('Creating application:', this.newApplication);
    }
}
