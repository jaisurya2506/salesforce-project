/**
 * DateUtility class
 * Handles date/time operations
 */
public with sharing class DateUtility {
    
    /**
     * Get business days between dates
     * @param startDate - Start date
     * @param endDate - End date
     * @return Number of business days
     */
    public static Integer getBusinessDays(Date startDate, Date endDate) {
        Integer businessDays = 0;
        for (Date d = startDate; d <= endDate; d = d.addDays(1)) {
            if (d.dayOfWeek() != 1 && d.dayOfWeek() != 7) { // Exclude Sunday and Saturday
                businessDays++;
            }
        }
        return businessDays;
    }
    
    /**
     * Add business days to date
     * @param startDate - Start date
     * @param businessDaysToAdd - Number of business days to add
     * @return New date
     */
    public static Date addBusinessDays(Date startDate, Integer businessDaysToAdd) {
        Date resultDate = startDate;
        Integer daysAdded = 0;
        while (daysAdded < businessDaysToAdd) {
            resultDate = resultDate.addDays(1);
            if (resultDate.dayOfWeek() != 1 && resultDate.dayOfWeek() != 7) {
                daysAdded++;
            }
        }
        return resultDate;
    }
}
