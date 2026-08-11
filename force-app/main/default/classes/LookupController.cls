public with sharing class LookupController {

    public class LookupResult {
        @AuraEnabled public Id recordId;
        @AuraEnabled public String title;
        @AuraEnabled public String subtitle;

        public LookupResult(Id recordId, String title, String subtitle) {
            this.recordId = recordId;
            this.title = title;
            this.subtitle = subtitle;
        }
    }

    @AuraEnabled(cacheable=true)
    public static List<LookupResult> searchRecords(
        String objectApiName,
        String searchField,
        String secondaryField,
        String searchKey
    ) {

        List<LookupResult> results = new List<LookupResult>();

        if(String.isBlank(objectApiName))
            return results;

        if(String.isBlank(searchField))
            searchField = 'Name';

        if(String.isBlank(searchKey))
            searchKey = '';

        String soql =
            'SELECT Id,' +
            searchField;

        if(!String.isBlank(secondaryField)){
            soql += ',' + secondaryField;
        }

        soql +=
            ' FROM ' + objectApiName +
            ' WHERE ' + searchField +
            ' LIKE \'%' + String.escapeSingleQuotes(searchKey) + '%\'';

        if(!String.isBlank(secondaryField)){
            soql +=
            ' OR ' + secondaryField +
            ' LIKE \'%' + String.escapeSingleQuotes(searchKey) + '%\'';
        }

        soql +=
            ' ORDER BY ' + searchField +
            ' LIMIT 10';

        List<SObject> records = Database.query(soql);

        for(SObject record : records){

            String title =
                String.valueOf(record.get(searchField));

            String subtitle='';

            if(!String.isBlank(secondaryField)){
                subtitle =
                    String.valueOf(record.get(secondaryField));
            }

            results.add(
                new LookupResult(
                    (Id)record.get('Id'),
                    title,
                    subtitle
                )
            );
        }

        return results;
    }

}