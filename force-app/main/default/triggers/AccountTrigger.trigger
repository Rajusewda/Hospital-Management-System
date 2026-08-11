trigger AccountTrigger on Account (before insert, before update, after update) {
    AccountTriggerHandler.accountShippingAddressupdate(Trigger.new);
    /*
    if (Trigger.isBefore && Trigger.isDelete) {

        AccountTriggerHandler.preventAccountDeletion(Trigger.old);

    }
	*/
    if(Trigger.isAfter && Trigger.isUpdate){
        AccountTriggerHandler.updateOpportunityStage(Trigger.new);
    }
    if(Trigger.isUpdate){
        AccountTriggerHandler.UpdateContactMailingCity(Trigger.new, Trigger.OldMap);
    }
    
   

}