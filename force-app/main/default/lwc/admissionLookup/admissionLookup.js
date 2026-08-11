import { LightningElement, api } from 'lwc';
import getAdmissionsByPatient from '@salesforce/apex/AdmissionController.getAdmissionsByPatient';

export default class AdmissionLookup extends LightningElement {

    @api label = 'Admission';
    @api required = false;

    displayValue = '';
    results = [];
    showResults = false;
    hasSearched = false;

    _value;
    _patientId;

    @api
    get value() {
        return this._value;
    }
    set value(val) {
        this._value = val;
        if (!val) {
            this.displayValue = '';
        }
    }

    // Parent sets this once a patient is chosen. Changing patient clears
    // any previously selected admission, since it belonged to the old patient.
    @api
    get patientId() {
        return this._patientId;
    }
    set patientId(val) {
        const changed = val !== this._patientId;
        this._patientId = val;
        if (changed) {
            this.reset();
            this.results = [];
            this.hasSearched = false;
            if (val) {
                this.search();
            }
        }
    }

    get noResults() {
        return this.hasSearched && this.results.length === 0;
    }

    get isDisabled() {
        return !this._patientId;
    }

    get placeholder() {
        return this._patientId
            ? "Select from this patient's admissions..."
            : 'Select a patient first...';
    }

    async search() {
        if (!this._patientId) {
            this.results = [];
            this.showResults = false;
            return;
        }

        try {
            const records = await getAdmissionsByPatient({ patientId: this._patientId });
            this.results = records.map((record) => ({
                Id: record.Id,
                displayLabel: [
                    record.Name,
                    record.Admission_Date__c,
                    record.Discharge_Date__c ? 'Discharged' : 'Currently Admitted'
                ].filter(Boolean).join(' — ')
            }));
        } catch {
            this.results = [];
        }
        this.hasSearched = true;
    }

    handleFocus() {
        if (this._patientId) {
            this.showResults = true;
        }
    }

    handleBlur() {
        // eslint-disable-next-line @lwc/lwc/no-async-operation
        window.setTimeout(() => {
            this.showResults = false;
        }, 200);
    }

    handleSelect(event) {
        const id = event.currentTarget.dataset.id;
        const selected = this.results.find((record) => record.Id === id);

        this._value = id;
        this.displayValue = selected ? selected.displayLabel : '';
        this.showResults = false;

        const input = this.template.querySelector('lightning-input');
        if (input) {
            input.setCustomValidity('');
        }

        this.dispatchEvent(
            new CustomEvent('select', { detail: { id, label: this.displayValue } })
        );
    }

    @api
    reportValidity() {
        const isValid = !this.required || !!this._value;
        const input = this.template.querySelector('lightning-input');
        if (input) {
            input.setCustomValidity(isValid ? '' : 'Please select an admission for this patient.');
            input.reportValidity();
        }
        return isValid;
    }

    @api
    reset() {
        this._value = null;
        this.displayValue = '';
        this.showResults = false;
        const input = this.template.querySelector('lightning-input');
        if (input) {
            input.setCustomValidity('');
        }
    }

}
