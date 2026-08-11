public class ContactTriggerHandler {
    public static void preventDuplicateContacts(List<Contact> newContacts) {
        Set<String> emailSet = new Set<String>();
        Set<String> phoneSet = new Set<String>();

        for (Contact con : newContacts) {
            if (String.isNotBlank(con.Email)) {
                emailSet.add(con.Email.toLowerCase());
            }
            if (String.isNotBlank(con.Phone)) {
                phoneSet.add(con.Phone);
            }
        }
        if (emailSet.isEmpty() && phoneSet.isEmpty()) {
            return;
        }

        List<Contact> existingContacts = [SELECT Id, Email, Phone FROM Contact WHERE Email IN :emailSet OR Phone IN :phoneSet];
        for (Contact newCon : newContacts) {
            for (Contact oldCon : existingContacts) {
                if (newCon.Id == oldCon.Id) {
                    continue;
                }
                Boolean emailDuplicate =
                    String.isNotBlank(newCon.Email) && String.isNotBlank(oldCon.Email) &&
                    newCon.Email.toLowerCase() == oldCon.Email.toLowerCase();

                Boolean phoneDuplicate =
                    String.isNotBlank(newCon.Phone) && String.isNotBlank(oldCon.Phone) &&
                    newCon.Phone == oldCon.Phone;

                if (emailDuplicate || phoneDuplicate) {
                    newCon.addError('Duplicate Contact found. Email or Phone already exists.');
                    break;
                }
            }
        }
    }

    public static void contactWelcomeMail(List<Contact> newContacts) {
        EmailTemplate welcomeTemplate = [SELECT Id FROM EmailTemplate WHERE DeveloperName = 'Contact_Welcome'LIMIT 1];
        List<Messaging.SingleEmailMessage> emails = new List<Messaging.SingleEmailMessage>();
        for(Contact con : newContacts){
            if(String.isNotBlank(con.Email)){
                Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
                mail.setTargetObjectId(con.Id);
                mail.setTemplateId(welcomeTemplate.Id);
                mail.setSaveAsActivity(false);
                emails.add(mail);
            }
        }
        if(!emails.isEmpty()){
            Messaging.sendEmail(emails);
        }
    }
}