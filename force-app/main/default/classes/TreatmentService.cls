public with sharing class TreatmentService {

    public static Id saveTreatment(Treatment__c treatmentRecord) {

        if (treatmentRecord == null) {
            throw new AuraHandledException('Treatment record cannot be empty.');
        }

        insert treatmentRecord;

        return treatmentRecord.Id;
    }

}