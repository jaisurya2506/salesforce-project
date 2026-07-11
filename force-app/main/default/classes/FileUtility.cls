/**
 * FileUtility class
 * Handles file operations
 */
public with sharing class FileUtility {
    
    /**
     * Upload file
     * @param fileName - File name
     * @param fileContent - File content
     * @param linkedEntityId - Linked entity
     * @return ContentDocument Id
     */
    public static Id uploadFile(String fileName, String fileContent, Id linkedEntityId) {
        ContentVersion cv = new ContentVersion();
        cv.Title = fileName;
        cv.PathOnClient = '/' + fileName;
        cv.VersionData = Blob.valueOf(fileContent);
        insert cv;
        
        ContentVersion insertedVersion = [SELECT Id, ContentDocumentId FROM ContentVersion WHERE Id = :cv.Id];
        
        ContentDocumentLink cdl = new ContentDocumentLink();
        cdl.ContentDocumentId = insertedVersion.ContentDocumentId;
        cdl.LinkedEntityId = linkedEntityId;
        cdl.ShareType = 'V';
        insert cdl;
        
        return insertedVersion.ContentDocumentId;
    }
    
    /**
     * Get file content
     * @param contentDocumentId - Content document Id
     * @return File content
     */
    public static String getFileContent(Id contentDocumentId) {
        ContentVersion cv = [SELECT VersionData FROM ContentVersion WHERE ContentDocumentId = :contentDocumentId LIMIT 1];
        return cv.VersionData.toString();
    }
}
