public with sharing class AdmissionService {

    public static Id admitPatient(Admission__c admissionRecord) {

        if (admissionRecord == null) {
            throw new AuraHandledException('Admission record cannot be empty.');
        }

        insert admissionRecord;

        return admissionRecord.Id;
    }

}