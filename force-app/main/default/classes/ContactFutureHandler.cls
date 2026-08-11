public class ContactFutureHandler {
    @future
    public static void updateContactCompany(Set<Id> accountIds) {
        Map<Id, Account> accountMap = new Map<Id, Account>([SELECT Id, Name FROM Account WHERE Id IN :accountIds]);
        List<Contact> contactsToUpdate = [SELECT Id, AccountId, CompanyName__c FROM Contact WHERE AccountId IN :accountIds];

        for (Contact con : contactsToUpdate) {
            con.CompanyName__c = accountMap.get(con.AccountId).Name;
        }

        if (!contactsToUpdate.isEmpty()) {
            update contactsToUpdate;
        }
    }
}