import { LightningElement, api } from 'lwc';
import getActiveWards from '@salesforce/apex/WardController.getActiveWards';

const SEARCH_DELAY = 300;

export default class WardLookup extends LightningElement {

    @api label = 'Ward';
    @api required = false;

    displayValue = '';
    results = [];
    showResults = false;
    hasSearched = false;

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
        return this.hasSearched && this.results.length === 0;
    }

    connectedCallback() {
        this.search('');
    }

    handleKeyUp(event) {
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
        try {
            const records = await getActiveWards({ searchKey: term });
            this.results = records.map((record) => ({
                Id: record.Id,
                displayLabel: [
                    record.Name,
                    record.Ward_Type__c,
                    record.Floor__c ? `Floor ${record.Floor__c}` : null
                ].filter(Boolean).join(' — ')
            }));
        } catch {
            this.results = [];
        }
        this.hasSearched = true;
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
            input.setCustomValidity(isValid ? '' : 'Please select an active ward from the list.');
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
