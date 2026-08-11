public class EvenNumList {
    public static void listofinteger(){
    List<Integer> AllNumbers = new List<Integer>{1,2,3,4,5,6,7,8,9,10};
        List<Integer> EvenNum = new List<Integer>();
        AllNumbers.Remove(1);
            for( Integer num : AllNumbers ) {
                if (Math.mod(num , 2) == 0){
                    EvenNum.add(num);
                }
            }
        system.debug(EvenNum);
        //AllNumbers.Remove(1);
        system.debug(AllNumbers);
    }
}