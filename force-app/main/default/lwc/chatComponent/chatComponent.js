import { LightningElement } from 'lwc';

export default class ChatComponent extends LightningElement {
    messages = [];
    inputMessage = '';
    
    handleMessageSend() {
        if (this.inputMessage.trim()) {
            this.messages.push({
                text: this.inputMessage,
                timestamp: new Date().toLocaleTimeString()
            });
            this.inputMessage = '';
        }
    }
    
    handleInputChange(event) {
        this.inputMessage = event.target.value;
    }
}
