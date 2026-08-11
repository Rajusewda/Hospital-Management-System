public class EmployeeScoreService {

    public static void updateHierarchy(
        Set<Id> parentIds
    ) {

        if(parentIds.isEmpty()) {
            return;
        }

        List<Employee__c> parentRecords = [

            SELECT Id,
                   Name,
                   Parent_Employee__c,

                   BA_Score__c,
                   DEV_Score__c,

                   MAX_BA_Score__c,
                   SUM_BA_Score__c,

                   MAX_DEV_Score__c,
                   SUM_DEV_Score__c,

                   RecordType.Name

            FROM Employee__c

            WHERE Id IN :parentIds
        ];

        List<Employee__c> childRecords = [

            SELECT Id,
                   Name,
                   Parent_Employee__c,

                   BA_Score__c,
                   DEV_Score__c,

                   MAX_BA_Score__c,
                   SUM_BA_Score__c,

                   MAX_DEV_Score__c,
                   SUM_DEV_Score__c,

                   RecordType.Name

            FROM Employee__c

            WHERE Parent_Employee__c IN :parentIds
        ];

        Map<Id, List<Employee__c>> childMap =
            new Map<Id, List<Employee__c>>();

        for(Employee__c child : childRecords) {

            if(
                !childMap.containsKey(
                    child.Parent_Employee__c
                )
            ) {

                childMap.put(

                    child.Parent_Employee__c,

                    new List<Employee__c>()
                );
            }

            childMap.get(
                child.Parent_Employee__c
            ).add(child);
        }

        List<Employee__c> recordsToUpdate =
            new List<Employee__c>();

        for(Employee__c parent : parentRecords) {

            Decimal maxBA = 0;
            Decimal sumBA = 0;

            Decimal maxDEV = 0;
            Decimal sumDEV = 0;

            if(childMap.containsKey(parent.Id)) {

                List<Employee__c> children =
                    childMap.get(parent.Id);

                for(Employee__c child : children) {

                    if(
                        child.RecordType.Name == 'BA'
                    ) {

                        Decimal score =
                            child.BA_Score__c == null
                            ? 0
                            : child.BA_Score__c;

                        sumBA += score;

                        maxBA = Math.max(
                            maxBA,
                            score
                        );

                        sumBA +=
                            child.SUM_BA_Score__c == null
                            ? 0
                            : child.SUM_BA_Score__c;

                        maxBA = Math.max(

                            maxBA,

                            child.MAX_BA_Score__c == null
                            ? 0
                            : child.MAX_BA_Score__c
                        );

                        sumDEV +=
                            child.SUM_DEV_Score__c == null
                            ? 0
                            : child.SUM_DEV_Score__c;

                        maxDEV = Math.max(

                            maxDEV,

                            child.MAX_DEV_Score__c == null
                            ? 0
                            : child.MAX_DEV_Score__c
                        );
                    }

                    else if(
                        child.RecordType.Name
                        == 'Developer'
                    ) {

                        Decimal score =
                            child.DEV_Score__c == null
                            ? 0
                            : child.DEV_Score__c;

                        sumDEV += score;

                        maxDEV = Math.max(
                            maxDEV,
                            score
                        );

                        sumDEV +=
                            child.SUM_DEV_Score__c == null
                            ? 0
                            : child.SUM_DEV_Score__c;

                        maxDEV = Math.max(

                            maxDEV,

                            child.MAX_DEV_Score__c == null
                            ? 0
                            : child.MAX_DEV_Score__c
                        );

                        sumBA +=
                            child.SUM_BA_Score__c == null
                            ? 0
                            : child.SUM_BA_Score__c;

                        maxBA = Math.max(

                            maxBA,

                            child.MAX_BA_Score__c == null
                            ? 0
                            : child.MAX_BA_Score__c
                        );
                    }
                }
            }

            parent.MAX_BA_Score__c = maxBA;
            parent.SUM_BA_Score__c = sumBA;

            parent.MAX_DEV_Score__c = maxDEV;
            parent.SUM_DEV_Score__c = sumDEV;

            recordsToUpdate.add(parent);
        }

        if(!recordsToUpdate.isEmpty()) {

            update recordsToUpdate;
        }

        Set<Id> nextLevelParents =
            new Set<Id>();

        for(Employee__c parent : parentRecords) {

            if(parent.Parent_Employee__c != null) {

                nextLevelParents.add(
                    parent.Parent_Employee__c
                );
            }
        }

        if(!nextLevelParents.isEmpty()) {

            updateHierarchy(
                nextLevelParents
            );
        }
    }
}