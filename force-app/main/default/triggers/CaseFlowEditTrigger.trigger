trigger CaseFlowEditTrigger on Case (before update) {
    if (Trigger.isBefore && Trigger.isUpdate) {
        CaseFlowEditTriggerHandler.compareCaseRecords(Trigger.new,Trigger.oldMap);
    }
}