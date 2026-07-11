/**
 * HelloWorld class
 * Sample Apex class demonstrating basic functionality
 */
public with sharing class HelloWorld {
    
    /**
     * Method to return a greeting message
     * @return String greeting message
     */
    public static String getGreeting() {
        return 'Hello World!';
    }
    
    /**
     * Method to get current user information
     * @return String user information
     */
    public static String getUserInfo() {
        User currentUser = [SELECT Id, Name, Email FROM User WHERE Id = :UserInfo.getUserId()];
        return 'User: ' + currentUser.Name + ' (' + currentUser.Email + ')';
    }
}
