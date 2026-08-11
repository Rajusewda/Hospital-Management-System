trigger EmployeeTrigger on Employee__c (

    before insert,
    before update,

    after insert,
    after update,
    after delete,
    after undelete
) {

    if(Trigger.isBefore) {

        if(Trigger.isInsert || Trigger.isUpdate) {

            EmployeeTriggerHandler.validateHierarchy(
                Trigger.new,
                Trigger.oldMap
            );
        }
    }

    if(Trigger.isAfter) {

        if(Trigger.isInsert) {

            EmployeeTriggerHandler.afterInsert(
                Trigger.new
            );
        }

        if(Trigger.isUpdate) {

            EmployeeTriggerHandler.afterUpdate(
                Trigger.new,
                Trigger.oldMap
            );
        }

        if(Trigger.isDelete) {

            EmployeeTriggerHandler.afterDelete(
                Trigger.old
            );
        }

        if(Trigger.isUndelete) {

            EmployeeTriggerHandler.afterUndelete(
                Trigger.new
            );
        }
    }
}