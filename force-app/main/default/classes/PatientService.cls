public with sharing class PatientService {

    public static Id registerPatient(Patient__c patientRecord) {

        if(patientRecord == null){
            throw new AuraHandledException('Patient information is required.');
        }

        // Duplicate Mobile Check
        if(String.isNotBlank(patientRecord.Mobile__c)){
            Patient__c existingPatient =
                PatientSelector.getPatientByMobile(patientRecord.Mobile__c);
            if(existingPatient != null){
                throw new AuraHandledException('Patient already exists with this mobile number.');
            }
        }

        // Duplicate Email Check
        if(String.isNotBlank(patientRecord.Email__c)){
            Patient__c existingEmail =
                PatientSelector.getPatientByEmail(patientRecord.Email__c);
            if(existingEmail != null){
                throw new AuraHandledException('Patient already exists with this email.');
            }
        }
        insert patientRecord;
        return patientRecord.Id;
    }
    public static List<Patient__c> getPatients(String searchKey){
    return PatientSelector.getPatients(searchKey);
    }
    public static Patient__c getPatientDetails(Id patientId){
    return PatientSelector.getPatientDetails(patientId);
    }
}