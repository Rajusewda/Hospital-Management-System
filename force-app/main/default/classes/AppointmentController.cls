public with sharing class AppointmentController {

    @AuraEnabled
    public static Id bookAppointment(Appointment__c appointmentRecord) {
        return AppointmentService.bookAppointment(appointmentRecord);
    }

}
