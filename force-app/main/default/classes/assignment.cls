public class assignment {

public static void question1() {
    String studentName;
    studentName = 'Raju';
    system.debug(studentName);

    Integer rollnum;
    rollnum = 20;
    system.debug(rollnum);

    Decimal fee;
    fee = 20000.0;
    system.debug(fee);

    Boolean isPresent = true;
    system.debug(isPresent);

    Date DOB = Date.newInstance(2026,05,21);
    system.debug(DOB);
}
    
public static void question2() {

    List<String> accountdetails = new List<String>();

    accountdetails.add('Dhruv');
    accountdetails.add('Raju');
    accountdetails.add('Ayush');
    
    for(String acc : accountdetails){

        system.debug(acc);
    }
    
}
    
public static void question3() {

    Set<String> duplicatevalue = new Set<String>();

    duplicatevalue.add('Raju');
    duplicatevalue.add('Aayush');
    duplicatevalue.add('Dhurv');
    duplicatevalue.add('Raju');

    system.debug(duplicatevalue);
}
    
public static void question4() {

    Account acc1 = new Account(Id = '001000000000001AAA', Name = 'Raju');

    Account acc2 = new Account(Id = '001000000000002AAA', Name = 'dhruv');

    Account acc3 = new Account(Id = '001000000000003AAA', Name = 'Aayush');
                    
    Map<Id,Account> accountnames = new Map<Id, Account>();
        
    accountnames.put(acc1.Id,acc1);

    accountnames.put(acc2.Id,acc2);

    accountnames.put(acc3.Id,acc3);        
        
    for(Account acc : accountnames.values()){

        system.debug('Account:'  + acc.Id);
    }
        
}
    
public static void question5() {

    List<Integer> numbers = new List<Integer>{2, 2, 3,4};

    for(Integer i = 0; i < numbers.size(); i++) {

        if(Math.mod(numbers[i],2) == 0){

            system.debug('Index :' +  i  + ' even :' + numbers[i]);
        }

        else{

            system.debug('Index :' +  i  + ' odd :' + numbers[i]);
        }
    }

}
    
public static void question6(){      

    List<Account> accList = [

        SELECT Id, Name
        FROM Account
        LIMIT 2
    ];

    Map<Id, Account> mapacc = new Map<Id,Account>(accList);

    system.debug(mapacc);     
}
    
public static void question7() {

    AggregateResult[] result = [

        SELECT AccountId, COUNT(Id) totalContacts
        FROM Contact
        WHERE AccountId != null
        GROUP BY AccountId
    ];

    for(AggregateResult ar : result){

        System.debug('Account Id : ' + ar.get('AccountId'));

        System.debug('Total Contacts : ' + ar.get('totalContacts'));
    }
}

}