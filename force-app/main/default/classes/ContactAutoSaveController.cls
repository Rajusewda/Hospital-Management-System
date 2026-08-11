public with sharing class ContactAutoSaveController {

    @AuraEnabled
    public static Id autoSaveContact(Contact con) {

        if(con == null){
            throw new AuraHandledException('Contact data is required.');
        }

        if(String.isBlank(con.LastName)){
            throw new AuraHandledException('Last Name is required.');
        }

        if(con.Id == null){
            insert con;
        }else{
            update con;
        }

        return con.Id;
    }
}