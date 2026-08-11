import { LightningElement } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import getMetrics from '@salesforce/apex/HospitalDashboardController.getMetrics';

export default class HospitalHeader extends LightningElement {

    userName = 'Administrator';

    today = new Date().toLocaleDateString('en-IN', {
        weekday: 'long',
        day: 'numeric',
        month: 'long',
        year: 'numeric'
    });

    showNotifications = false;
    isLoadingNotifications = false;
    notifications = [];
    hasLoadedOnce = false;

    get hasNotifications() {
        return this.notifications.length > 0;
    }

    async handleBellClick() {
        this.showNotifications = !this.showNotifications;

        if (this.showNotifications && !this.hasLoadedOnce) {
            this.isLoadingNotifications = true;
            try {
                const metrics = await getMetrics();
                this.notifications = this.buildNotifications(metrics);
            } catch {
                this.notifications = [];
            } finally {
                this.isLoadingNotifications = false;
                this.hasLoadedOnce = true;
            }
        }
    }

    buildNotifications(metrics) {
        const items = [];

        if (metrics.pendingBills > 0) {
            items.push({
                key: 'bills',
                text: `${metrics.pendingBills} bill${metrics.pendingBills === 1 ? '' : 's'} pending payment`,
                icon: 'utility:moneybag'
            });
        }

        if (metrics.todaysAppointments > 0) {
            items.push({
                key: 'appointments',
                text: `${metrics.todaysAppointments} appointment${metrics.todaysAppointments === 1 ? '' : 's'} scheduled today`,
                icon: 'utility:event'
            });
        }

        if (metrics.icuOccupied > 0) {
            items.push({
                key: 'icu',
                text: `${metrics.icuOccupied} ICU bed${metrics.icuOccupied === 1 ? '' : 's'} currently occupied`,
                icon: 'utility:warning'
            });
        }

        if (metrics.pendingTreatments > 0) {
            items.push({
                key: 'treatments',
                text: `${metrics.pendingTreatments} treatment${metrics.pendingTreatments === 1 ? '' : 's'} in progress`,
                icon: 'utility:health'
            });
        }

        return items;
    }

    handleSettingsClick() {
        this.dispatchEvent(
            new ShowToastEvent({
                title: 'Settings',
                message: 'A dedicated settings panel is coming soon.',
                variant: 'info'
            })
        );
    }

}
