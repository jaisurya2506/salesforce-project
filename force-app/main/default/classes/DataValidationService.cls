/**
 * DataValidationService class
 * Validates data quality
 */
public with sharing class DataValidationService {
    
    /**
     * Validate account data
     * @param acc - Account record
     * @return Validation result
     */
    public static Map<String, Boolean> validateAccountData(Account acc) {
        Map<String, Boolean> validationResult = new Map<String, Boolean>();
        
        validationResult.put('hasName', !String.isEmpty(acc.Name));
        validationResult.put('hasPhone', !String.isEmpty(acc.Phone));
        validationResult.put('hasWebsite', !String.isEmpty(acc.Website));
        
        return validationResult;
    }
    
    /**
     * Validate contact data
     * @param con - Contact record
     * @return Validation result
     */
    public static Map<String, Boolean> validateContactData(Contact con) {
        Map<String, Boolean> validationResult = new Map<String, Boolean>();
        
        validationResult.put('hasFirstName', !String.isEmpty(con.FirstName));
        validationResult.put('hasLastName', !String.isEmpty(con.LastName));
        validationResult.put('hasEmail', !String.isEmpty(con.Email));
        
        return validationResult;
    }
}
