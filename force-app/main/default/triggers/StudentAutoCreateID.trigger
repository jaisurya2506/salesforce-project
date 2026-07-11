/**
 * Trigger: Student Auto-Create ID
 */
trigger StudentAutoCreateID on Student__c (before insert) {
    for (Student__c student : Trigger.new) {
        if (String.isEmpty(student.StudentID__c)) {
            student.StudentID__c = 'STU-' + System.now().getTime();
        }
    }
}
