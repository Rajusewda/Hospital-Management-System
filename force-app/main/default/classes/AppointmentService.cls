public with sharing class AppointmentService {

    public static Id bookAppointment(Appointment__c appointmentRecord) {

        if (appointmentRecord == null) {
            throw new AuraHandledException('Appointment record cannot be empty.');
        }

        insert appointmentRecord;

        return appointmentRecord.Id;
    }

}
