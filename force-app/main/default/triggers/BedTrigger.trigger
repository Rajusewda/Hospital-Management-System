trigger BedTrigger on Bed__c (
    before insert,
    before update
) {

    if (Trigger.isBefore) {

        if (Trigger.isInsert || Trigger.isUpdate) {
            BedTriggerHandler.beforeInsertUpdate(Trigger.new);
        }

    }

}