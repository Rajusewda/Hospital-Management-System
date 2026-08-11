import { LightningElement } from 'lwc';

export default class PatientDetails extends LightningElement {

    patient = {

        Patient_ID__c: 'PAT-00001',

        Name: 'Raju Sewda',

        DOB__c: '2002-01-06',

        Age__c: 24,

        Gender__c: 'Male',

        Blood_Group__c: 'B+',

        Status__c: 'Active',

        Mobile__c: '9876543210',

        Emergency_Contact__c: '9876543211',

        Email__c: 'raju@gmail.com',

        Address__c: 'Jaipur, Rajasthan'

    };

}