@isTest
public class ContactTriggerTest {
    @isTest
    static void testDuplicateEmailAndLastName() {
        
        // Existing Contact
        Contact c1 = new Contact(LastName = 'Sharma',Email = 'abc@test.com');
        insert c1;

        Test.startTest();

        // Duplicate Email
        Contact c2 = new Contact(LastName = 'Verma',Email = 'abc@test.com');
        Database.SaveResult sr1 = Database.insert(c2, false);

        // Duplicate Last Name
        Contact c3 = new Contact(LastName = 'Sharma',Email = 'xyz@test.com');
        Database.SaveResult sr2 = Database.insert(c3, false);

        Test.stopTest();

        System.assertEquals(false, sr1.isSuccess());
        System.assertEquals(false, sr2.isSuccess());

        System.assertEquals('Already Exist',sr1.getErrors()[0].getMessage());
        System.assertEquals('Already Exist',sr2.getErrors()[0].getMessage());
    }

    @isTest
    static void testUniqueContact() {

        Test.startTest();
        Contact c = new Contact(LastName = 'Verma',Email = 'verma@test.com');
        insert c;

        Test.stopTest();
        System.assertNotEquals(null, c.Id);
    }

    @isTest
    static void testUpdateContact() {

        Contact c = new Contact(LastName = 'Singh',Email = 'singh@test.com');
        insert c;
        c.Email = 'newsingh@test.com';

        Test.startTest();
        update c;
        Test.stopTest();

        Contact updatedCon = [SELECT Email FROM Contact WHERE Id = :c.Id];
        System.assertEquals('newsingh@test.com',updatedCon.Email);
    }
}