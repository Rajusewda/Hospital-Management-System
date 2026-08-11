public with sharing class BillingService {

    public static Id saveBill(Bill__c billRecord) {

        if (billRecord == null) {
            throw new AuraHandledException('Bill record cannot be empty.');
        }

        insert billRecord;

        return billRecord.Id;
    }

}