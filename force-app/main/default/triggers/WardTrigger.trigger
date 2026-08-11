trigger WardTrigger on Ward__c (
    before insert,
    before update
) {

    if (Trigger.isBefore) {
        if (Trigger.isInsert || Trigger.isUpdate) {
            WardTriggerHandler.beforeInsertUpdate(Trigger.new);
        }
    }

}