public with sharing class PatientController {

    @AuraEnabled
    public static Id registerPatient(Patient__c patientRecord){
        return PatientService.registerPatient(patientRecord);
    }

    @AuraEnabled(cacheable=true)
    public static List<Patient__c> getPatients(String searchKey){
        return PatientService.getPatients(searchKey);
    }
    @AuraEnabled(cacheable=true)
    public static Patient__c getPatientDetails(Id patientId){
        return PatientService.getPatientDetails(patientId);
    }
}