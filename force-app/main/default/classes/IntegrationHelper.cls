/**
 * IntegrationHelper class
 * Handles integrations with external systems
 */
public with sharing class IntegrationHelper {
    
    /**
     * Call external API
     * @param endpoint - API endpoint
     * @param method - HTTP method
     * @param body - Request body
     * @return API response
     */
    public static String callExternalAPI(String endpoint, String method, String body) {
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        
        request.setEndpoint(endpoint);
        request.setMethod(method);
        request.setHeader('Content-Type', 'application/json');
        
        if (method == 'POST' || method == 'PUT') {
            request.setBody(body);
        }
        
        HttpResponse response = http.send(request);
        return response.getBody();
    }
    
    /**
     * Sync account with external system
     * @param accountId - Account Id
     * @return Sync status
     */
    public static String syncAccountToExternalSystem(Id accountId) {
        Account acc = [SELECT Id, Name, Phone, Website FROM Account WHERE Id = :accountId];
        
        String jsonBody = JSON.serialize(acc);
        String response = callExternalAPI('https://external-api.example.com/accounts', 'POST', jsonBody);
        
        return 'Account synced: ' + response;
    }
}
