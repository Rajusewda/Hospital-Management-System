public with sharing class PatientSelector {

    public static Patient__c getPatientByMobile(String mobile){

        List<Patient__c> patients = [
            SELECT Id, Name, Mobile__c
            FROM Patient__c
            WHERE Mobile__c = :mobile
            LIMIT 1
        ];

        return patients.isEmpty() ? null : patients[0];
    }

    public static Patient__c getPatientByEmail(String email){

        List<Patient__c> patients = [
            SELECT Id, Name, Email__c
            FROM Patient__c
            WHERE Email__c = :email
            LIMIT 1
        ];

        return patients.isEmpty() ? null : patients[0];
    }

    public static List<Patient__c> getPatients(String searchKey){

        String keyword = '%' + searchKey + '%';

        if(String.isBlank(searchKey)){
            return [
                SELECT Id,
                       Patient_ID__c,
                       Name,
                       First__c,
                       Last_Name__c,
                       Mobile__c,
                       Gender__c,
                       Status__c
                FROM Patient__c
                ORDER BY CreatedDate DESC
                LIMIT 100
            ];
        }

        return [
            SELECT Id,
                   Patient_ID__c,
                   Name,
                   First__c,
                   Last_Name__c,
                   Mobile__c,
                   Gender__c,
                   Status__c
            FROM Patient__c
            WHERE Name LIKE :keyword
               OR Patient_ID__c LIKE :keyword
               OR Mobile__c LIKE :keyword
            ORDER BY CreatedDate DESC
            LIMIT 100
        ];
    }

    public static Patient__c getPatientDetails(Id patientId){

        return [
            SELECT Id,
                   Patient_ID__c,
                   Name,
                   First__c,
                   Last_Name__c,
                   DOB__c,
                   Age__c,
                   Gender__c,
                   Blood_Group__c,
                   Mobile__c,
                   Emergency_Contact__c,
                   Email__c,
                   Address__c,
                   Status__c
            FROM Patient__c
            WHERE Id = :patientId
            LIMIT 1
        ];
    }

}