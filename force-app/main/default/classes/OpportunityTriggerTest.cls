@isTest
public class OpportunityTriggerTest {

    @testSetup
    static void createData() {

        Account acc = new Account(
            Name = 'Test Account'
        );
        insert acc;

        Opportunity opp = new Opportunity(
            Name = 'Test Opportunity',
            StageName = 'Prospecting',
            CloseDate = Date.today(),
            Amount = 1000,
            AccountId = acc.Id
        );
        insert opp;
    }

    @isTest
    static void testOpportunityTrigger() {

        Account acc = [SELECT Id FROM Account LIMIT 1];
        Opportunity opp = [SELECT Id, Amount FROM Opportunity LIMIT 1];

        Test.startTest();

       

        Test.stopTest();

       

       // System.assertEquals(2000, updatedAcc.AnnualRevenue);
    }
}