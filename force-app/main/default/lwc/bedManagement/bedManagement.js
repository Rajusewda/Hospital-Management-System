import { LightningElement } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { reduceErrors } from 'c/ldsUtils';
import saveBed from '@salesforce/apex/BedController.saveBed';

export default class BedManagement extends LightningElement {

    bed = {};
    isSaving = false;

    bedTypeOptions = [
        { label: 'General', value: 'General' },
        { label: 'ICU', value: 'ICU' },
        { label: 'Private', value: 'Private' },
        { label: 'Semi Private', value: 'Semi Private' }
    ];

    statusOptions = [
        { label: 'Available', value: 'Available' },
        { label: 'Occupied', value: 'Occupied' },
        { label: 'Reserved', value: 'Reserved' },
        { label: 'Maintenance', value: 'Maintenance' }
    ];

    handleChange(event) {

        const field = event.target.dataset.field;

        this.bed = {
            ...this.bed,
            [field]: event.target.value
        };
    }

    handleWardSelect(event) {
        this.bed = { ...this.bed, Ward__c: event.detail.id };
    }

    handleReset() {
        this.bed = {};
        this.resetFormInputs();
    }

    async handleSave() {

        if (!this.isFormValid()) {
            return;
        }

        this.isSaving = true;

        try {
            await saveBed({ bedRecord: this.bed });

            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Success',
                    message: 'Bed saved successfully.',
                    variant: 'success'
                })
            );

            this.bed = {};
            this.resetFormInputs();
        } catch (error) {
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error Saving Bed',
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
            .querySelectorAll('c-ward-lookup')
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
            .querySelectorAll('c-ward-lookup')
            .forEach((lookup) => {
                lookup.reset();
            });
    }

}
