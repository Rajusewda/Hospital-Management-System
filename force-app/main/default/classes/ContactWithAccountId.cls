public class ContactWithAccountId {
    Public Static void getContacts(){
        List<Contact> conList = [Select Id, Name, AccountId from Contact where AccountId != null ] ;
  Map <Id,List<Contact>> Mapcon = new Map<Id,List<Contact>>();
for (Contact con : ConList){
    if(conList == null){
        return;
    }
    if (!mapcon.containsKey(con.AccountId)) {
        mapcon.put(con.AccountId, new List<Contact>());
    }
    
    mapcon.get(con.AccountId).add(con);
}
system.debug(mapcon);
for (Id acc : mapcon.keySet()){
    system.debug(acc);
   List<contact> Contactlist = mapcon.get(acc);
    system.debug(Contactlist);
}
    }

}