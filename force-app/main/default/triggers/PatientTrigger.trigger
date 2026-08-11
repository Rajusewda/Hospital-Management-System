trigger PatientTrigger on Patient__c (before insert,before update){
    PatientTriggerHandler.beforeInsertUpdate(Trigger.new);
}