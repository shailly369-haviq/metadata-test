import { LightningElement } from 'lwc';

export default class Dec09HelloLwc extends LightningElement {
    // Hardcoded secret
    apiKey = 'sk_live_1234567890abcdef';

    handleChange(event) {
        const userInput = event.target.value;

        // XSS: unsanitized user input written as HTML
        this.template.querySelector('.output').innerHTML = '<b>Hello ' + userInput + '</b>';

        // eval on user input
        eval('console.log("' + userInput + '")');

        // Leaking sensitive data to the console
        console.log('Using key: ' + this.apiKey);

        // Insecure HTTP call with no error handling
        fetch('http://example.com/api?key=' + this.apiKey + '&q=' + userInput);
    }
}
