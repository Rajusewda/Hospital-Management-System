public class AccountTriggerHandler {
    public static void accountShippingAddressupdate(List<Account> accounts){
        for(Account acc : accounts){
            if((Acc.BillingCountry != null) && (Acc.ShippingCountry == null)){
                Acc.ShippingCountry = Acc.BillingCountry;
            }
            if((Acc.BillingStreet != null) && (Acc.ShippingStreet == null)) {
                Acc.ShippingStreet = Acc.BillingStreet;
            }
            if((Acc.BillingCity != null) && (Acc.ShippingCity == null)) {
                Acc.ShippingCity = Acc.BillingCity;
            }
            if((Acc.BillingStateCode != null) && (Acc.ShippingStateCode == null)){
                Acc.ShippingStateCode = Acc.BillingStateCode;
            }
            if((Acc.BillingPostalCode != null) && (Acc.ShippingPostalCode == null)){
                Acc.ShippingPostalCode = Acc.BillingPostalCode;
            }
        }
    }

/*
    public static void preventAccountDeletion(List<Account> accountList) {
        Set<Id> accountIds = new Set<Id>();
        for (Account acc : accountList) {
            accountIds.add(acc.Id);
        }
        List<AggregateResult> contactCounts = [SELECT AccountId, COUNT(Id) total FROM Contact WHERE AccountId IN :accountIds AND TestActive__c = true GROUP BY AccountId];
        // Store count in Map
        Map<Id, Integer> activeContactCount = new Map<Id, Integer>();
        for (AggregateResult result : contactCounts) {
            Id accountId = (Id) result.get('AccountId');
            Integer count = (Integer) result.get('total');
            activeContactCount.put(accountId, count);
        }

        for (Account acc : accountList) {
            if (activeContactCount.containsKey(acc.Id) &&
                activeContactCount.get(acc.Id) >= 2) {
                acc.addError('Account cannot be deleted because it has two or more active contacts testactive.');
            }
        }
    }
*/
        
    Public Static void updateOpportunityStage(List<Account>newAccounts){
        set<id> accountIds = new set<id>();
         // Collect AccountIds
        for (Account acc : newAccounts) {
            accountIds.add(acc.Id);
        }
        if (accountIds.isEmpty()) {
            return;
        }

        List<Opportunity> opportunitiesToUpdate = new List<Opportunity>();
        
        List<Opportunity> oppList = [ SELECT Id, StageName, CreatedDate FROM Opportunity WHERE AccountId IN :accountIds];
        for(Opportunity opp : oppList){
            Boolean isOlderThan30Days = opp.CreatedDate.date() <= Date.today().addDays(-30);
            if (isOlderThan30Days && opp.StageName != 'Closed Won') {
                opp.StageName = 'Closed Lost';
                opportunitiesToUpdate.add(opp);
            }
        }
        if (!opportunitiesToUpdate.isEmpty()) {
            update opportunitiesToUpdate;
        }        
    }
    
    Public Static Void UpdateContactMailingCity(List<Account>newAccounts, Map<Id, Account>OldMap){
        Set<Id> accountIds = new Set<Id>();
         Map<Id, String> accountCityMap = new Map<Id, String>();

        for(Account NewAcc : newAccounts){
             Account OldAcc = OldMap.get(NewAcc.Id);         
            if (newAcc.BillingCity != oldAcc.BillingCity) {
            accountIds.add(newAcc.Id);
            accountCityMap.put(newAcc.Id, newAcc.BillingCity); 
        	}   
        }
        
        list<Contact> ContactsToUpdate = [select Id, AccountId, MailingCity from Contact where AccountId IN : AccountIds];

        for(Contact con : ContactsToUpdate){
            con.MailingCity = accountCityMap.get(con.AccountId);
        }
        if (!contactsToUpdate.isEmpty()) {
        update contactsToUpdate;
    	}               
    }
    
}