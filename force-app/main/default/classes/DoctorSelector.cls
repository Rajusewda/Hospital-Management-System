public with sharing class DoctorSelector {

    public static List<Doctor__c> getAvailableDoctorsToday(String searchKey) {

        String term = '%' + String.escapeSingleQuotes(searchKey == null ? '' : searchKey) + '%';

        if (String.isBlank(searchKey)) {
            return [
                SELECT Id, Name, Department__c, Specialization__c, Experience__c
                FROM Doctor__c
                WHERE Available_Today__c = true
                ORDER BY Name
                LIMIT 20
            ];
        }

        return [
            SELECT Id, Name, Department__c, Specialization__c, Experience__c
            FROM Doctor__c
            WHERE Available_Today__c = true
            AND Name LIKE :term
            ORDER BY Name
            LIMIT 20
        ];
    }

    public static Doctor__c getDoctorById(Id doctorId) {
        return [
            SELECT Id, Name, Department__c, Specialization__c, Experience__c, Mobile__c, Email__c
            FROM Doctor__c
            WHERE Id = :doctorId
            LIMIT 1
        ];
    }

}
