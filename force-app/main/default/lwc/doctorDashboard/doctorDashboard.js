import { LightningElement } from 'lwc';
import { NavigationMixin } from 'lightning/navigation';
import getMetrics from '@salesforce/apex/HospitalDashboardController.getMetrics';

export default class DoctorDashboard extends NavigationMixin(LightningElement) {

    isLoading = true;
    hasError = false;

    todayAppointments = 0;
    activePatients = 0;
    admittedPatients = 0;
    pendingTreatments = 0;

    connectedCallback() {
        this.loadMetrics();
    }

    async loadMetrics() {
        this.isLoading = true;
        this.hasError = false;

        try {
            const metrics = await getMetrics();
            this.todayAppointments = metrics.todaysAppointments;
            this.activePatients = metrics.activePatients;
            this.admittedPatients = metrics.currentAdmissions;
            this.pendingTreatments = metrics.pendingTreatments;
        } catch {
            this.hasError = true;
        } finally {
            this.isLoading = false;
        }
    }

    openAppointments() {
        // No custom list view exists for Appointment__c yet, so open the
        // standard Salesforce list view where existing records actually live.
        this[NavigationMixin.Navigate]({
            type: 'standard__objectPage',
            attributes: {
                objectApiName: 'Appointment__c',
                actionName: 'list'
            }
        });
    }

    openTreatments() {
        this[NavigationMixin.Navigate]({
            type: 'standard__objectPage',
            attributes: {
                objectApiName: 'Treatment__c',
                actionName: 'list'
            }
        });
    }

    openPatients() {
        this.dispatchEvent(
            new CustomEvent('navigate', {
                detail: { page: 'patientList' },
                bubbles: true,
                composed: true
            })
        );
    }

}
