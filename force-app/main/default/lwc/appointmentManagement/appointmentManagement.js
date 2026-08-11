import { LightningElement } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { reduceErrors } from 'c/ldsUtils';
import bookAppointment from '@salesforce/apex/AppointmentController.bookAppointment';

export default class AppointmentManagement extends LightningElement {

    appointment = {};
    isSaving = false;

    visitTypeOptions = [
        { label: 'New', value: 'New' },
        { label: 'Follow Up', value: 'Follow Up' }
    ];

    statusOptions = [
        { label: 'Scheduled', value: 'Scheduled' },
        { label: 'Completed', value: 'Completed' },
        { label: 'Cancelled', value: 'Cancelled' }
    ];

    get todayDate() {
        return new Date().toISOString().slice(0, 10);
    }

    handleChange(event) {

        const field = event.target.dataset.field;

        this.appointment = {
            ...this.appointment,
            [field]: event.target.value
        };

    }

    handlePatientSelect(event) {
        this.appointment = { ...this.appointment, Patient__c: event.detail.id };
    }

    handleDoctorSelect(event) {
        this.appointment = { ...this.appointment, Doctor__c: event.detail.id };
    }

    handleReset() {
        this.appointment = {};
        this.resetFormInputs();
    }

    async handleSave() {

        if (!this.isFormValid()) {
            return;
        }

        this.isSaving = true;

        try {
            await bookAppointment({ appointmentRecord: this.appointment });

            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Success',
                    message: 'Appointment booked successfully.',
                    variant: 'success'
                })
            );

            this.appointment = {};
            this.resetFormInputs();
        } catch (error) {
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error Booking Appointment',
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
            .querySelectorAll('c-patient-lookup, c-doctor-lookup')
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
            .querySelectorAll('c-patient-lookup, c-doctor-lookup')
            .forEach((lookup) => {
                lookup.reset();
            });
    }

}
