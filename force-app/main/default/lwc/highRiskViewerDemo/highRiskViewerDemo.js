import { LightningElement, api } from 'lwc';

export default class HighRiskViewerDemo extends LightningElement {
    // Issue 1: @api property rendered via innerHTML — XSS vector
    @api userSuppliedHtml;

    // Issue 2: Hardcoded Salesforce record Id
    hardcodedAccountId = '001000000000001AAA';

    // Issue 3: Hardcoded external endpoint (should be a Named Credential)
    endpoint = 'https://api.example.com/v1/secret?token=abc123';

    // Issue 4: Hardcoded ids list — loop-driven imperative calls would fire in a real impl
    recordIds = ['001000000000001AAA', '001000000000002AAA', '001000000000003AAA'];

    renderedCallback() {
        // Issue 5: direct DOM write with innerHTML — bypasses LWC sanitization
        const host = this.template.querySelector('.danger');
        if (host && this.userSuppliedHtml) {
            host.innerHTML = this.userSuppliedHtml;
        }
    }

    handleLoad() {
        // Issue 6: fire-and-forget fetch, no try/catch, no error UI
        for (const id of this.recordIds) {
            fetch(this.endpoint + '&id=' + id)
                .then(r => r.json())
                .then(d => console.log('data', d));
        }
    }
}