public with sharing class HospitalDashboardController {

    public class HospitalMetrics {
        @AuraEnabled public Integer totalPatients;
        @AuraEnabled public Integer activePatients;
        @AuraEnabled public Integer totalDoctors;
        @AuraEnabled public Integer todaysAppointments;
        @AuraEnabled public Integer currentAdmissions;
        @AuraEnabled public Integer availableBeds;
        @AuraEnabled public Integer icuOccupied;
        @AuraEnabled public Integer pendingBills;
        @AuraEnabled public Integer pendingTreatments;
        @AuraEnabled public Decimal revenueToday;
    }

    @AuraEnabled
    public static HospitalMetrics getMetrics() {

        HospitalMetrics metrics = new HospitalMetrics();

        metrics.totalPatients = [SELECT COUNT() FROM Patient__c];
        metrics.activePatients = [SELECT COUNT() FROM Patient__c WHERE Status__c = 'Active'];
        metrics.totalDoctors = [SELECT COUNT() FROM Doctor__c];

        metrics.todaysAppointments = [
            SELECT COUNT() FROM Appointment__c
            WHERE Appointment_Date__c = TODAY
            AND Status__c != 'Cancelled'
        ];

        metrics.currentAdmissions = [
            SELECT COUNT() FROM Admission__c
            WHERE Discharge_Date__c = null
        ];

        metrics.availableBeds = [
            SELECT COUNT() FROM Bed__c
            WHERE Status__c = 'Available'
        ];

        metrics.icuOccupied = [
            SELECT COUNT() FROM Bed__c
            WHERE Bed_Type__c = 'ICU'
            AND Status__c = 'Occupied'
        ];

        metrics.pendingBills = [
            SELECT COUNT() FROM Bill__c
            WHERE Payment_Status__c = 'Pending'
        ];

        metrics.pendingTreatments = [
            SELECT COUNT() FROM Treatment__c
            WHERE Status__c = 'In Progress'
        ];

        AggregateResult revenueResult = [
            SELECT SUM(Total_Amount__c) total
            FROM Bill__c
            WHERE Bill_Date__c = TODAY
        ];
        Object revenueTotal = revenueResult.get('total');
        metrics.revenueToday = revenueTotal == null ? 0 : (Decimal) revenueTotal;

        return metrics;
    }

}
