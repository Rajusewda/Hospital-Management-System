trigger ContactTrigger on Contact (after insert, after update) {
    ContactTriggerHandler.preventDuplicatecontacts(Trigger.new);
    ContactTriggerHandler.contactWelcomeMail(Trigger.new);
}