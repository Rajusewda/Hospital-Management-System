public with sharing class AppointmentSelector {

    public static Appointment__c getAppointmentById(Id appointmentId) {
        return [
            SELECT Id, Name, Patient__c, Doctor__c, Appointment_Date__c, Appointment_Time__c,
                   Visit_Type__c, Status__c, Notes__c
            FROM Appointment__c
            WHERE Id = :appointmentId
            LIMIT 1
        ];
    }

    // Used by the trigger handler to detect double-booking. Cancelled appointments don't block the slot.
    public static List<Appointment__c> getConflictingAppointments(Set<Id> doctorIds, Set<Date> appointmentDates, Set<Id> excludeIds) {
        return [
            SELECT Id, Doctor__c, Appointment_Date__c, Appointment_Time__c, Status__c
            FROM Appointment__c
            WHERE Doctor__c IN :doctorIds
            AND Appointment_Date__c IN :appointmentDates
            AND Status__c != 'Cancelled'
            AND Id NOT IN :excludeIds
        ];
    }

}
