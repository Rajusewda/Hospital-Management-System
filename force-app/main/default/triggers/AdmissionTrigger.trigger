trigger AdmissionTrigger on Admission__c (
    before insert,
    before update
) {

    if (Trigger.isBefore) {

        if (Trigger.isInsert || Trigger.isUpdate) {
            AdmissionTriggerHandler.beforeInsertUpdate(Trigger.new);
        }

    }

}