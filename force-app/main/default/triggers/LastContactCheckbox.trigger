trigger LastContactCheckbox on Contact (before insert) {
    set<Id> newcontact = new set<Id>();
    for(contact con : Trigger.new){
        if(con.AccountId != null && con.Last_Contact__c  == true){
            newcontact.add(con.AccountId);
        }
    
    }
	List <Contact> ExistingContacts = [select Id,AccountId from contact where AccountId != null and AccountId IN : newcontact and Last_Contact__c  = true];    
    
    for(contact oldcon : ExistingContacts){
        oldcon.Last_Contact__c  = False;
        
    }
    for(contact con : Trigger.new){
        con.Last_Contact__c  = True;
    }
    update ExistingContacts;
}