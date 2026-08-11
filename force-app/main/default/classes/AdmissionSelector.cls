public with sharing class AdmissionSelector {

    public static Admission__c getAdmissionById(Id admissionId) {

        return [
            SELECT Id,
                   Name,
                   Patient__c,
                   Doctor__c,
                   Admission_Date__c,
                   Discharge_Date__c,
                   Ward__c,
                   Bed__c,
                   Status__c,
                   Diagnosis__c
            FROM Admission__c
            WHERE Id = :admissionId
            LIMIT 1
        ];
    }

    public static List<Admission__c> getAdmissionsByPatient(Id patientId) {

        if (patientId == null) {
            return new List<Admission__c>();
        }

        return [
            SELECT Id, Name, Admission_Date__c, Discharge_Date__c, Ward__c, Status__c
            FROM Admission__c
            WHERE Patient__c = :patientId
            ORDER BY Admission_Date__c DESC
            LIMIT 20
        ];
    }

}
