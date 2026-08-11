public with sharing class TreatmentSelector {

    public static Treatment__c getTreatmentById(Id treatmentId) {

        return [

            SELECT Id,
                   Name,
                   Patient__c,
                   Doctor__c,
                   Admission__c,
                   Treatment_Date__c,
                   Diagnosis__c,
                   Treatment_Details__c,
                   Prescription__c,
                   Status__c

            FROM Treatment__c

            WHERE Id = :treatmentId

            LIMIT 1

        ];

    }

}