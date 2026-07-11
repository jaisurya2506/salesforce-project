import { LightningElement, wire } from 'lwc';
import { subscribe, unsubscribe, MessageContext } from 'lightning/messageService';
import messageChannel from '@salesforce/messageChannel/Component_Message_Channel__c';

export default class MessageSubscriber extends LightningElement {
    @wire(MessageContext)
    messageContext;

    subscription = null;

    connectedCallback() {
        this.subscribeToMessageChannel();
    }

    subscribeToMessageChannel() {
        this.subscription = subscribe(
            this.messageContext,
            messageChannel,
            (message) => this.handleMessage(message)
        );
    }

    handleMessage(message) {
        console.log('Message received:', message);
    }

    disconnectedCallback() {
        unsubscribe(this.subscription);
        this.subscription = null;
    }
}
