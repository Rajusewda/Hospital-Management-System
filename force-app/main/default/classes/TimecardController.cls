public with sharing class TimecardController {

    // Kept at 100 per business requirement.
    // If this ever changes, also update MIN_WORDS in timecard.js.
    private static final Integer MIN_WORDS = 100;
    private static final Decimal MAX_DAILY_HOURS = 24;

    /*==========================================================
        ACCOUNTS
    ==========================================================*/

    @AuraEnabled(cacheable=true)
    public static List<Account> getAccounts() {

        return [
            SELECT Id,
                   Name
            FROM Account
            WHERE IsDeleted = FALSE
            ORDER BY Name
            LIMIT 500
        ];
    }

    /*==========================================================
        PROJECTS
    ==========================================================*/

    @AuraEnabled(cacheable=true)
    public static List<Project__c> getProjects(Id accountId) {

        if(accountId == null){
            return new List<Project__c>();
        }

        return [

            SELECT Id,
                   Name,
                   Account__c

            FROM Project__c

            WHERE Account__c = :accountId

            ORDER BY Name

        ];
    }

    /*==========================================================
        STORIES
    ==========================================================*/

    @AuraEnabled(cacheable=true)
    public static List<Story__c> getStories(Id projectId) {

        if(projectId == null){
            return new List<Story__c>();
        }

        return [

            SELECT Id,
                   Name,
                   Project__c

            FROM Story__c

            WHERE Project__c = :projectId

            ORDER BY Name

        ];
    }

    /*==========================================================
        TASKS
    ==========================================================*/

    @AuraEnabled(cacheable=true)
    public static List<Task__c> getTasks(Id storyId) {

        if(storyId == null){
            return new List<Task__c>();
        }

        return [

            SELECT Id,
                   Name,
                   Story__c

            FROM Task__c

            WHERE Story__c = :storyId

            ORDER BY Name

        ];
    }
        /*==========================================================
        TIMECARD ENTRIES
    ==========================================================*/

    @AuraEnabled(cacheable=true)
    public static List<Time_Card_Entry__c> getTimecardEntries(
        String startDate,
        String endDate
    ){

        if(String.isBlank(startDate) || String.isBlank(endDate)){
            throw new AuraHandledException('Invalid date range.');
        }

        Date startDt = Date.valueOf(startDate);
        Date endDt   = Date.valueOf(endDate);

        return [

            SELECT

                Id,

                Account__c,
                Account__r.Name,

                Project__c,
                Project__r.Name,

                Story__c,
                Story__r.Name,

                Task__c,
                Task__r.Name,

                Date__c,

                Hours__c,

                Billable_Hours__c,

                Description__c,

                Status__c,

                OwnerId,

                CreatedDate,

                LastModifiedDate

            FROM Time_Card_Entry__c

            WHERE

                OwnerId = :UserInfo.getUserId()

                AND Date__c >= :startDt

                AND Date__c <= :endDt

            ORDER BY

                Date__c ASC,

                Account__r.Name,

                Project__r.Name,

                Story__r.Name,

                Task__r.Name,

                CreatedDate ASC

        ];

    }

    /*==========================================================
        DUPLICATE CHECK
    ==========================================================*/

    private static Boolean duplicateExists(
        Time_Card_Entry__c entry
    ){

        List<Time_Card_Entry__c> records = [

            SELECT Id

            FROM Time_Card_Entry__c

            WHERE

                OwnerId = :UserInfo.getUserId()

                AND Account__c = :entry.Account__c

                AND Project__c = :entry.Project__c

                AND Story__c = :entry.Story__c

                AND Task__c = :entry.Task__c

                AND Date__c = :entry.Date__c

                AND Id != :entry.Id

            LIMIT 1

        ];

        return !records.isEmpty();

    }

    /*==========================================================
        DAILY HOURS
    ==========================================================*/

    private static Decimal totalHoursForDay(
        Date workDate,
        Id ownerId,
        Id currentId
    ){

        Decimal total = 0;

        for(Time_Card_Entry__c t : [

            SELECT Hours__c

            FROM Time_Card_Entry__c

            WHERE

                OwnerId = :ownerId

                AND Date__c = :workDate

                AND Id != :currentId

        ]){

            total += (t.Hours__c == null ? 0 : t.Hours__c);

        }

        return total;

    }

        /*==========================================================
        SAVE / UPDATE TIMECARD
    ==========================================================*/

    @AuraEnabled
    public static Id saveTimecardEntry(Time_Card_Entry__c entry){

        if(entry == null){
            throw new AuraHandledException('Timecard entry is required.');
        }

        /*----------------------------------------------
            Required Fields
        ----------------------------------------------*/

        if(entry.Account__c == null){
            throw new AuraHandledException('Account is required.');
        }

        if(entry.Project__c == null){
            throw new AuraHandledException('Project is required.');
        }

        if(entry.Story__c == null){
            throw new AuraHandledException('Story is required.');
        }

        if(entry.Task__c == null){
            throw new AuraHandledException('Task is required.');
        }

        if(entry.Date__c == null){
            throw new AuraHandledException('Work date is required.');
        }

        /*----------------------------------------------
            Date Validation
        ----------------------------------------------*/

        if(entry.Date__c > Date.today()){
            throw new AuraHandledException(
                'Future dates are not allowed.'
            );
        }

        Date firstDay = Date.newInstance(
            Date.today().year(),
            Date.today().month(),
            1
        );

        Date lastDay = firstDay.addMonths(1).addDays(-1);

        if(entry.Date__c < firstDay || entry.Date__c > lastDay){

            throw new AuraHandledException(
                'Only current month entries are allowed.'
            );

        }

        /*----------------------------------------------
            Hours Validation
        ----------------------------------------------*/

        if(entry.Hours__c == null || entry.Hours__c <= 0){

            throw new AuraHandledException(
                'Hours must be greater than zero.'
            );

        }

        if(entry.Hours__c > MAX_DAILY_HOURS){

            throw new AuraHandledException(
                'Maximum ' + MAX_DAILY_HOURS + ' hours can be logged in a day.'
            );

        }

        if(entry.Billable_Hours__c == null){
            entry.Billable_Hours__c = 0;
        }

        if(entry.Billable_Hours__c < 0){

            throw new AuraHandledException(
                'Billable hours cannot be negative.'
            );

        }

        if(entry.Billable_Hours__c > entry.Hours__c){

            throw new AuraHandledException(
                'Billable hours cannot exceed total hours.'
            );

        }

        Decimal existingHours =
            totalHoursForDay(
                entry.Date__c,
                UserInfo.getUserId(),
                entry.Id
            );

        if(existingHours + entry.Hours__c > MAX_DAILY_HOURS){

            throw new AuraHandledException(
                'Total hours for the day cannot exceed ' + MAX_DAILY_HOURS + '.'
            );

        }

        /*----------------------------------------------
            Description Validation
        ----------------------------------------------*/

        if(String.isBlank(entry.Description__c)){

            throw new AuraHandledException(
                'Description is required.'
            );

        }

        Integer words = countWords(
            entry.Description__c
        );

        if(words < MIN_WORDS){

            throw new AuraHandledException(
                'Description must contain at least ' + MIN_WORDS + ' words.'
            );

        }

        /*----------------------------------------------
            Duplicate Validation
        ----------------------------------------------*/

        if(duplicateExists(entry)){

            throw new AuraHandledException(
                'A time entry already exists for this task and date.'
            );

        }

        /*----------------------------------------------
            Insert Defaults
        ----------------------------------------------*/

        if(entry.Id == null){

            entry.OwnerId = UserInfo.getUserId();

            if(String.isBlank(entry.Status__c)){
                entry.Status__c = 'Draft';
            }

            insert entry;

        }
        else{

            Time_Card_Entry__c oldEntry = [

                SELECT Id,
                       OwnerId,
                       Status__c

                FROM Time_Card_Entry__c

                WHERE Id = :entry.Id

                LIMIT 1

            ];

            if(oldEntry.OwnerId != UserInfo.getUserId()){

                throw new AuraHandledException(
                    'You can update only your own entries.'
                );

            }

            if(oldEntry.Status__c == 'Approved'){

                throw new AuraHandledException(
                    'Approved entries cannot be modified.'
                );

            }

            update entry;

        }

        return entry.Id;

    }
        /*==========================================================
        DELETE ENTRY
    ==========================================================*/

    @AuraEnabled
    public static void deleteTimecardEntry(Id entryId){

        if(entryId == null){
            throw new AuraHandledException('Invalid Timecard Id.');
        }

        Time_Card_Entry__c entry = [

            SELECT Id,
                   OwnerId,
                   Status__c

            FROM Time_Card_Entry__c

            WHERE Id = :entryId

            LIMIT 1

        ];

        if(entry.OwnerId != UserInfo.getUserId()){

            throw new AuraHandledException(
                'You can delete only your own entries.'
            );

        }

        if(entry.Status__c == 'Approved'){

            throw new AuraHandledException(
                'Approved entries cannot be deleted.'
            );

        }

        delete entry;

    }

    /*==========================================================
        SUBMIT WEEKLY TIMECARD
    ==========================================================*/

    @AuraEnabled
    public static void submitWeeklyTimecard(
        String weekStart,
        String weekEnd
    ){

        Date startDate = Date.valueOf(weekStart);
        Date endDate   = Date.valueOf(weekEnd);

        List<Time_Card_Entry__c> entries = [

            SELECT Id,
                   Status__c

            FROM Time_Card_Entry__c

            WHERE OwnerId = :UserInfo.getUserId()

            AND Date__c >= :startDate

            AND Date__c <= :endDate

            AND Status__c = 'Draft'

        ];

        if(entries.isEmpty()){

            throw new AuraHandledException(
                'No draft entries found for the selected week.'
            );

        }

        for(Time_Card_Entry__c t : entries){

            t.Status__c = 'Submitted';

        }

        update entries;

        /*
        ===========================================================
        OPTIONAL APPROVAL PROCESS
        Uncomment if Approval Process is configured
        ===========================================================

        for(Time_Card_Entry__c t : entries){

            Approval.ProcessSubmitRequest req =
                new Approval.ProcessSubmitRequest();

            req.setObjectId(t.Id);

            Approval.process(req);

        }
        */

    }

    /*==========================================================
        WORD COUNT
    ==========================================================*/

    private static Integer countWords(String text){

        if(String.isBlank(text)){
            return 0;
        }

        text = text.trim();

        text = text.replaceAll('\\s+',' ');

        return text.split(' ').size();

    }

}