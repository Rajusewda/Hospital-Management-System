import { LightningElement, api } from 'lwc';
import getPatients from '@salesforce/apex/PatientController.getPatients';

const SEARCH_DELAY = 300;
const MIN_CHARS = 2;

export default class PatientLookup extends LightningElement {

    @api label = 'Patient';
    @api required = false;

    displayValue = '';
    results = [];
    showResults = false;

    _value;
    searchTimeout;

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

    get noResults() {
        return this.results.length === 0;
    }

    handleKeyUp(event) {
        const term = event.target.value;
        this.displayValue = term;
        this._value = null;

        this.dispatchEvent(new CustomEvent('select', { detail: { id: null } }));

        window.clearTimeout(this.searchTimeout);

        if (!term || term.length < MIN_CHARS) {
            this.results = [];
            this.showResults = false;
            return;
        }

        // eslint-disable-next-line @lwc/lwc/no-async-operation
        this.searchTimeout = window.setTimeout(() => {
            this.search(term);
        }, SEARCH_DELAY);
    }

    async search(term) {
        try {
            const records = await getPatients({ searchKey: term });
            this.results = records.map((record) => ({
                Id: record.Id,
                displayLabel: [
                    [record.First__c, record.Last_Name__c].filter(Boolean).join(' '),
                    record.Patient_ID__c,
                    record.Mobile__c
                ].filter(Boolean).join(' — ')
            }));
        } catch {
            this.results = [];
        }
        this.showResults = true;
    }

    handleFocus() {
        if (this.results.length > 0) {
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
            input.setCustomValidity(isValid ? '' : 'Please search for and select a patient from the list.');
            input.reportValidity();
        }
        return isValid;
    }

    @api
    reset() {
        this._value = null;
        this.displayValue = '';
        this.results = [];
        this.showResults = false;
        const input = this.template.querySelector('lightning-input');
        if (input) {
            input.setCustomValidity('');
        }
    }

}
