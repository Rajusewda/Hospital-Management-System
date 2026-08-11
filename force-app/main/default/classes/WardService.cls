public with sharing class WardService {

    public static Id saveWard(Ward__c wardRecord) {

        if (wardRecord == null) {
            throw new AuraHandledException('Ward record cannot be empty.');
        }

        insert wardRecord;

        return wardRecord.Id;
    }

}