public with sharing class DoctorController {

    @AuraEnabled(cacheable=true)
    public static List<Doctor__c> getAvailableDoctors(String searchKey) {
        return DoctorSelector.getAvailableDoctorsToday(searchKey);
    }

}
