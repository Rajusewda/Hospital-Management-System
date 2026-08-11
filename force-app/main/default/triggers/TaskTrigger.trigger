trigger TaskTrigger on Task (before delete) {
    TaskTriggerHandler.PreventTaskDetetions(Trigger.old);
}