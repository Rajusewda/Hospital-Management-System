import { LightningElement } from 'lwc';

import getPatients from '@salesforce/apex/PatientController.getPatients';

const COLUMNS = [
    { label: 'Patient ID', fieldName: 'Patient_ID__c' },
    { label: 'Patient Name', fieldName: 'Name' },
    { label: 'Mobile', fieldName: 'Mobile__c' },
    { label: 'Gender', fieldName: 'Gender__c' },
    { label: 'Status', fieldName: 'Status__c' }
];

export default class PatientList extends LightningElement {
    columns = COLUMNS;
    patients = [];
    searchKey = '';
    isLoading = false;
    connectedCallback() {
        this.loadPatients();
    }
    handleSearch(event) {
        this.searchKey = event.target.value;
        this.loadPatients();
    }
    loadPatients() {
        this.isLoading = true;
        getPatients({ searchKey: this.searchKey })
            .then(result => {
                this.patients = result;
            })
            .catch(error => {
                console.log(error);
            })
            .finally(() => {
                this.isLoading = false;
            });
    }
}