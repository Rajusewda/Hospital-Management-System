public with sharing class BedService {

    public static Id saveBed(Bed__c bedRecord) {

        if (bedRecord == null) {
            throw new AuraHandledException('Bed record cannot be empty.');
        }

        insert bedRecord;

        return bedRecord.Id;
    }

}