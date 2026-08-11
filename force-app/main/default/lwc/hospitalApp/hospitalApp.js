import { LightningElement } from 'lwc';

export default class HospitalApp extends LightningElement {

    currentPage = 'dashboard';

    handleNavigation(event) {
        this.currentPage = event.detail.page;
    }

    get isDashboard() {
        return this.currentPage === 'dashboard';
    }

    get isPatientRegistration() {
        return this.currentPage === 'patient';
    }

    get isAppointment() {
        return this.currentPage === 'appointment';
    }

    get isAdmission() {
        return this.currentPage === 'admission';
    }

    get isDoctor() {
        return this.currentPage === 'doctor';
    }

    get isWard() {
        return this.currentPage === 'ward';
    }

    get isBed() {
        return this.currentPage === 'bed';
    }

    get isTreatment() {
        return this.currentPage === 'treatment';
    }

    get isBilling() {
        return this.currentPage === 'billing';
    }

    get isPatientList() {
        return this.currentPage === 'patientList';
    }
}