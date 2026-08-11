public with sharing class TreatmentTriggerHandler {
    public static void beforeInsertUpdate(List<Treatment__c> treatments) {
        for (Treatment__c treatment : treatments) {
            if (String.isBlank(treatment.Status__c)) {
                treatment.Status__c = 'In Progress';
            }
        }
    }
}