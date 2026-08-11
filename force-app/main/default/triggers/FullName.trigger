trigger FullName on FullNameOfUser__c (before insert, before update) {

    for(FullNameOfUser__c obj : Trigger.new) {

        obj.Full__c = obj.First_Name__c + ' ' + obj.Last_Name__c;

    }

}