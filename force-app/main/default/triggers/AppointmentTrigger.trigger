trigger AppointmentTrigger on Appointment__c (before insert, before update) {
    if (Trigger.isBefore) {
        if (Trigger.isInsert || Trigger.isUpdate) {
            AppointmentTriggerHandler.beforeInsertUpdate(Trigger.new);
        }
    }
}
