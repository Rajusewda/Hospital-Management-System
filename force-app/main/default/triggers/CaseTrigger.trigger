trigger CaseTrigger on Case (before insert) {
    for(Case cs : Trigger.new){
        if(String.isBlank(cs.description)){
            cs.description = 'Test Description';
        }
        
    }
}