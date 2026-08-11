public class PermissionUtil {
    public static Boolean hasNamedCredentialAccess() {
        Boolean hasAccess = false; // Assume the user does not have access 
        /*
        List<PermissionSetAssignment> PermissionSetAssignmentList = [SELECT Id FROM PermissionSetAssignment WHERE AssigneeId = :UserInfo.getUserId()
            AND PermissionSet.Name = 'Named_Credential_Access'LIMIT 1];
        if(PermissionSetAssignmentList.size() > 0){
            hasAccess = true;
        }
		
        */
        
        List<NamedCredential> namedCredentialList = [Select Id from NamedCredential Where DeveloperName = 'My_API' LIMIT 1];
        if(namedCredentialList.size() > 0) {
            hasAccess = true;
        }
        
        system.debug('Has Access: '+hasAccess);
        return hasAccess;
    }
}