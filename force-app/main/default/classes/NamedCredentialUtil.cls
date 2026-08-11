public class NamedCredentialUtil {

    // Paste the External Credential record Id here (from the Setup page URL)
    private static final Id EXTERNAL_CREDENTIAL_ID = '0ptg5000000FuczAAC'; // <-- replace with your actual Id

    public static Boolean hasNamedCredentialAccess(Id userId) {
        List<SetupEntityAccess> access = [
            SELECT Id
            FROM SetupEntityAccess
            WHERE SetupEntityId = :EXTERNAL_CREDENTIAL_ID
            AND SetupEntityType = 'ExternalCredential'
            AND ParentId IN (
                SELECT PermissionSetId
                FROM PermissionSetAssignment
                WHERE AssigneeId = :userId
            )
        ];

        return !access.isEmpty();
    }
}












/*public class NamedCredentialUtil {

    // Put your ACTUAL External Credential's Developer Name here (not the Named Credential's)
    private static final String EXTERNAL_CREDENTIAL_API_NAME = 'My_Test_External_Credential';

    public static Boolean hasNamedCredentialAccess(Id userId) {
        ExternalCredential ec = [
            SELECT Id, DeveloperName
            FROM ExternalCredential
            WHERE DeveloperName = :EXTERNAL_CREDENTIAL_API_NAME
            LIMIT 1
        ];

        List<SetupEntityAccess> access = [
            SELECT Id
            FROM SetupEntityAccess
            WHERE SetupEntityId = :ec.Id
            AND SetupEntityType = 'ExternalCredential'
            AND ParentId IN (
                SELECT PermissionSetId
                FROM PermissionSetAssignment
                WHERE AssigneeId = :userId
            )
        ];

        return !access.isEmpty();
    }
}
*/