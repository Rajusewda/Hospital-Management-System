import { LightningElement } from 'lwc';
import { NavigationMixin } from 'lightning/navigation';
import getMetrics from '@salesforce/apex/HospitalDashboardController.getMetrics';

const CURRENCY_FORMATTER = new Intl.NumberFormat('en-IN', {
    style: 'currency',
    currency: 'INR',
    maximumFractionDigits: 0
});

export default class HospitalDashboard extends NavigationMixin(LightningElement) {

    isLoading = true;
    hasError = false;
    lastUpdated;

    cards = [];

    connectedCallback() {
        this.loadMetrics();
    }

    async loadMetrics() {
        this.isLoading = true;
        this.hasError = false;

        try {
            const metrics = await getMetrics();
            this.cards = this.buildCards(metrics);
            this.lastUpdated = new Date().toLocaleTimeString('en-IN', {
                hour: '2-digit',
                minute: '2-digit'
            });
        } catch {
            this.hasError = true;
        } finally {
            this.isLoading = false;
        }
    }

    buildCards(metrics) {
        return [
            {
                key: 'patients',
                label: 'Total Patients',
                value: metrics.totalPatients,
                icon: 'utility:contact',
                accent: 'accent-blue',
                page: 'patientList'
            },
            {
                key: 'doctors',
                label: 'Doctors',
                value: metrics.totalDoctors,
                icon: 'utility:groups',
                accent: 'accent-emerald',
                objectApiName: 'Doctor__c'
            },
            {
                key: 'appointments',
                label: "Today's Appointments",
                value: metrics.todaysAppointments,
                icon: 'utility:event',
                accent: 'accent-amber',
                objectApiName: 'Appointment__c'
            },
            {
                key: 'admissions',
                label: 'Current Admissions',
                value: metrics.currentAdmissions,
                icon: 'utility:add',
                accent: 'accent-rose',
                objectApiName: 'Admission__c'
            },
            {
                key: 'beds',
                label: 'Available Beds',
                value: metrics.availableBeds,
                icon: 'utility:apps',
                accent: 'accent-violet',
                objectApiName: 'Bed__c'
            },
            {
                key: 'icu',
                label: 'ICU Occupied',
                value: metrics.icuOccupied,
                icon: 'utility:checkin',
                accent: 'accent-teal',
                objectApiName: 'Bed__c'
            },
            {
                key: 'bills',
                label: 'Pending Bills',
                value: metrics.pendingBills,
                icon: 'utility:moneybag',
                accent: 'accent-gold',
                objectApiName: 'Bill__c'
            },
            {
                key: 'revenue',
                label: 'Revenue Today',
                value: CURRENCY_FORMATTER.format(metrics.revenueToday || 0),
                icon: 'utility:currency',
                accent: 'accent-dark',
                objectApiName: 'Bill__c'
            }
        ];
    }

    handleCardClick(event) {
        const { page, objectApiName } = event.currentTarget.dataset;

        if (page) {
            this.dispatchEvent(
                new CustomEvent('navigate', {
                    detail: { page },
                    bubbles: true,
                    composed: true
                })
            );
            return;
        }

        // No custom list view exists for this object yet, so open the
        // standard Salesforce list view where the real records live.
        this[NavigationMixin.Navigate]({
            type: 'standard__objectPage',
            attributes: {
                objectApiName,
                actionName: 'list'
            }
        });
    }

}
