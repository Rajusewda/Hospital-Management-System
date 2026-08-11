public class OddEvenLists {
    public static void separateNumbers() {
        // Original list
        List<Integer> numbers = new List<Integer>{1,2,3,4,5,6,7,8,9,10};
        // Even number list
        List<Integer> evenList = new List<Integer>();
        // Odd number list
        List<Integer> oddList = new List<Integer>();
        // Loop through numbers
        for(Integer num : numbers) {
            // Check even or odd
            if(Math.mod(num, 2) == 0) {
                evenList.add(num);
            }
            else {
                oddList.add(num);
            }
        }
        // Print results
        System.debug('Even Numbers: ' + evenList);
        System.debug('Odd Numbers: ' + oddList);
    }
}