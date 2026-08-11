trigger BillingTrigger on Bill__c (before insert,before update) {
    if (Trigger.isBefore) {
        if (Trigger.isInsert || Trigger.isUpdate) {
            BillingTriggerHandler.beforeInsertUpdate(Trigger.new);
        }
    }
}