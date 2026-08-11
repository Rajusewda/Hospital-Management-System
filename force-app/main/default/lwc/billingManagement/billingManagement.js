import { LightningElement } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { reduceErrors } from 'c/ldsUtils';
import saveBill from '@salesforce/apex/BillingController.saveBill';

export default class BillingManagement extends LightningElement {

    bill = {};
    isSaving = false;

    paymentStatusOptions = [
        { label: 'Pending', value: 'Pending' },
        { label: 'Paid', value: 'Paid' },
        { label: 'Partially Paid', value: 'Partially Paid' }
    ];

    get todayDate() {
        return new Date().toISOString().slice(0, 10);
    }

    handleChange(event) {

        const field = event.target.dataset.field;

        this.bill = {
            ...this.bill,
            [field]: event.target.value
        };

    }

    handleCheckboxChange(event) {

        const field = event.target.dataset.field;

        this.bill = {
            ...this.bill,
            [field]: event.target.checked
        };

    }

    handlePatientSelect(event) {
        // Changing patient invalidates any previously chosen admission -
        // admissionLookup also clears its own selection when patientId
        // changes, so keep the record in sync too.
        this.bill = { ...this.bill, Patient__c: event.detail.id, Admission__c: null };
    }

    handleAdmissionSelect(event) {
        this.bill = { ...this.bill, Admission__c: event.detail.id };
    }

    handleReset() {
        this.bill = {};
        this.resetFormInputs();
    }

    async handleSave() {

        if (!this.isFormValid()) {
            return;
        }

        this.isSaving = true;

        try {
            await saveBill({ billRecord: this.bill });

            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Success',
                    message: 'Bill generated successfully.',
                    variant: 'success'
                })
            );

            this.bill = {};
            this.resetFormInputs();
        } catch (error) {
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error Generating Bill',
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
            .querySelectorAll('c-patient-lookup, c-admission-lookup')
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
                if (field.type === 'checkbox') {
                    field.checked = false;
                } else {
                    field.value = null;
                }
            });

        this.template
            .querySelectorAll('c-patient-lookup, c-admission-lookup')
            .forEach((lookup) => {
                lookup.reset();
            });
    }

}
