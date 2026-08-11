public with sharing class TreatmentController {

    @AuraEnabled
    public static Id saveTreatment(Treatment__c treatmentRecord) {
        return TreatmentService.saveTreatment(treatmentRecord);
    }

}