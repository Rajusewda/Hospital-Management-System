public with sharing class BedTriggerHandler {

    public static void beforeInsertUpdate(List<Bed__c> beds) {

        for (Bed__c bed : beds) {

            if (String.isBlank(bed.Status__c)) {
                bed.Status__c = 'Available';
            }

        }

    }

}