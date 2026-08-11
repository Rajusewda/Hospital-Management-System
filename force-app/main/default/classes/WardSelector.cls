public with sharing class WardSelector {

    public static List<Ward__c> getActiveWards(String searchKey) {

        String term = '%' + String.escapeSingleQuotes(searchKey == null ? '' : searchKey) + '%';

        if (String.isBlank(searchKey)) {
            return [
                SELECT Id, Name, Ward_Code__c, Ward_Type__c, Floor__c, Capacity__c, Status__c
                FROM Ward__c
                WHERE Status__c = 'Active'
                ORDER BY Name
                LIMIT 20
            ];
        }

        return [
            SELECT Id, Name, Ward_Code__c, Ward_Type__c, Floor__c, Capacity__c, Status__c
            FROM Ward__c
            WHERE Status__c = 'Active'
            AND (Name LIKE :term OR Ward_Code__c LIKE :term)
            ORDER BY Name
            LIMIT 20
        ];
    }

    public static Ward__c getWardById(Id wardId) {
        return [
            SELECT Id, Name, Ward_Code__c, Ward_Type__c, Floor__c, Capacity__c, Status__c, Description__c
            FROM Ward__c
            WHERE Id = :wardId
            LIMIT 1
        ];
    }

}
