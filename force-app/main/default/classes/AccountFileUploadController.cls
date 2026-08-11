public with sharing class AccountFileUploadController {

    @AuraEnabled
    public static void createAccountWithFile(
        String accountName,
        String fileName,
        String base64Data
    ) {

        // Create Account
        Account acc = new Account(Name = accountName);
        insert acc;

        // Upload File
        ContentVersion cv = new ContentVersion();
        cv.Title = fileName;
        cv.PathOnClient = fileName;
        cv.VersionData = EncodingUtil.base64Decode(base64Data);

        insert cv;

        // Get ContentDocument Id
        Id documentId = [
            SELECT ContentDocumentId
            FROM ContentVersion
            WHERE Id = :cv.Id
        ].ContentDocumentId;

        // Link File with Account
        ContentDocumentLink link = new ContentDocumentLink(
            LinkedEntityId = acc.Id,
            ContentDocumentId = documentId,
            ShareType = 'V',
            Visibility = 'AllUsers'
        );

        insert link;
    }
}