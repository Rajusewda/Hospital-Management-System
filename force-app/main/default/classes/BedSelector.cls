public with sharing class BedSelector {

    public static Bed__c getBedById(Id bedId) {
        return [SELECT Id, Name, Ward__c, Bed_Type__c,Status__c, Floor__c, Charges_Per_Day__c,  Description__c FROM Bed__c WHERE Id = :bedId LIMIT 1];
    }

    public static List<Bed__c> getAvailableBeds(Id wardId, String searchKey) {

        String term = '%' + String.escapeSingleQuotes(searchKey == null ? '' : searchKey) + '%';

        if (wardId != null) {
            return [
                SELECT Id, Name, Ward__c, Bed_Type__c, Status__c, Floor__c, Charges_Per_Day__c
                FROM Bed__c
                WHERE Status__c = 'Available'
                AND Ward__c = :wardId
                ORDER BY Name
                LIMIT 20
            ];
        }

        if (String.isBlank(searchKey)) {
            return [
                SELECT Id, Name, Ward__c, Bed_Type__c, Status__c, Floor__c, Charges_Per_Day__c
                FROM Bed__c
                WHERE Status__c = 'Available'
                ORDER BY Name
                LIMIT 20
            ];
        }

        return [
            SELECT Id, Name, Ward__c, Bed_Type__c, Status__c, Floor__c, Charges_Per_Day__c
            FROM Bed__c
            WHERE Status__c = 'Available'
            AND Name LIKE :term
            ORDER BY Name
            LIMIT 20
        ];
    }

}
