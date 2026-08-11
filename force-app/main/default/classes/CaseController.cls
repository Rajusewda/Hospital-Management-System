public class CaseController {
    public static void caseCreate(){    
        Case cs = [Select Id from Case Where IsDeleted = true LIMIT 1 ALL ROWS];
        Undelete cs; 
    }
}