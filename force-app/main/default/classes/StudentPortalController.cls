/**
 * StudentPortalController class
 * Student self-service portal operations
 */
public with sharing class StudentPortalController {
    
    /**
     * Create student profile
     * @param firstName - First name
     * @param lastName - Last name
     * @param email - Email
     * @return Student Id
     */
    public static Id createStudentProfile(String firstName, String lastName, String email) {
        Student__c student = new Student__c(
            FirstName__c = firstName,
            LastName__c = lastName,
            Email__c = email
        );
        insert student;
        return student.Id;
    }
    
    /**
     * Get student profile
     * @param studentId - Student Id
     * @return Student record
     */
    public static Student__c getStudentProfile(Id studentId) {
        return [SELECT Id, FirstName__c, LastName__c, Email__c, Phone__c, DateOfBirth__c, Gender__c, Address__c, City__c, Country__c FROM Student__c WHERE Id = :studentId];
    }
    
    /**
     * Update student profile
     * @param studentId - Student Id
     * @param email - Email
     * @param phone - Phone
     */
    public static void updateStudentProfile(Id studentId, String email, String phone) {
        Student__c student = [SELECT Id FROM Student__c WHERE Id = :studentId];
        student.Email__c = email;
        student.Phone__c = phone;
        update student;
    }
    
    /**
     * Get admission status for student
     * @param studentId - Student Id
     * @return Status summary
     */
    public static Map<String, Object> getAdmissionStatus(Id studentId) {
        Map<String, Object> status = new Map<String, Object>();
        
        List<AdmissionApplication__c> apps = [SELECT Status__c, Program__c FROM AdmissionApplication__c WHERE StudentID__c = :studentId];
        status.put('applications', apps);
        status.put('totalApplications', apps.size());
        
        return status;
    }
}
