public with sharing class PatientTriggerHandler {

    public static void beforeInsertUpdate(List<Patient__c> patients){

        for(Patient__c patient : patients){

            String firstName = String.isBlank(patient.First__c)
                ? ''
                : patient.First__c.trim();

            String lastName = String.isBlank(patient.Last_Name__c)
                ? ''
                : patient.Last_Name__c.trim();

            patient.Name = (firstName + ' ' + lastName).trim();
        }

    }

}