import { LightningElement } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { reduceErrors } from 'c/ldsUtils';
import registerPatient from '@salesforce/apex/PatientController.registerPatient';

export default class PatientRegistration extends LightningElement {

    patient = {};
    isSaving = false;

    get todayDate() {
        return new Date().toISOString().slice(0, 10);
    }

    genderOptions = [
        { label: 'Male', value: 'Male' },
        { label: 'Female', value: 'Female' },
        { label: 'Other', value: 'Other' }
    ];

    bloodOptions = [
        { label: 'A+', value: 'A+' },
        { label: 'A-', value: 'A-' },
        { label: 'B+', value: 'B+' },
        { label: 'B-', value: 'B-' },
        { label: 'AB+', value: 'AB+' },
        { label: 'AB-', value: 'AB-' },
        { label: 'O+', value: 'O+' },
        { label: 'O-', value: 'O-' }
    ];

    statusOptions = [
        { label: 'Active', value: 'Active' },
        { label: 'Inactive', value: 'Inactive' }
    ];

    handleChange(event) {
        const field = event.target.dataset.field;

        this.patient = {
            ...this.patient,
            [field]: event.target.value
        };
    }

    handleReset() {
        this.patient = {};
        this.resetFormInputs();
    }

    async handleSave() {

        if (!this.isFormValid()) {
            return;
        }

        this.isSaving = true;

        try {
            await registerPatient({ patientRecord: this.patient });

            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Success',
                    message: 'Patient registered successfully.',
                    variant: 'success'
                })
            );

            this.patient = {};
            this.resetFormInputs();
        } catch (error) {
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error Registering Patient',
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
