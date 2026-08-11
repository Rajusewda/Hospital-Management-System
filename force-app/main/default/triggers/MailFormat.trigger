trigger MailFormat on FullNameOfUser__c (before insert,before update,after insert, after update) {
    for (FullNameOfUser__c obj : Trigger.new) {       
        if(!obj.Mail__c.Contains('@')|| !obj.Mail__c.Contains('.')){
            obj.Mail__c.addError('Email should contain @ and .');
        }
    }
    List<Messaging.SingleEmailMessage> emails = new List<Messaging.SingleEmailMessage>();   
    for (FullNameOfUser__c c : Trigger.new) {
        if (c.Mail__c != null) {
            Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
            mail.setToAddresses(new String[] {c.Mail__c});
            mail.setSubject('Welcome to our Platform!');
            mail.setPlainTextBody('Hello ' + c.First_Name__c  + ', thank you for creating a record.');
            emails.add(mail);
        }
    }   
    if (!emails.isEmpty()) {
        Messaging.sendEmail(emails);
    }
}



/* trigger MailFormat on FullNameOfUser__c (after insert,after update) {
    List<Messaging.SingleEmailMessage> emails = new List<Messaging.SingleEmailMessage>();   
    for (FullNameOfUser__c c : Trigger.new) {
        if (c.Mail__c != null) {
            Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
            mail.setToAddresses(new String[] {c.Mail__c});
            mail.setSubject('Welcome to our Platform!');
            mail.setPlainTextBody('Hello ' + c.First_Name__c  + ', thank you for creating a record.');
            emails.add(mail);
        }
    }   
    if (!emails.isEmpty()) {
        Messaging.sendEmail(emails);
    }
}
*/