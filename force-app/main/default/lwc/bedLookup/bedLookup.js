import { LightningElement, api } from 'lwc';
import getAvailableBeds from '@salesforce/apex/BedController.getAvailableBeds';

const SEARCH_DELAY = 300;

export default class BedLookup extends LightningElement {

    @api label = 'Bed';
    @api required = false;

    displayValue = '';
    results = [];
    showResults = false;
    hasSearched = false;

    _value;
    _wardId;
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

    // Parent sets this when a ward is chosen. Changing ward clears any
    // previously selected bed, since that bed may not belong to the new ward.
    @api
    get wardId() {
        return this._wardId;
    }
    set wardId(val) {
        const changed = val !== this._wardId;
        this._wardId = val;
        if (changed) {
            this.reset();
            this.results = [];
            this.hasSearched = false;
            if (val) {
                this.search('');
            }
        }
    }

    get noResults() {
        return this.hasSearched && this.results.length === 0;
    }

    get isDisabled() {
        return !this._wardId;
    }

    get placeholder() {
        return this._wardId
            ? 'Search available beds in this ward...'
            : 'Select a ward first...';
    }

    handleKeyUp(event) {
        if (!this._wardId) {
            return;
        }

        const term = event.target.value;
        this.displayValue = term;
        this._value = null;

        this.dispatchEvent(new CustomEvent('select', { detail: { id: null } }));

        window.clearTimeout(this.searchTimeout);
        // eslint-disable-next-line @lwc/lwc/no-async-operation
        this.searchTimeout = window.setTimeout(() => {
            this.search(term);
        }, SEARCH_DELAY);
    }

    async search(term) {
        if (!this._wardId) {
            this.results = [];
            this.showResults = false;
            return;
        }

        try {
            const records = await getAvailableBeds({ wardId: this._wardId, searchKey: term });
            this.results = records.map((record) => ({
                Id: record.Id,
                displayLabel: [
                    record.Name,
                    record.Bed_Type__c,
                    record.Charges_Per_Day__c ? `₹${record.Charges_Per_Day__c}/day` : null
                ].filter(Boolean).join(' — ')
            }));
        } catch {
            this.results = [];
        }
        this.hasSearched = true;
        this.showResults = true;
    }

    handleFocus() {
        if (this._wardId && this.results.length > 0) {
            this.showResults = true;
        } else if (this._wardId && !this.hasSearched) {
            this.search('');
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
            input.setCustomValidity(isValid ? '' : 'Please select an available bed.');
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
