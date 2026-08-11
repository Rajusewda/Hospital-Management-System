public class OpportunityTriggerHandler {
    public static void updateAccountRevenue(List<Opportunity> newOpps, List<Opportunity> oldOpps, Map<Id, Opportunity> oldOppMap){
        Set<Id> accountIds = new Set<Id>();
        if(Trigger.isInsert || Trigger.isUndelete) {
            for(Opportunity opp : newOpps){
                if(opp.AccountId != null){
                    accountIds.add(opp.AccountId);
                }
            }
        }
        if(Trigger.isUpdate){
            for(Opportunity opp : newOpps){
                Opportunity oldOpp = oldOppMap.get(opp.Id);
                if(opp.AccountId != null){ // current account 
                    accountIds.add(opp.AccountId);
                }
                if(oldOpp.AccountId != null){ // opportunity moved off this account
                    accountIds.add(oldOpp.AccountId);
                }
            }
        }
        if(Trigger.isDelete){
            for(Opportunity opp : oldOpps){
                if(opp.AccountId != null){
                    accountIds.add(opp.AccountId);
                }
            }
        }
        if(accountIds.isEmpty()){
            return;
        }
        // map of accountId -> total revenue
        Map<Id, Decimal> revenueMap = new Map<Id, Decimal>();

        List<AggregateResult> arList = [SELECT AccountId, SUM(Amount) totalRevenue FROM Opportunity WHERE AccountId IN :accountIds GROUP BY AccountId];

        for(AggregateResult ar : arList){
            revenueMap.put((Id)ar.get('AccountId'), (Decimal)ar.get('totalRevenue'));
        }
        // build list of accounts to update
        List<Account> accountsToUpdate = new List<Account>();

        for(Id accId : accountIds){
            Decimal revenue = revenueMap.get(accId);
            accountsToUpdate.add(new Account(
                Id = accId,
                AnnualRevenue = (revenue == null) ? 0 : revenue
            ));
        }
        if(!accountsToUpdate.isEmpty()){
           // update accountsToUpdate;
        }
    }
   
    public static void opportunityFieldUpdateCheck(List<Opportunity> updatedOpp, Map<Id, Opportunity> oldMap) {
        
        for (Opportunity newOpp : updatedOpp) {
            Opportunity oldOpp = oldMap.get(newOpp.Id);
            Boolean opportunityTypeChanged =
                newOpp.Type != oldOpp.Type;

            Boolean opportunityCloseDateChanged =
                newOpp.CloseDate != oldOpp.CloseDate;
            Boolean opportunityStageNameChanged = 
                newOpp.StageName != oldOpp.StageName;
            Boolean opportunityProbabilityChanged = 
                newOpp.Probability != oldOpp.Probability;
            

            if (opportunityTypeChanged) {
                System.debug('Opportunity Type Changed');
            }

            if (opportunityCloseDateChanged) {
                System.debug('Close Date Changed');
            }
            if(opportunityStageNameChanged) {
                System.debug('StageName Changed');
            }
            if(opportunityProbabilityChanged){
                System.debug('Probability Changed');
            }
        }
    }
    
   
       public static void UpdateMultiSelectPicklist(List<Opportunity> newOpportunity, Map<Id, Opportunity> oldMap) {
    	Set<Id> accountIds = new Set<Id>(); 
    	Map<Id, String> accountMultiSelectMap = new Map<Id, String>(); // id and value = new opp accountId and multiselect ki value store krane ke liye
    	for (Opportunity newOpp : newOpportunity) {
            	if (oldMap == null) {
                	accountIds.add(newOpp.AccountId);
                	accountMultiSelectMap.put(newOpp.AccountId, newOpp.MultiSelect_Test__c);
            	}else {
            	Opportunity oldOpp = oldMap.get(newOpp.Id); //new opp ki id se old opp get
            	if (newOpp.MultiSelect_Test__c != oldOpp.MultiSelect_Test__c &&
                	newOpp.AccountId != null) {
                	accountIds.add(newOpp.AccountId);
                	accountMultiSelectMap.put(newOpp.AccountId, newOpp.MultiSelect_Test__c);
            		}
        		}
    	}

    	List<Account> accountsToUpdate = [SELECT Id, MultiSelect_Test__c FROM Account WHERE Id IN :accountIds];
    	for (Account acc : accountsToUpdate) {
        	acc.MultiSelect_Test__c = accountMultiSelectMap.get(acc.Id);
    	}
    	if (!accountsToUpdate.isEmpty()) {
        	update accountsToUpdate;
    	}
	}
}