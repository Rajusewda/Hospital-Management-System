public with sharing class BillingController {

    @AuraEnabled
    public static Id saveBill(Bill__c billRecord) {
        return BillingService.saveBill(billRecord);
    }

}