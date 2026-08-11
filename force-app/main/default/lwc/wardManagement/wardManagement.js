import { LightningElement } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { reduceErrors } from 'c/ldsUtils';
import saveWard from '@salesforce/apex/WardController.saveWard';

export default class WardManagement extends LightningElement {

    ward = {};
    isSaving = false;

    wardTypeOptions = [
        { label: 'General', value: 'General' },
        { label: 'ICU', value: 'ICU' },
        { label: 'Emergency', value: 'Emergency' },
        { label: 'Private', value: 'Private' },
        { label: 'Semi Private', value: 'Semi Private' }
    ];

    statusOptions = [
        { label: 'Active', value: 'Active' },
        { label: 'Inactive', value: 'Inactive' }
    ];

    handleChange(event) {

        const field = event.target.dataset.field;

        this.ward = {
            ...this.ward,
            [field]: event.target.value
        };

    }

    handleReset() {
        this.ward = {};
        this.resetFormInputs();
    }

    async handleSave() {

        if (!this.isFormValid()) {
            return;
        }

        this.isSaving = true;

        try {
            await saveWard({ wardRecord: this.ward });

            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Success',
                    message: 'Ward saved successfully.',
                    variant: 'success'
                })
            );

            this.ward = {};
            this.resetFormInputs();
        } catch (error) {
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error Saving Ward',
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
        return isValid;
    }

    resetFormInputs() {
        this.template
            .querySelectorAll('lightning-input, lightning-combobox, lightning-textarea')
            .forEach((field) => {
                field.value = null;
            });
    }

}
