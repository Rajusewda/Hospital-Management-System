public class EmployeeTriggerHandler {

    public static void validateHierarchy(

        List<Employee__c> newRecords,
        Map<Id, Employee__c> oldMap

    ) {

        Set<Id> parentIds = new Set<Id>();

        for(Employee__c emp : newRecords) {

            if(emp.Parent_Employee__c != null) {

                parentIds.add(emp.Parent_Employee__c);
            }
        }

        Map<Id, Employee__c> parentMap =
            new Map<Id, Employee__c>([

                SELECT Id,
                       Name,
                       RecordType.Name

                FROM Employee__c

                WHERE Id IN :parentIds
            ]);

        Map<Id, Integer> childCountMap =
            new Map<Id, Integer>();

        for(Employee__c existingChild : [

            SELECT Id,
                   Parent_Employee__c

            FROM Employee__c

            WHERE Parent_Employee__c IN :parentIds
        ]) {

            if(!childCountMap.containsKey(
                existingChild.Parent_Employee__c
            )) {

                childCountMap.put(
                    existingChild.Parent_Employee__c,
                    0
                );
            }

            childCountMap.put(

                existingChild.Parent_Employee__c,

                childCountMap.get(
                    existingChild.Parent_Employee__c
                ) + 1
            );
        }

        for(Employee__c emp : newRecords) {

            if(
                emp.Id != null &&
                emp.Parent_Employee__c == emp.Id
            ) {

                emp.addError(
                    'Employee cannot be parent of itself.'
                );
            }

            if(emp.Parent_Employee__c != null) {

                Employee__c parent =
                    parentMap.get(
                        emp.Parent_Employee__c
                    );

                if(
                    emp.RecordType.Name == 'Developer'
                    &&
                    parent.RecordType.Name != 'BA'
                ) {

                    emp.addError(
                        'Developer parent must be BA.'
                    );
                }

                Integer existingChildren = 0;

                if(
                    childCountMap.containsKey(
                        emp.Parent_Employee__c
                    )
                ) {

                    existingChildren =
                        childCountMap.get(
                            emp.Parent_Employee__c
                        );
                }

                Boolean sameParentUpdate = false;

                if(
                    Trigger.isUpdate &&
                    oldMap != null &&
                    oldMap.containsKey(emp.Id)
                ) {

                    Employee__c oldEmp =
                        oldMap.get(emp.Id);

                    if(
                        oldEmp.Parent_Employee__c ==
                        emp.Parent_Employee__c
                    ) {

                        sameParentUpdate = true;
                    }
                }

                if(
                    existingChildren >= 1
                    &&
                    !sameParentUpdate
                ) {

                    emp.addError(
                        'Only one child allowed per parent.'
                    );
                }
            }
        }
    }

    public static void afterInsert(
        List<Employee__c> newRecords
    ) {

        Set<Id> parentIds = new Set<Id>();

        for(Employee__c emp : newRecords) {

            if(emp.Parent_Employee__c != null) {

                parentIds.add(emp.Parent_Employee__c);
            }
        }

        if(!parentIds.isEmpty()) {

            EmployeeScoreService.updateHierarchy(
                parentIds
            );
        }
    }

    public static void afterUpdate(

        List<Employee__c> newRecords,
        Map<Id, Employee__c> oldMap

    ) {

        Set<Id> parentIds = new Set<Id>();

        for(Employee__c emp : newRecords) {

            if(emp.Parent_Employee__c != null) {

                parentIds.add(
                    emp.Parent_Employee__c
                );
            }

            if(
                oldMap.get(emp.Id)
                .Parent_Employee__c != null
            ) {

                parentIds.add(

                    oldMap.get(emp.Id)
                    .Parent_Employee__c
                );
            }
        }

        if(!parentIds.isEmpty()) {

            EmployeeScoreService.updateHierarchy(
                parentIds
            );
        }
    }

    public static void afterDelete(
        List<Employee__c> oldRecords
    ) {

        Set<Id> parentIds = new Set<Id>();

        for(Employee__c emp : oldRecords) {

            if(emp.Parent_Employee__c != null) {

                parentIds.add(
                    emp.Parent_Employee__c
                );
            }
        }

        if(!parentIds.isEmpty()) {

            EmployeeScoreService.updateHierarchy(
                parentIds
            );
        }
    }

    public static void afterUndelete(
        List<Employee__c> newRecords
    ) {

        Set<Id> parentIds = new Set<Id>();

        for(Employee__c emp : newRecords) {

            if(emp.Parent_Employee__c != null) {

                parentIds.add(
                    emp.Parent_Employee__c
                );
            }
        }

        if(!parentIds.isEmpty()) {

            EmployeeScoreService.updateHierarchy(
                parentIds
            );
        }
    }
}