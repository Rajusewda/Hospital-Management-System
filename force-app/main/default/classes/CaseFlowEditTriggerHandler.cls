public class CaseFlowEditTriggerHandler {

    public static void compareCaseRecords(List<Case> newCases, Map<Id, Case> oldCaseMap) {

        Map<String, Schema.SObjectField> caseFields = Schema.SObjectType.Case.fields.getMap();

        for (Case newCase : newCases) {

            Case oldCase = oldCaseMap.get(newCase.Id);

            for (String fieldName : caseFields.keySet()) {

                Object oldValue = oldCase.get(fieldName);
                Object newValue = newCase.get(fieldName);

                if (oldValue != newValue) {
                    System.debug(fieldName + ' changed');
                    System.debug('Old Value: ' + oldValue);
                    System.debug('New Value: ' + newValue);
                }
            }
        }
    }
}