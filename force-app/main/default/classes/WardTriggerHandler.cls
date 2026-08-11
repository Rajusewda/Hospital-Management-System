public with sharing class WardTriggerHandler {

    public static void beforeInsertUpdate(List<Ward__c> wards) {

        for (Ward__c ward : wards) {

            if (ward.Status__c == null) {
                ward.Status__c = 'Active';
            }

        }

    }

}