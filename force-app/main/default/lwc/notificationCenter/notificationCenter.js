import { LightningElement, api } from 'lwc';

export default class NotificationCenter extends LightningElement {
    @api recordId;
    
    notifications = [];
    unreadCount = 0;
    
    connectedCallback() {
        this.loadNotifications();
    }
    
    loadNotifications() {
        // Load notifications
    }
    
    handleMarkAsRead(event) {
        const notificationId = event.detail;
        // Mark as read
    }
}
