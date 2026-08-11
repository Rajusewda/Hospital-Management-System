public with sharing class BillingTriggerHandler {
    public static void beforeInsertUpdate(List<Bill__c> bills) {
        for (Bill__c bill : bills) {
            if (String.isBlank(bill.Payment_Status__c)) {
                bill.Payment_Status__c = 'Pending';
            }
            Decimal bedCharges = bill.Bed_Charges__c == null ? 0 : bill.Bed_Charges__c;
            Decimal treatmentCharges = bill.Treatment_Charges__c == null ? 0 : bill.Treatment_Charges__c;
            Decimal medicineCharges = bill.Medicine_Charges__c == null ? 0 : bill.Medicine_Charges__c;
            Decimal otherCharges = bill.Other_Charges__c == null ? 0 : bill.Other_Charges__c;
            Decimal consultationFee = bill.Consultation_Fee__c == null ? 0 : bill.Consultation_Fee__c;
            Decimal roomCharge = bill.Room_Charge__c == null ? 0 : bill.Room_Charge__c;
            Decimal medicineCost = bill.Medicine_Cost__c == null ? 0 : bill.Medicine_Cost__c;

            bill.Total_Amount__c =
                bedCharges +
                treatmentCharges +
                medicineCharges +
                otherCharges +
                consultationFee +
                roomCharge +
                medicineCost;

            // Keep Payment_Status__c and Paid__c consistent regardless of which
            // one the user actually interacted with.
            if (bill.Paid__c == true) {
                bill.Payment_Status__c = 'Paid';
            } else if (bill.Payment_Status__c == 'Paid') {
                bill.Paid__c = true;
            }

        }

    }

}
