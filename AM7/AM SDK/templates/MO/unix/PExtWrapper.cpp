//------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//------------------------------------------------------------------------------

#define __HPACC_USING_MULTIPLIES_IN_FUNCTIONAL

#include <ctype.h>
#include "NQValue.h"
#include "NQCallStack.h"
#include "NQExceptions.h"
#include "NQDebugUtilities.h"
#include "NQAMEnvironment.h"
#include "NQExtWrapper.h"
#include "NQPortableTypes.h"
#include <memory>

#include "AMSDK.h"
#include "AMSDKUtil.h"
#include "PExtWrapper.h"


extern "C" {

//------------------------------------------------------------------------------
//
// ExtWrapper Implementation
//
//------------------------------------------------------------------------------

/* _ExtWrapper_AbortScript
 *
 * Abort the script.
 *
 * Parameters:
 *   svExtWrapper     - The NQExtWrapper object, wrapped in an SV
 *   svTreeViewObject - The tree view object identifier (name)
 *   svAbortMessage   - The message to be included in the abort event
 *   svSeverity       - The severity of the abort event
 *   svRaiseError     - If true, put the job in Error state
 *
 * Returns:
 *   undef
 */
SV *
_ExtWrapper_AbortScript(
    SV * svExtWrapper,
    SV * svTreeViewObject,
    SV * svAbortMessage,
    SV * svSeverity,
    SV * svRaiseError)
{
    WRAPPER_PROLOG_SV("_ExtWrapper_AbortScript");

    NQExtWrapper * extWrapper = (NQExtWrapper *) SvIV(svExtWrapper);

    char * treeViewObject = SvPV_nolen(svTreeViewObject);
    char * abortMessage   = SvPV_nolen(svAbortMessage);
    ulong  severity       = SvIV(svSeverity);
    bool   raiseError     = SvIV(svRaiseError) != 0;

    extWrapper->AbortScript(treeViewObject,
                            abortMessage,
                            severity,
                            raiseError,
                            NQCALLEDFROM);

    WRAPPER_EPILOG_SV
}


/* _ExtWrapper_AbortScriptEx
 *
 * Abort the script.
 *
 * Parameters:
 *   svExtWrapper     - The NQExtWrapper object, wrapped in an SV
 *   svKBID           - A KB element identifier
 *   svMetadataXML    - Reserved for future use
 *   svTreeViewObject - The tree view object identifier (name)
 *   svAbortMessage   - The message to be included in the abort event
 *   svSeverity       - The severity of the abort event
 *   svRaiseError     - If true, put the job in Error state
 *
 * Returns:
 *   undef
 */
SV *
_ExtWrapper_AbortScriptEx(
    SV * svExtWrapper,
    SV * svKBID,
    SV * svMetadataXML,
    SV * svTreeViewObject,
    SV * svAbortMessage,
    SV * svSeverity,
    SV * svRaiseError)
{
    WRAPPER_PROLOG_SV("_ExtWrapper_AbortScriptEx");

    NQExtWrapper * extWrapper = (NQExtWrapper *) SvIV(svExtWrapper);

    char * kbID           = SvPV_nolen(svKBID);
    char * metadataXML    = SvPV_nolen(svMetadataXML);
    char * treeViewObject = SvPV_nolen(svTreeViewObject);
    char * abortMessage   = SvPV_nolen(svAbortMessage);
    ulong  severity       = SvIV(svSeverity);
    bool   raiseError     = SvIV(svRaiseError) != 0;

    extWrapper->AbortScriptEx(kbID,
                              metadataXML,
                              treeViewObject,
                              abortMessage,
                              severity,
                              raiseError,
                              NQCALLEDFROM);

    WRAPPER_EPILOG_SV
}


/* _ExtWrapper_CreateData
 *
 * Create a data point for a datastream.
 *
 * Parameters:
 *   svExtWrapper         - The NQExtWrapper object, wrapped in an SV
 *   svDatastreamID       - The datastream identifier
 *   svLegend             - The legend for the data point
 *   svDynamicLegend      - The dynamic legend for the data point
 *   svTreeViewObject     - The tree view object identifier (name)
 *   svValue              - The value of the data point
 *   svDataDetails        - The data point details
 *   svAreDetailsInFile   - If true, svDataDetails is a filename
 *   svDynamicTableSchema - The schema for the dynamic table
 *   svLogLimitInDays     - The log limit, in days
 *   svDeleteDetailsFile  - If true, details file will be deleted after use
 *
 * Returns:
 *   undef
 */
SV *
_ExtWrapper_CreateData(
    SV * svExtWrapper,
    SV * svDatastreamID,
    SV * svLegend,
    SV * svDynamicLegend,
    SV * svTreeViewObject,
    SV * svValue,
    SV * svDataDetails,
    SV * svAreDetailsInFile,
    SV * svDynamicTableSchema,
    SV * svLogLimitInDays,
    SV * svDeleteDetailsFile)
{
    WRAPPER_PROLOG_SV("_ExtWrapper_CreateData");

    NQExtWrapper * extWrapper = (NQExtWrapper *) SvIV(svExtWrapper);

    char * datastreamID       = SvPV_nolen(svDatastreamID);
    char * legend             = SvPV_nolen(svLegend);
    char * dynamicLegend      = SvPV_nolen(svDynamicLegend);
    char * treeViewObject     = SvPV_nolen(svTreeViewObject);
    double value              = SvNV(svValue);
    char * dataDetails        = SvPV_nolen(svDataDetails);
    bool   areDetailsInFile   = SvIV(svAreDetailsInFile) != 0;
    char * dynamicTableSchema = SvPV_nolen(svDynamicTableSchema);
    long   logLimitInDays     = SvIV(svLogLimitInDays);
    bool   deleteDetailsFile  = SvIV(svDeleteDetailsFile) != 0;

    extWrapper->CreateData(datastreamID,
                           legend,
                           dynamicLegend,
                           treeViewObject,
                           value,
                           dataDetails,
                           areDetailsInFile,
                           dynamicTableSchema,
                           logLimitInDays,
                           deleteDetailsFile,
                           NQCALLEDFROM);

    WRAPPER_EPILOG_SV
}


/* _ExtWrapper_CreateDataEx
 *
 * Create a data point for a datastream.
 *
 * Parameters:
 *   svExtWrapper         - The NQExtWrapper object, wrapped in an SV
 *   svKBID               - A KB element identifier
 *   svMetadataXML        - Reserved for future use
 *   svDatastreamID       - The datastream identifier
 *   svLegend             - The legend for the data point
 *   svDynamicLegend      - The dynamic legend for the data point
 *   svTreeViewObject     - The tree view object identifier (name)
 *   svValue              - The value of the data point
 *   svDataDetails        - The data point details
 *   svAreDetailsInFile   - If true, svDataDetails is a filename
 *   svDynamicTableSchema - The schema for the dynamic table
 *   svLogLimitInDays     - The log limit, in days
 *   svDeleteDetailsFile  - If true, details file will be deleted after use
 *
 * Returns:
 *   undef
 */
SV *
_ExtWrapper_CreateDataEx(
    SV * svExtWrapper,
    SV * svKBID,
    SV * svMetadataXML,
    SV * svDatastreamID,
    SV * svLegend,
    SV * svDynamicLegend,
    SV * svTreeViewObject,
    SV * svValue,
    SV * svDataDetails,
    SV * svAreDetailsInFile,
    SV * svDynamicTableSchema,
    SV * svLogLimitInDays,
    SV * svDeleteDetailsFile)
{
    WRAPPER_PROLOG_SV("_ExtWrapper_CreateDataEx");

    NQExtWrapper * extWrapper = (NQExtWrapper *) SvIV(svExtWrapper);

    char * kbID               = SvPV_nolen(svKBID);
    char * metadataXML        = SvPV_nolen(svMetadataXML);
    char * datastreamID       = SvPV_nolen(svDatastreamID);
    char * legend             = SvPV_nolen(svLegend);
    char * dynamicLegend      = SvPV_nolen(svDynamicLegend);
    char * treeViewObject     = SvPV_nolen(svTreeViewObject);
    double value              = SvNV(svValue);
    char * dataDetails        = SvPV_nolen(svDataDetails);
    bool   areDetailsInFile   = SvIV(svAreDetailsInFile) != 0;
    char * dynamicTableSchema = SvPV_nolen(svDynamicTableSchema);
    long   logLimitInDays     = SvIV(svLogLimitInDays);
    bool   deleteDetailsFile  = SvIV(svDeleteDetailsFile) != 0;

    extWrapper->CreateDataEx(kbID,
                             metadataXML,
                             datastreamID,
                             legend,
                             dynamicLegend,
                             treeViewObject,
                             value,
                             dataDetails,
                             areDetailsInFile,
                             dynamicTableSchema,
                             logLimitInDays,
                             deleteDetailsFile,
                             NQCALLEDFROM);

    WRAPPER_EPILOG_SV
}


/* _ExtWrapper_CreateEvent
 *
 * Create an event.
 *
 * Parameters:
 *   svExtWrapper         - The NQExtWrapper object, wrapped in an SV
 *   svSeverity           - The severity of the event
 *   svShortMessage       - The short message for the event
 *   svActionName         - The name of the action to perform
 *   svTreeViewObject     - The tree view object identifier (name)
 *   svValue              - The value of the data point
 *   svEventDetails       - The event detail message
 *   svEventSource        - The TreeView object that is the event source
 *   svEventID            - The event ID
 *   svAreDetailsInFile   - If true, svDataDetails is a filename
 *   svDeleteDetailsFile  - If true, details file will be deleted after use
 *
 * Returns:
 *   undef
 */
SV *
_ExtWrapper_CreateEvent(
    SV * svExtWrapper,
    SV * svSeverity,
    SV * svShortMessage,
    SV * svActionName,
    SV * svTreeViewObject,
    SV * svValue,
    SV * svEventDetails,
    SV * svEventSource,
    SV * svEventID,
    SV * svAreDetailsInFile,
    SV * svDeleteDetailsFile)
{
    WRAPPER_PROLOG_SV("_ExtWrapper_CreateEvent");

    NQExtWrapper * extWrapper = (NQExtWrapper *) SvIV(svExtWrapper);

    ulong  severity           = SvIV(svSeverity);
    char * shortMessage       = SvPV_nolen(svShortMessage);
    char * actionName         = SvPV_nolen(svActionName);
    char * treeViewObject     = SvPV_nolen(svTreeViewObject);
    double value              = SvNV(svValue);
    char * eventDetails       = SvPV_nolen(svEventDetails);
    char * eventSource        = SvPV_nolen(svEventSource);
    ulong  eventID            = SvIV(svEventID);
    bool   areDetailsInFile   = SvIV(svAreDetailsInFile) != 0;
    bool   deleteDetailsFile  = SvIV(svDeleteDetailsFile) != 0;

    extWrapper->CreateEvent(severity,
                            shortMessage,
                            actionName,
                            treeViewObject,
                            value,
                            eventDetails,
                            eventSource,
                            eventID,
                            areDetailsInFile,
                            deleteDetailsFile,
                            NQCALLEDFROM);

    WRAPPER_EPILOG_SV
}


/* _ExtWrapper_CreateEventEx
 *
 * Create an event.
 *
 * Parameters:
 *   svExtWrapper         - The NQExtWrapper object, wrapped in an SV
 *   svKBID               - A KB element identifier
 *   svMetadataXML        - Reserved for future use
 *   svSeverity           - The severity of the event
 *   svShortMessage       - The short message for the event
 *   svActionName         - The name of the action to perform
 *   svTreeViewObject     - The tree view object identifier (name)
 *   svValue              - The value of the data point
 *   svEventDetails       - The event detail message
 *   svEventSource        - The TreeView object that is the event source
 *   svEventID            - The event ID
 *   svAreDetailsInFile   - If true, svDataDetails is a filename
 *   svDeleteDetailsFile  - If true, details file will be deleted after use
 *
 * Returns:
 *   undef
 */
SV *
_ExtWrapper_CreateEventEx(
    SV * svExtWrapper,
    SV * svKBID,
    SV * svMetadataXML,
    SV * svSeverity,
    SV * svShortMessage,
    SV * svActionName,
    SV * svTreeViewObject,
    SV * svValue,
    SV * svEventDetails,
    SV * svEventSource,
    SV * svEventID,
    SV * svAreDetailsInFile,
    SV * svDeleteDetailsFile)
{
    WRAPPER_PROLOG_SV("_ExtWrapper_CreateEvent");

    NQExtWrapper * extWrapper = (NQExtWrapper *) SvIV(svExtWrapper);

    char * kbID               = SvPV_nolen(svKBID);
    char * metadataXML        = SvPV_nolen(svMetadataXML);
    ulong  severity           = SvIV(svSeverity);
    char * shortMessage       = SvPV_nolen(svShortMessage);
    char * actionName         = SvPV_nolen(svActionName);
    char * treeViewObject     = SvPV_nolen(svTreeViewObject);
    double value              = SvNV(svValue);
    char * eventDetails       = SvPV_nolen(svEventDetails);
    char * eventSource        = SvPV_nolen(svEventSource);
    ulong  eventID            = SvIV(svEventID);
    bool   areDetailsInFile   = SvIV(svAreDetailsInFile) != 0;
    bool   deleteDetailsFile  = SvIV(svDeleteDetailsFile) != 0;

    extWrapper->CreateEventEx(kbID,
                              metadataXML,
                              severity,
                              shortMessage,
                              actionName,
                              treeViewObject,
                              value,
                              eventDetails,
                              eventSource,
                              eventID,
                              areDetailsInFile,
                              deleteDetailsFile,
                              NQCALLEDFROM);

    WRAPPER_EPILOG_SV
}


/* _ExtWrapper_ExportData
 *
 * Export data, so that it can be imported on a later iteration of the job.
 *
 * Parameters:
 *   svExtWrapper  - The NQExtWrapper object, wrapped in an SV
 *   svExportKey   - The key under which the data should be stored
 *   svExportValue - The data to store
 *
 * Returns:
 *   undef
 */
SV *
_ExtWrapper_ExportData(
    SV * svExtWrapper,
    SV * svExportKey,
    SV * svExportValue)
{
    WRAPPER_PROLOG_SV("_ExtWrapper_ExportData");

    NQExtWrapper * extWrapper = (NQExtWrapper *) SvIV(svExtWrapper);

    char * exportKey   = SvPV_nolen(svExportKey);
    char * exportValue = SvPV_nolen(svExportValue);

    extWrapper->ExportData(exportKey,
                           exportValue,
                           NQCALLEDFROM);

    WRAPPER_EPILOG_SV
}


/* _ExtWrapper_ExportHugeData
 *
 * Export a large amount of data, so that it can be imported on a later
 * iteration of the job.
 *
 * Parameters:
 *   svExtWrapper  - The NQExtWrapper object, wrapped in an SV
 *   svExportKey   - The key under which the data should be stored
 *   svExportValue - The data to store
 *
 * Returns:
 *   undef
 */
SV *
_ExtWrapper_ExportHugeData(
    SV * svExtWrapper,
    SV * svExportKey,
    SV * svExportValue)
{
    WRAPPER_PROLOG_SV("_ExtWrapper_ExportHugeData");

    NQExtWrapper * extWrapper = (NQExtWrapper *) SvIV(svExtWrapper);

    char    * exportKey = SvPV_nolen(svExportKey);
    NQValue * nqValue   = NewNQValueFromSV(svExportValue);

    extWrapper->ExportHugeData(exportKey,
                               nqValue,
                               NQCALLEDFROM);
    delete nqValue;

    WRAPPER_EPILOG_SV
}


/* _ExtWrapper_ImportData
 *
 * Import data that was stored using ExportData.
 *
 * Parameters:
 *   svExtWrapper  - The NQExtWrapper object, wrapped in an SV
 *   svImportKey   - The key under which the data is stored
 *
 * Returns:
 *   The data stored under the specified key
 */
SV *
_ExtWrapper_ImportData(
    SV * svExtWrapper,
    SV * svImportKey)
{
    WRAPPER_PROLOG_SV("_ExtWrapper_ImportData");

    NQExtWrapper * extWrapper = (NQExtWrapper *) SvIV(svExtWrapper);

    char * importKey = SvPV_nolen(svImportKey);

    STD_WSTRING str = extWrapper->ImportData(importKey,
                                             NQCALLEDFROM);

    svResult = newSVpv(str.c_str(), str.length());

    WRAPPER_EPILOG_SV
}


/* _ExtWrapper_ImportHugeData
 *
 * Import data that was stored using ExportData.
 *
 * Parameters:
 *   svExtWrapper  - The NQExtWrapper object, wrapped in an SV
 *   svImportKey   - The key under which the data is stored
 *
 * Returns:
 *   The data stored under the specified key
 */
SV *
_ExtWrapper_ImportHugeData(
    SV * svExtWrapper,
    SV * svImportKey)
{
    WRAPPER_PROLOG_SV("_ExtWrapper_ImportHugeData");

    NQExtWrapper * extWrapper = (NQExtWrapper *) SvIV(svExtWrapper);

    char * importKey = SvPV_nolen(svImportKey);

    NQValue * nqValue = extWrapper->ImportHugeData(importKey,
                                                   NQCALLEDFROM);

    svResult = NewSVFromNQValue(nqValue);
    delete nqValue;

    WRAPPER_EPILOG_SV
}


/* _ExtWrapper_GetAgentVersion
 *
 * Get the agent version.
 *
 * Parameters:
 *   svExtWrapper - The NQExtWrapper object, wrapped in an SV
 *
 * Returns:
 *   The job ID
 */
SV *
_ExtWrapper_GetAgentVersion(
    SV * svExtWrapper)
{
    WRAPPER_PROLOG_SV("_ExtWrapper_GetAgentVersion");

    NQExtWrapper * extWrapper = (NQExtWrapper *) SvIV(svExtWrapper);

    STD_WSTRING str = extWrapper->GetAgentVersion(NQCALLEDFROM);

    svResult = newSVpv(str.c_str(), str.length());

    WRAPPER_EPILOG_SV
}


/* _ExtWrapper_GetJobID
 *
 * Get the job identifier.
 *
 * Parameters:
 *   svExtWrapper - The NQExtWrapper object, wrapped in an SV
 *
 * Returns:
 *   The job ID
 */
SV *
_ExtWrapper_GetJobID(
    SV * svExtWrapper)
{
    WRAPPER_PROLOG_SV("_ExtWrapper_GetJobID");

    NQExtWrapper * extWrapper = (NQExtWrapper *) SvIV(svExtWrapper);

    long jobID = extWrapper->GetJobID(NQCALLEDFROM);

    svResult = newSViv(jobID);

    WRAPPER_EPILOG_SV
}


/* _ExtWrapper_GetMachineName
 *
 * Get the machine name, as the machine is known to AppManager.
 *
 * Parameters:
 *   svExtWrapper - The NQExtWrapper object, wrapped in an SV
 *
 * Returns:
 *   The job ID
 */
SV *
_ExtWrapper_GetMachineName(
    SV * svExtWrapper)
{
    WRAPPER_PROLOG_SV("_ExtWrapper_GetMachineName");

    NQExtWrapper * extWrapper = (NQExtWrapper *) SvIV(svExtWrapper);

    STD_WSTRING str = extWrapper->GetMachineName(NQCALLEDFROM);

    svResult = newSVpv(str.c_str(), str.length());

    WRAPPER_EPILOG_SV
}


/* _ExtWrapper_GetScriptInterval
 *
 * Get the script interval, in seconds.
 *
 * Parameters:
 *   svExtWrapper - The NQExtWrapper object, wrapped in an SV
 *
 * Returns:
 *   The script interval, in seconds
 */
SV *
_ExtWrapper_GetScriptInterval(
    SV * svExtWrapper)
{
    WRAPPER_PROLOG_SV("_ExtWrapper_GetScriptInterval");

    NQExtWrapper * extWrapper = (NQExtWrapper *) SvIV(svExtWrapper);

    long interval = extWrapper->GetScriptInterval(NQCALLEDFROM);

    svResult = newSViv(interval);

    WRAPPER_EPILOG_SV
}


/* _ExtWrapper_GetSecurityContext
 *
 * Get the security context.
 *
 * Parameters:
 *   svExtWrapper - The NQExtWrapper object, wrapped in an SV
 *   svLabel      - The label for the desired information
 *   svSubLabel   - The sublabel for the desired information
 *
 * Returns:
 *   An array containing the three values associated with the label/sublabel
 */
AV *
_ExtWrapper_GetSecurityContext(
    SV * svExtWrapper,
    SV * svLabel,
    SV * svSubLabel)
{
    WRAPPER_PROLOG_AV("_ExtWrapper_GetSecurityContext");

    NQExtWrapper * extWrapper = (NQExtWrapper *) SvIV(svExtWrapper);

    const char * label    = SvPV_nolen(svLabel);
    const char * sublabel = SvPV_nolen(svSubLabel);

    STD_WSTRING value1, value2, value3;

    extWrapper->GetSecurityContext(label,
                                   sublabel,
                                   value1,
                                   value2,
                                   value3,
                                   NQCALLEDFROM);

    av_push(avResult, newSVpv(value1.c_str(), value1.length()));
    av_push(avResult, newSVpv(value2.c_str(), value2.length()));
    av_push(avResult, newSVpv(value3.c_str(), value3.length()));

    WRAPPER_EPILOG_AV
}


/* _ExtWrapper_GetTempFileName
 *
 * Get the name of a unique temporary file.
 *
 * Parameters:
 *   svExtWrapper     - The NQExtWrapper object, wrapped in an SV
 *   svTempFilePath   - The directory to contain the temporary file
 *   svFileNamePrefix - The base filename prefix
 *   svUniqueID       - A unique ID to use in building the filename
 *
 * Returns:
 *   The full pathname of the temporary file
 */
SV *
_ExtWrapper_GetTempFileName(
    SV * svExtWrapper,
    SV * svTempFilePath,
    SV * svFileNamePrefix,
    SV * svUniqueID)
{
    WRAPPER_PROLOG_SV("_ExtWrapper_GetTempFileName");

    NQExtWrapper * extWrapper = (NQExtWrapper *) SvIV(svExtWrapper);

    char * tempFilePath   = SvPV_nolen(svTempFilePath);
    char * fileNamePrefix = SvPV_nolen(svFileNamePrefix);
    ulong  uniqueID       = SvIV(svUniqueID);

    STD_WSTRING str = extWrapper->GetTempFileName(tempFilePath,
                                                  fileNamePrefix,
                                                  uniqueID,
                                                  NQCALLEDFROM);

    svResult = newSVpv(str.c_str(), str.length());

    WRAPPER_EPILOG_SV
}


/* _ExtWrapper_GetIterationCount
 *
 * Get the current iteration count.
 *
 * Parameters:
 *   svExtWrapper - The NQExtWrapper object, wrapped in an SV
 *
 * Returns:
 *   The iteration count
 */
SV *
_ExtWrapper_GetIterationCount(
    SV * svExtWrapper)
{
    WRAPPER_PROLOG_SV("_ExtWrapper_GetIterationCount");

    NQExtWrapper * extWrapper = (NQExtWrapper *) SvIV(svExtWrapper);

    long iteration = extWrapper->GetIterationCount(NQCALLEDFROM);

    svResult = newSViv(iteration);

    WRAPPER_EPILOG_SV
}


/* _ExtWrapper_PerformCommand
 *
 * Performs a system command and returns the results to the caller
 *
 * Parameters:
 *   svExtWrapper - The NQExtWrapper object, wrapped in an SV
 *   svCommandAndArgs - The command and any arguments
 *   svIncludeStderr - Include output written to stderr?
 *   svWriteResultsToFile - Write output to file?
 *   svEncryptInLogFile - Encrypt command string in log file?
 *   svWorkingDirectory - Directory in which command should be run
 *   svEnvironmentVariables - A list of environment variables
 *
 * Returns:
 *   The results of written to stdout (and possibly stderr) by
 #   the command, or the name of a file containing the results
 */
SV *
_ExtWrapper_PerformCommand(
    SV * svExtWrapper,
    SV * svCommandAndArgs,
    SV * svIncludeStderr,
    SV * svWriteResultsToFile,
    SV * svEncryptInLogFile,
    SV * svWorkingDirectory,
    SV * svEnvironmentVariables)
{
    WRAPPER_PROLOG_SV("_ExtWrapper_PerformCommand");

    NQExtWrapper * extWrapper = (NQExtWrapper *) SvIV(svExtWrapper);

    char * commandAndArgs      = SvPV_nolen(svCommandAndArgs);
    bool   bIncludeStderr      = SvIV(svIncludeStderr) != 0;
    bool   bWriteResultsToFile = SvIV(svWriteResultsToFile) != 0;
    bool   bEncryptInLogFile   = SvIV(svEncryptInLogFile) != 0;
    char * workingDirectory    = SvPV_nolen(svWorkingDirectory);

	NQStringList environmentVars;

    if (! IsUndef(svEnvironmentVariables)) {
        if (! SvROK(svEnvironmentVariables)) {
            NQAssertionFailed assertionFailed("The environmentVariables parameter passed to "
                                              "PerformCommand must be either undef or a "
                                              "reference to an array of strings.");
            throw assertionFailed;
        }

        I32 type = SvTYPE(SvRV(svEnvironmentVariables));

        if (type != SVt_PVAV) {
            NQAssertionFailed assertionFailed("The environmentVariables parameter passed to "
                                              "PerformCommand must be either undef or a "
                                              "reference to an array of strings.");
            throw assertionFailed;
        }

        AV * av = (AV *) SvRV(svEnvironmentVariables);
        FillInNQStringListFromAV(environmentVars, av);
	}

    STD_WSTRING results = extWrapper->PerformCommand(
            commandAndArgs,
            bIncludeStderr,
            bWriteResultsToFile,
            bEncryptInLogFile,
            workingDirectory,
            &environmentVars,
            NQCALLEDFROM);

    svResult = newSVpv(results.c_str(), results.length());

    WRAPPER_EPILOG_SV
}

/* _ExtWrapper_StartBackgroundProcess
 *
 * Starts a background process
 *
 * Parameters:
 *   svExtWrapper - The NQExtWrapper object, wrapped in an SV
 *   svExecutableName - The absolute filename of the executable
 *   svParameters - Parameters for the executable
 *   svEncryptInLogFile - Encrypt command string in log file?
 *   svWorkingDirectory - Directory in which command should be run
 *   svEnvironmentVariables - A list of environment variables
 *
 * Returns:
 *   undef
 */
SV *
_ExtWrapper_StartBackgroundProcess(
    SV * svExtWrapper,
    SV * svExecutableName,
    SV * svParameters,
    SV * svEncryptInLogFile,
    SV * svWorkingDirectory,
    SV * svEnvironmentVariables)
{
    WRAPPER_PROLOG_SV("_ExtWrapper_StartBackgroundProcess");

    NQExtWrapper * extWrapper = (NQExtWrapper *) SvIV(svExtWrapper);

    char * executableName    = SvPV_nolen(svExecutableName);
    char * parameters        = SvPV_nolen(svParameters);
    bool   bEncryptInLogFile = SvIV(svEncryptInLogFile) != 0;
    char * workingDirectory    = SvPV_nolen(svWorkingDirectory);

    NQStringList environmentVars;

    if (! IsUndef(svEnvironmentVariables)) {
        if (! SvROK(svEnvironmentVariables)) {
            NQAssertionFailed assertionFailed("The environmentVariables parameter passed to "
                                              "StartBackgroundProcess must be either undef or a "
                                              "reference to an array of strings.");
            throw assertionFailed;
        }

        I32 type = SvTYPE(SvRV(svEnvironmentVariables));

        if (type != SVt_PVAV) {
            NQAssertionFailed assertionFailed("The environmentVariables parameter passed to "
                                              "StartBackgroundProcess must be either undef or a "
                                              "reference to an array of strings.");
            throw assertionFailed;
        }

        AV * av = (AV *) SvRV(svEnvironmentVariables);
        FillInNQStringListFromAV(environmentVars, av);
	}

    extWrapper->StartBackgroundProcess(
        executableName,
        parameters,
        bEncryptInLogFile,
        workingDirectory,
        &environmentVars,
        NQCALLEDFROM);

    WRAPPER_EPILOG_SV
}

/* _ExtWrapper_Trace
 *
 * Writes a trace message to the trace file.
 *
 * Parameters:
 *   svExtWrapper - The NQExtWrapper object, wrapped in an SV
 *   svTrace      - The text to write to the trace file
 *
 * Returns:
 *   undef
 */
SV *
_ExtWrapper_Trace(
    SV * svExtWrapper,
    SV * svTrace)
{
    WRAPPER_PROLOG_SV("_ExtWrapper_Trace");

    NQExtWrapper * extWrapper = (NQExtWrapper *) SvIV(svExtWrapper);

    const char * trace = SvPV_nolen(svTrace);

    extWrapper->Trace(trace,
                      NQCALLEDFROM);

    WRAPPER_EPILOG_SV
}

}
