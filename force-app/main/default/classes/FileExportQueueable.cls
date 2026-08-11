public class FileExportQueueable implements Queueable {
    private List<Id> recordIds;
    private Integer offset;
    private Integer chunkSize;
    private String accumulatedCsv;
    private Id parentRecordId; // record to attach the file to

    public FileExportQueueable(List<Id> recordIds, Id parentRecordId) {
        this(recordIds, parentRecordId, 0, 200, 'Name,Field1,Field2\n');
    }

    private FileExportQueueable(List<Id> recordIds, Id parentRecordId,
                                 Integer offset, Integer chunkSize, String accumulatedCsv) {
        this.recordIds = recordIds;
        this.parentRecordId = parentRecordId;
        this.offset = offset;
        this.chunkSize = chunkSize;
        this.accumulatedCsv = accumulatedCsv;
    }

    public void execute(QueueableContext ctx) {
        Integer endIndex = Math.min(offset + chunkSize, recordIds.size());
        List<Id> batchIds = new List<Id>();
        for (Integer i = offset; i < endIndex; i++) {
            batchIds.add(recordIds[i]);
        }

        // Query just this chunk
        List<SObject> records = [SELECT Id, Name /*, Field1, Field2 */ FROM Account WHERE Id IN :batchIds];

        //StringBuilder sb = new StringBuilder(accumulatedCsv); // conceptually; Apex has no StringBuilder, use String += or List<String>.join
        List<String> rows = new List<String>();
        for (SObject rec : records) {
            rows.add(rec.get('Name') + ',valX,valY');
        }
        String newAccumulated = accumulatedCsv + String.join(rows, '\n') + '\n';

        if (endIndex < recordIds.size()) {
            // more to go — chain next job with growing accumulated string
            System.enqueueJob(new FileExportQueueable(
                recordIds, parentRecordId, endIndex, chunkSize, newAccumulated
            ));
        } else {
            // final chunk — create the file
            finalizeFile(newAccumulated, parentRecordId);
        }
        System.debug('Processing offset=' + offset + ' to ' + endIndex);
        System.debug('Finalizing file, total size=' + newAccumulated.length());
    }

    private void finalizeFile(String csvContent, Id parentId) {
        Blob fileBlob = Blob.valueOf(csvContent);

        ContentVersion cv = new ContentVersion();
        cv.Title = 'Export_' + DateTime.now().format('yyyyMMdd_HHmmss');
        cv.PathOnClient = cv.Title + '.csv';
        cv.VersionData = fileBlob;
        insert cv;

        Id contentDocumentId = [
            SELECT ContentDocumentId FROM ContentVersion WHERE Id = :cv.Id
        ].ContentDocumentId;

        ContentDocumentLink cdl = new ContentDocumentLink();
        cdl.ContentDocumentId = contentDocumentId;
        cdl.LinkedEntityId = parentId;
        cdl.ShareType = 'V';
        cdl.Visibility = 'AllUsers';
        insert cdl;
    }
}