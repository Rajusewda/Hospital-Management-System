/**
 * Extracts a readable error message from an error thrown by an
 * imperative Apex call (AuraHandledException, DML exception, etc.).
 */
export function reduceErrors(error) {
    if (!error) {
        return 'Unknown error';
    }

    // AuraHandledException / Apex custom exception
    if (error.body && typeof error.body.message === 'string') {
        return error.body.message;
    }

    // Array of page errors (e.g. from a Lightning Data Service call)
    if (error.body && Array.isArray(error.body)) {
        return error.body.map((e) => e.message).join(', ');
    }

    // Field-level errors
    if (error.body && error.body.fieldErrors) {
        return Object.values(error.body.fieldErrors)
            .flat()
            .map((e) => e.message)
            .join(', ');
    }

    if (typeof error.message === 'string') {
        return error.message;
    }

    return 'An unexpected error occurred. Please try again.';
}
