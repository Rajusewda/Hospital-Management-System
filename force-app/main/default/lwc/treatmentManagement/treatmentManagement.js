import { LightningElement } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { reduceErrors } from 'c/ldsUtils';
import saveTreatment from '@salesforce/apex/TreatmentController.saveTreatment';

export default class TreatmentManagement extends LightningElement {

    treatment = {};
    isSaving = false;

    statusOptions = [
        { label: 'In Progress', value: 'In Progress' },
        { label: 'Completed', value: 'Completed' }
    ];

    get todayDate() {
        return new Date().toISOString().slice(0, 10);
    }

    handleChange(event) {

        const field = event.target.dataset.field;

        this.treatment = {
            ...this.treatment,
            [field]: event.target.value
        };
    }

    handlePatientSelect(event) {
        this.treatment = { ...this.treatment, Patient__c: event.detail.id, Admission__c: null };
    }

    handleDoctorSelect(event) {
        this.treatment = { ...this.treatment, Doctor__c: event.detail.id };
    }

    handleAdmissionSelect(event) {
        this.treatment = { ...this.treatment, Admission__c: event.detail.id };
    }

    handleReset() {
        this.treatment = {};
        this.resetFormInputs();
    }

    async handleSave() {

        if (!this.isFormValid()) {
            return;
        }

        this.isSaving = true;

        try {
            await saveTreatment({ treatmentRecord: this.treatment });

            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Success',
                    message: 'Treatment saved successfully.',
                    variant: 'success'
                })
            );

            this.treatment = {};
            this.resetFormInputs();
        } catch (error) {
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error Saving Treatment',
                    message: reduceErrors(error),
                    variant: 'error'
                })
            );
        } finally {
            this.isSaving = false;
        }
    }

    isFormValid() {
        let isValid = true;

        this.template
            .querySelectorAll('lightning-input, lightning-combobox, lightning-textarea')
            .forEach((field) => {
                if (!field.reportValidity()) {
                    isValid = false;
                }
            });

        this.template
            .querySelectorAll('c-patient-lookup, c-doctor-lookup, c-admission-lookup')
            .forEach((lookup) => {
                if (!lookup.reportValidity()) {
                    isValid = false;
                }
            });

        return isValid;
    }

    resetFormInputs() {
        this.template
            .querySelectorAll('lightning-input, lightning-combobox, lightning-textarea')
            .forEach((field) => {
                field.value = null;
            });

        this.template
            .querySelectorAll('c-patient-lookup, c-doctor-lookup, c-admission-lookup')
            .forEach((lookup) => {
                lookup.reset();
            });
    }

}
