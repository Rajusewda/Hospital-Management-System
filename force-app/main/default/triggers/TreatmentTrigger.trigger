trigger TreatmentTrigger on Treatment__c (
    before insert,
    before update
) {

    if (Trigger.isBefore) {

        if (Trigger.isInsert || Trigger.isUpdate) {
            TreatmentTriggerHandler.beforeInsertUpdate(Trigger.new);
        }

    }

}