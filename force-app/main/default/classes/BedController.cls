public with sharing class BedController {

    @AuraEnabled
    public static Id saveBed(Bed__c bedRecord) {
        return BedService.saveBed(bedRecord);
    }

    @AuraEnabled(cacheable=true)
    public static List<Bed__c> getAvailableBeds(Id wardId, String searchKey) {
        return BedSelector.getAvailableBeds(wardId, searchKey);
    }

}
