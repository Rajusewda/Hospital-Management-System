public with sharing class Jobapplicationscontroller {
    @AuraEnabled
    public static String insertRecord(jobappWrapper data) {
        try {
            Quokka__JobApplication__c jobRecord = new Quokka__JobApplication__c();
            // Personal Information
            jobRecord.Quokka__FirstName__c = data.firstName;
            jobRecord.Quokka__LastName__c = data.lastName;
            jobRecord.Quokka__Email__c = data.email;
            jobRecord.Quokka__Phone__c = data.mobile;
            jobRecord.DOB__c = data.dob;
            jobRecord.Quokka__Gender__c = data.gender;
            jobRecord.Current_Location__c = data.address;

            // Professional Information
            jobRecord.Current_Company__c = data.company;
            jobRecord.Current_Designation__c = data.designation;
            jobRecord.Total_Experience__c = data.totalExperience;
            jobRecord.Relevant_Experience__c = data.relevantExperience;
            jobRecord.Primary_Skills__c = data.skills;

            // Education
            jobRecord.Qualification__c = data.qualification;
            jobRecord.College_University__c = data.college;
            jobRecord.Passing_Year__c = data.passingYear;
            jobRecord.Percentage_CGPA__c = data.percentage;

            // Salary Information
            jobRecord.Current_CTC__c = data.currentCTC;
            jobRecord.Expected_CTC__c = data.expectedCTC;
            jobRecord.Notice_Period__c = data.noticePeriod;

            // Interview
            jobRecord.Quokka__JobOffer__c = data.position;
            jobRecord.InterviewMode__c = data.interviewMode;
            jobRecord.InterviewDateTime__c = data.interviewDateTime;
            jobRecord.Interviewer_Feedback__c = data.feedback;

            insert jobRecord;
            return 'Job Application Submitted Successfully';
        }
        catch(Exception e){
            throw new AuraHandledException(e.getMessage());
        }
    }

    public class jobappWrapper{
        // Personal
        @AuraEnabled public String firstName;
        @AuraEnabled public String lastName;
        @AuraEnabled public String email;
        @AuraEnabled public String mobile;
        @AuraEnabled public Date dob;
        @AuraEnabled public String gender;
        @AuraEnabled public String address;

        // Professional
        @AuraEnabled public String company;
        @AuraEnabled public String designation;
        @AuraEnabled public Decimal totalExperience;
        @AuraEnabled public Decimal relevantExperience;
        @AuraEnabled public String skills;

        // Education
        @AuraEnabled public String qualification;
        @AuraEnabled public String college;
        @AuraEnabled public Decimal passingYear;
        @AuraEnabled public Decimal percentage;

        // Salary
        @AuraEnabled public Decimal currentCTC;
        @AuraEnabled public Decimal expectedCTC;
        @AuraEnabled public Decimal noticePeriod;

        // Interview
        @AuraEnabled public String position;          // Job Offer Id
        @AuraEnabled public String interviewMode;
        @AuraEnabled public Datetime interviewDateTime;
        @AuraEnabled public String feedback;
    }
}