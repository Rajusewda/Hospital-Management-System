public with sharing class AdmissionController {

    @AuraEnabled
    public static Id admitPatient(Admission__c admissionRecord) {
        return AdmissionService.admitPatient(admissionRecord);
    }

    @AuraEnabled(cacheable=true)
    public static List<Admission__c> getAdmissionsByPatient(Id patientId) {
        return AdmissionSelector.getAdmissionsByPatient(patientId);
    }

}
