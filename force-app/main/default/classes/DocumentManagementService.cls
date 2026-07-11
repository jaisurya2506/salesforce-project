/**
 * DocumentManagementService class
 * Handles document uploads and management
 */
public with sharing class DocumentManagementService {
    
    /**
     * Upload student document
     * @param studentId - Student Id
     * @param docType - Document type
     * @param fileName - File name
     * @param fileContent - File content
     * @return Document Id
     */
    public static Id uploadDocument(Id studentId, String docType, String fileName, String fileContent) {
        StudentDocument__c doc = new StudentDocument__c(
            StudentID__c = studentId,
            DocumentType__c = docType,
            UploadDate__c = DateTime.now(),
            Status__c = 'Pending'
        );
        insert doc;
        
        // Store file as ContentVersion
        ContentVersion cv = new ContentVersion();
        cv.Title = fileName;
        cv.PathOnClient = '/' + fileName;
        cv.VersionData = Blob.valueOf(fileContent);
        insert cv;
        
        // Link document
        ContentVersion insertedVersion = [SELECT ContentDocumentId FROM ContentVersion WHERE Id = :cv.Id];
        ContentDocumentLink cdl = new ContentDocumentLink();
        cdl.ContentDocumentId = insertedVersion.ContentDocumentId;
        cdl.LinkedEntityId = doc.Id;
        cdl.ShareType = 'V';
        insert cdl;
        
        return doc.Id;
    }
    
    /**
     * Get student documents
     * @param studentId - Student Id
     * @return List of documents
     */
    public static List<StudentDocument__c> getStudentDocuments(Id studentId) {
        return [SELECT Id, DocumentType__c, UploadDate__c, Status__c FROM StudentDocument__c WHERE StudentID__c = :studentId];
    }
    
    /**
     * Verify document
     * @param documentId - Document Id
     */
    public static void verifyDocument(Id documentId) {
        StudentDocument__c doc = [SELECT Id FROM StudentDocument__c WHERE Id = :documentId];
        doc.Status__c = 'Verified';
        update doc;
    }
}
