/**
 * TestHelloWorld class
 * Test class for HelloWorld
 */
@isTest
public class TestHelloWorld {
    
    @isTest
    static void testGetGreeting() {
        String greeting = HelloWorld.getGreeting();
        System.assertEquals('Hello World!', greeting);
    }
    
    @isTest
    static void testGetUserInfo() {
        String userInfo = HelloWorld.getUserInfo();
        System.assertNotEquals(null, userInfo);
        System.assert(userInfo.contains('User:'));
    }
}
