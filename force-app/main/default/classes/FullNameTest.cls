//public class TestClassForFullName {
//}




@isTest
public class FullNameTest {
    @isTest
    static void testConcatenation() {
        // 1. Test Data Setup
        FullNameOfUser__c testObj = new FullNameOfUser__c(
            First_Name__c = 'Raju',
            Last_Name__c = 'Sewda'
        );
        
        // 2. Insert the record (triggers "before insert")
        Test.startTest();
        insert testObj;
        Test.stopTest();
        
        // 3. Verify Results
        FullNameOfUser__c insertedObj = [SELECT Full__c FROM FullNameOfUser__c WHERE Id = :testObj.Id];
        System.assertEquals('Hello World', insertedObj.Full__c);
    }
}