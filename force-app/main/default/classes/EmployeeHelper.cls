public class EmployeeHelper {

    public static void updateScores(Set<Id> parentIds) {

        if(parentIds.isEmpty()) {
            return;
        }

        List<Employee__c> parents = [

            SELECT Id,
                   Parent_Employee__c,
                   MAX_BA_Score__c,
                   SUM_BA_Score__c,
                   MAX_DEV_Score__c,
                   SUM_DEV_Score__c

            FROM Employee__c

            WHERE Id IN :parentIds
        ];

        List<Employee__c> children = [

            SELECT Id,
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

        for(Employee__c child : children) {

            if(!childMap.containsKey(child.Parent_Employee__c)) {

                childMap.put(
                    child.Parent_Employee__c,
                    new List<Employee__c>()
                );
            }

            childMap.get(
                child.Parent_Employee__c
            ).add(child);
        }

        List<Employee__c> updateList =
            new List<Employee__c>();

        Set<Id> nextParents =
            new Set<Id>();

        for(Employee__c parent : parents) {

            Decimal maxBA = 0;
            Decimal sumBA = 0;

            Decimal maxDEV = 0;
            Decimal sumDEV = 0;

            if(childMap.containsKey(parent.Id)) {

                for(Employee__c child :
                    childMap.get(parent.Id)) {

                    if(child.RecordType.Name == 'BA') {

                        Decimal ba =
                            child.BA_Score__c == null
                            ? 0
                            : child.BA_Score__c;

                        sumBA += ba;

                        sumBA +=
                            child.SUM_BA_Score__c == null
                            ? 0
                            : child.SUM_BA_Score__c;

                        maxBA = Math.max(
                            maxBA,
                            ba
                        );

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

                    else {

                        Decimal dev =
                            child.DEV_Score__c == null
                            ? 0
                            : child.DEV_Score__c;

                        sumDEV += dev;

                        sumDEV +=
                            child.SUM_DEV_Score__c == null
                            ? 0
                            : child.SUM_DEV_Score__c;

                        maxDEV = Math.max(
                            maxDEV,
                            dev
                        );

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

            updateList.add(parent);

            if(parent.Parent_Employee__c != null) {

                nextParents.add(
                    parent.Parent_Employee__c
                );
            }
        }

        if(!updateList.isEmpty()) {
            update updateList;
        }

        if(!nextParents.isEmpty()) {
            updateScores(nextParents);
        }
    }
}