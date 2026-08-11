public with sharing class WardController {

    @AuraEnabled
    public static Id saveWard(Ward__c wardRecord) {
        return WardService.saveWard(wardRecord);
    }

    @AuraEnabled(cacheable=true)
    public static List<Ward__c> getActiveWards(String searchKey) {
        return WardSelector.getActiveWards(searchKey);
    }

}
