public with sharing class AdmissionTriggerHandler {

    public static void beforeInsertUpdate(List<Admission__c> admissions) {

        for (Admission__c admission : admissions) {

            if (admission.Status__c == null) {
                admission.Status__c = 'Admitted';
            }

        }

    }

}