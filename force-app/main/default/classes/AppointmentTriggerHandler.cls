public with sharing class AppointmentTriggerHandler {

    public static void beforeInsertUpdate(List<Appointment__c> appointments) {

        Set<Id> doctorIds = new Set<Id>();
        Set<Date> appointmentDates = new Set<Date>();
        Set<Id> currentIds = new Set<Id>();

        for (Appointment__c appt : appointments) {

            if (String.isBlank(appt.Status__c)) {
                appt.Status__c = 'Scheduled';
            }

            if (appt.Doctor__c != null && appt.Appointment_Date__c != null) {
                doctorIds.add(appt.Doctor__c);
                appointmentDates.add(appt.Appointment_Date__c);
            }

            if (appt.Id != null) {
                currentIds.add(appt.Id);
            }
        }

        if (doctorIds.isEmpty()) {
            return;
        }

        List<Appointment__c> existingAppointments = AppointmentSelector.getConflictingAppointments(
            doctorIds,
            appointmentDates,
            currentIds
        );

        for (Appointment__c appt : appointments) {

            if (appt.Doctor__c == null || appt.Appointment_Date__c == null || appt.Appointment_Time__c == null) {
                continue;
            }

            for (Appointment__c existing : existingAppointments) {
                Boolean sameDoctor = existing.Doctor__c == appt.Doctor__c;
                Boolean sameDate = existing.Appointment_Date__c == appt.Appointment_Date__c;
                Boolean sameTime = existing.Appointment_Time__c == appt.Appointment_Time__c;

                if (sameDoctor && sameDate && sameTime) {
                    appt.addError('This doctor already has an appointment booked at this date and time. Please choose a different slot.');
                    break;
                }
            }
        }
    }

}
