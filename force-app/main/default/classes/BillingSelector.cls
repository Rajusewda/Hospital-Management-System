public with sharing class BillingSelector {

    public static Bill__c getBillById(Id billId) {

        return [

            SELECT Id,
                   Name,
                   Patient__c,
                   Admission__c,
                   Bill_Date__c,
                   Bed_Charges__c,
                   Treatment_Charges__c,
                   Medicine_Charges__c,
                   Other_Charges__c,
                   Total_Amount__c,
                   Payment_Status__c

            FROM Bill__c

            WHERE Id = :billId

            LIMIT 1

        ];

    }

}