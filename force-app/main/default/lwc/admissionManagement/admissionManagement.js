import { LightningElement } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { reduceErrors } from 'c/ldsUtils';
import admitPatient from '@salesforce/apex/AdmissionController.admitPatient';

export default class AdmissionManagement extends LightningElement {

    admission = {};
    isSaving = false;

    get todayDate() {
        return new Date().toISOString().slice(0, 10);
    }

    get minDischargeDate() {
        return this.admission.Admission_Date__c || this.todayDate;
    }

    handleChange(event) {

        const field = event.target.dataset.field;

        this.admission = {
            ...this.admission,
            [field]: event.target.value
        };

    }

    handlePatientSelect(event) {
        this.admission = { ...this.admission, Patient__c: event.detail.id };
    }

    handleDoctorSelect(event) {
        this.admission = { ...this.admission, Doctor__c: event.detail.id };
    }

    handleWardSelect(event) {
        // Changing ward invalidates any previously chosen bed - the bedLookup
        // component clears its own selection when wardId changes, so just
        // make sure the record doesn't keep a stale Bed__c value.
        this.admission = { ...this.admission, Ward__c: event.detail.id, Bed__c: null };
    }

    handleBedSelect(event) {
        this.admission = { ...this.admission, Bed__c: event.detail.id };
    }

    handleReset() {
        this.admission = {};
        this.resetFormInputs();
    }

    async handleSave() {

        if (!this.isFormValid()) {
            return;
        }

        this.isSaving = true;

        try {
            await admitPatient({ admissionRecord: this.admission });

            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Success',
                    message: 'Patient admitted successfully.',
                    variant: 'success'
                })
            );

            this.admission = {};
            this.resetFormInputs();
        } catch (error) {
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error Admitting Patient',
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
            .querySelectorAll('c-patient-lookup, c-doctor-lookup, c-ward-lookup, c-bed-lookup')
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

        // Reset ward before bed - bedLookup also auto-resets when its wardId
        // input changes, but this covers the case where wardId doesn't change
        // (e.g. it was never set) and the bed still needs clearing.
        this.template
            .querySelectorAll('c-patient-lookup, c-doctor-lookup, c-ward-lookup, c-bed-lookup')
            .forEach((lookup) => {
                lookup.reset();
            });
    }

}
