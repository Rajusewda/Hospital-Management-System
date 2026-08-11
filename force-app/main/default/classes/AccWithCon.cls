public class AccWithCon {
    public static void question8() {
        // Account id with list of contact
        Map<String, List<Contact>> accIdWithContactMap = new Map<String, List<Contact>>();
        
        List<Contact> conList = [Select id,Name, AccountId From Contact Where AccountId != null];
        if(conList == null){
            return;
        }
        for(Contact con : conList){
            if(!accIdWithContactMap.containsKey(con.AccountId)){
                 accIdWithContactMap.put(con.AccountId, new List<Contact>());
            }
            accIdWithContactMap.get(con.AccountId).add(con);
            
        }
        System.debug('accIdWithContact--' + accIdWithContactMap );
        for(String acc : accIdWithContactMap.keySet()){
            System.debug('acc--' + acc);
            List<Contact> conList2 = accIdWithContactMap.get(acc);
            System.debug('conList2--' + conList2);
            
        }
        
        
        
    }

}