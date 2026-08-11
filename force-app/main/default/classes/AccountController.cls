public with sharing class AccountController {

    @AuraEnabled
    public static String saveAccount(String accountId, String name, String phone, String industry) {
        try {
            Account acc = new Account();

            if (String.isNotBlank(accountId)) {
                acc.Id = accountId;
            }

            acc.Name = String.isNotBlank(name) ? name : 'Untitled Account';
            acc.Phone = phone;
            acc.Industry = industry;

            upsert acc;
            return acc.Id;
        } catch (Exception e) {
            throw new AuraHandledException('Error saving account: ' + e.getMessage());
        }
    }
}