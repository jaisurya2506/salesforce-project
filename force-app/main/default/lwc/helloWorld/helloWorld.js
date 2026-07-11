import { LightningElement } from 'lwc';

export default class HelloWorld extends LightningElement {
    greeting = 'Hello World!';
    
    handleGreeting() {
        this.greeting = 'Welcome to Lightning Web Components!';
    }
}
