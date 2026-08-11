public class TaskTriggerHandler {
    public static void PreventTaskDetetions(List<Task>TaskList){
        Profile P = [select Name from profile where ID = :UserInfo.getProfileId()];
        if(P.Name != 'Systam Administrator'){
            for(Task t : TaskList){
                t.addError('Only System Adminitrator can delete task records');
            }
        }        
    }
}