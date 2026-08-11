@RestResource(urlMapping='/AccountBeaconSave/*')
global with sharing class AccountBeaconSave {

    @HttpPost
    global static void saveAccount() {
        RestRequest req = RestContext.request;
        RestResponse res = RestContext.response;

        try {
            String body = req.requestBody.toString();
            Map<String, Object> params = (Map<String, Object>) JSON.deserializeUntyped(body);

            Account acc = new Account();

            String accountId = (String) params.get('accountId');
            if (String.isNotBlank(accountId)) {
                acc.Id = accountId;
            }

            acc.Name = (String) params.get('name');
            acc.Phone = (String) params.get('phone');
            acc.Industry = (String) params.get('industry');

            if (String.isBlank(acc.Name)) {
                acc.Name = 'Untitled Account';
            }

            upsert acc;

            res.statusCode = 200;
            res.responseBody = Blob.valueOf('{"status":"success","id":"' + acc.Id + '"}');
        } catch (Exception e) {
            res.statusCode = 500;
            res.responseBody = Blob.valueOf('{"status":"error","message":"' + e.getMessage() + '"}');
        }
    }
}