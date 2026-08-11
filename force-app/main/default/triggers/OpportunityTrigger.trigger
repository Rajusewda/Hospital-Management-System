trigger OpportunityTrigger on Opportunity (after insert, after update, after delete, after undelete) {
    OpportunityTriggerHandler.updateAccountRevenue(Trigger.new, Trigger.old, Trigger.oldMap);

    OpportunityTriggerHandler.opportunityFieldUpdateCheck(Trigger.new,Trigger.OldMap);
    
	OpportunityTriggerHandler.UpdateMultiSelectPicklist(Trigger.new,Trigger.OldMap);
   
    
}