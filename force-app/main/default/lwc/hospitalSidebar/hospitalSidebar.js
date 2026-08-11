import { LightningElement } from 'lwc';

export default class HospitalSidebar extends LightningElement {
    selectedPage = 'dashboard';
    navigate(event) {
        this.selectedPage = event.currentTarget.dataset.page;
        this.dispatchEvent(
            new CustomEvent('navigate', {
                detail: {
                    page: this.selectedPage
                }
            })
        );
    }
    get dashboardClass() {
        return this.getClass('dashboard');
    }
    get patientClass() {
        return this.getClass('patient');
    }
    get appointmentClass() {
        return this.getClass('appointment');
    }
    get admissionClass() {
        return this.getClass('admission');
    }
    get doctorClass() {
        return this.getClass('doctor');
    }
    get wardClass() {
        return this.getClass('ward');
    }
    get bedClass() {
        return this.getClass('bed');
    }
    get treatmentClass() {
        return this.getClass('treatment');
    }
    get billingClass() {
        return this.getClass('billing');
    }
    getClass(page) {
        return this.selectedPage === page
            ? 'menu-item active'
            : 'menu-item';
    }
}
