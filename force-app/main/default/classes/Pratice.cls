public class Pratice {
    public static void RemoveElement(){
        List<integer> NewList = new List<integer>{1,2,3,4,5,6,7,78,100};
        NewList.Remove(5);
        
        system.debug(NewList);
        
        integer IR = NewList.indexof(5);  
        if (IR != -1){
            NewList.remove(IR);
        }
        system.debug(NewList);
    }
    public static void RemoveDuplicateValues() {
        List<integer> List1 = new List<integer>{1,2,3,4,5,6,7,8,9,10};
            List<integer> List2 = new List<integer>{1,2,3,4,5,10,11,12,13,14,15};
                List<integer> List3 = new List<integer>();
        /*for(integer num : List1){
            if(list2.contains(num)){
                list3.add(num);
            }
        }
*/
        List3.addALL(List1);
        List3.addALL(List2);
        system.debug(List3);
    }
    // Create a Set of strings, add values including a duplicate, and check if a value exists.
    public static void SetTest() {
        set<string> set1 = new set<string>{'user','application','operation','time','status','size'};
            system.debug(set1);
        set1.add('size');
        set1.add('line');
        system.debug(set1);
        
    }

}