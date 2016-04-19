//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef NQExtWrapper_H_INCLUDED
#define NQExtWrapper_H_INCLUDED

#include "NQPortableTypes.h"
#include "NQValue.h"
#include "NQDebugUtilities.h"

class NQAMEnvironment;
class NQBaseMO;

//---------------------------------------------------------------------------
//
// This class is a wrapper for the NQExt functions of the Windows MC or
// UNIX Agent.  By invoking the NQExt functions indirectly through this
// object:
//
// - it will be easier for you to write cross-platform modules
// - you can run the module outside the AppManager environment
//
//---------------------------------------------------------------------------

class NQExtWrapper
{
    friend class NQBaseMO;

public:
    virtual ~NQExtWrapper();

    //---------------------------------------------------------------------------
    //
    // The following two parameters are used in many functions in this class.
    //
    // - fromFile
    //     The name of the source code file from which the function was called.
    // - fromLine
    //     The line number within that file.
    //
    // Notes:
    //   For convenience, you may use the NQCALLEDFROM macro for the last two
    //   parameters.  The macro expands to "__FILE__, __LINE__".
    //
    //---------------------------------------------------------------------------

    //---------------------------------------------------------------------------
    //
    // This function sets a pointer to the COM NQExt object.  This function
    // is only called when running on Windows.
    //
    //---------------------------------------------------------------------------

    virtual
    void
    SetNQExtPointer(
        void *       nqextPointer,
        const char * fromFile = NULL,
        int          fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::AbortScript.
    //
    // Parameters:
    // - treeViewObject
    //     The type and name of the TreeView object that is currently being 
    //     processed.  This string should be of the form: "OBJECT_TYPE = name".
    // - abortMessage
    //     An explanation of why the job is being stopped.
    // - severity
    //     The severity level for the event.
    // - raiseError
    //     Should the status of the job be set to "Error"?
    // - kbID
    //     A KB element identifier.
    // - metadataXML
    //     Reserved for future use.
    //
    // Notes:
    //   Both the Windows MC and UNIX Agent set the severity to 10 if
    //   raiseError is true, no matter what value you pass in.
    //
    //   The Windows MC sets the severity to the value of a registry
    //   entry if raiseError is false.  The default value of this registry
    //   entry is 40.
    //
    //---------------------------------------------------------------------------

    virtual
    void
    AbortScript(
        const _TCHAR *  treeViewObject,
        const _TCHAR *  abortMessage,
        unsigned long   severity,
        bool            raiseError,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    virtual
    void
    AbortScriptEx(
        const _TCHAR *  kbID,
        const _TCHAR *  metadataXML,
        const _TCHAR *  treeViewObject,
        const _TCHAR *  abortMessage,
        unsigned long   severity,
        bool            raiseError,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::CreateData.
    //
    // Parameters:
    // - datastreamID
    //     An identifier for the datastream which must be unique for all of the 
    //     TreeView objects on which the KS was dropped.  The identifier for a 
    //     given datastream must be the same for each iteration of the job.
    // - legend
    //     A more human-friendly string that describes the datastream.
    //     AppManager only uses the first 128 characters of this parameter.
    // - dynamicLegend
    //     A longer, more descriptive string describing the datastream.
    // - treeViewObject
    //     The type and name of the TreeView object that is currently being 
    //     processed.  This string should be of the form: "OBJECT_TYPE = name".
    // - value
    //     The value for the datastream.
    // - dataDetails
    //     Detailed data for the datastream.  This can be either a free-formatted
    //     string or it can be an XML representation of one or more tables.
    //     See NQDetailsTable.h for classes to help build the XML representation.
    // - areDetailsInFile
    //     True if "dataDetails" is the name of a file containing the detailed
    //     data.
    // - dynamicTableSchema
    //     XML schema for dynamic table creation in RDB.
    // - logLimitInDays
    //     The number of days to keep this datastream in the database.  A value
    //     of -1 indicates that the datastream should always be kept in the
    //     database.
    // - deleteDetailsFile
    //     If true, this function will delete the file containing the detailed
    //     data.
    // - kbID
    //     A KB element identifier.
    // - metadataXML
    //     Reserved for future use.
    //
    //---------------------------------------------------------------------------

    virtual
    void
    CreateData(
        const _TCHAR *  datastreamID,
        const _TCHAR *  legend,
        const _TCHAR *  dynamicLegend,
        const _TCHAR *  treeViewObject,
        double          value,
        const _TCHAR *  dataDetails,
        bool            areDetailsInFile,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    virtual
    void
    CreateDataEx(
        const _TCHAR *  kbID,
        const _TCHAR *  metadataXML,
        const _TCHAR *  datastreamID,
        const _TCHAR *  legend,
        const _TCHAR *  dynamicLegend,
        const _TCHAR *  treeViewObject,
        double          value,
        const _TCHAR *  dataDetails,
        bool            areDetailsInFile,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    virtual
    void
    CreateData(
        const _TCHAR *  datastreamID,
        const _TCHAR *  legend,
        const _TCHAR *  dynamicLegend,
        const _TCHAR *  treeViewObject,
        double          value,
        const _TCHAR *  dataDetails,
        bool            areDetailsInFile,
        const _TCHAR *  dynamicTableSchema,
        long            logLimitInDays,
        bool            deleteDetailsFile,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    virtual
    void
    CreateDataEx(
        const _TCHAR *  kbID,
        const _TCHAR *  metadataXML,
        const _TCHAR *  datastreamID,
        const _TCHAR *  legend,
        const _TCHAR *  dynamicLegend,
        const _TCHAR *  treeViewObject,
        double          value,
        const _TCHAR *  dataDetails,
        bool            areDetailsInFile,
        const _TCHAR *  dynamicTableSchema,
        long            logLimitInDays,
        bool            deleteDetailsFile,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::CreateEvent.
    //
    // Parameters:
    // - severity
    //     The severity level of the event.
    // - shortMessage
    //     A string containing the text for the short message for the event.
    // - actionName
    //     A string containing the value of the action name for the KS.
    // - treeViewObject
    //     The type and name of the TreeView object that is currently being 
    //     processed.  This string should be of the form: "OBJECT_TYPE = name".
    // - value
    //     Not used.  Set to 0.0.
    // - eventDetails
    //     Detailed data for the event.  This can be either a free-formatted
    //     string or it can be an XML representation of one or more tables.
    //     See NQDetailsTable.h for classes to help build the XML representation.
    // - eventSource
    //     Reserved for future use.  Set to "".
    // - eventID
    //     Reserved for future use.  Set to 0.
    // - areDetailsInFile
    //     True if "eventDetails" is the name of a file containing the event
    //     details.
    // - deleteDetailsFile
    //     If true, this function will delete the file containing the event 
    //     details.
    // - kbID
    //     A KB element identifier.
    // - metadataXML
    //     Reserved for future use.
    //
    //---------------------------------------------------------------------------

    virtual
    void
    CreateEvent(
        unsigned long   severity,
        const _TCHAR *  shortMessage,
        const _TCHAR *  actionName,
        const _TCHAR *  treeViewObject,
        double          value,
        const _TCHAR *  eventDetails,
        const _TCHAR *  eventSource,
        unsigned long   eventID,
        bool            areDetailsInFile,
        bool            deleteDetailsFile = true,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    virtual
    void
    CreateEventEx(
        const _TCHAR *  kbID,
        const _TCHAR *  metadataXML,
        unsigned long   severity,
        const _TCHAR *  shortMessage,
        const _TCHAR *  actionName,
        const _TCHAR *  treeViewObject,
        double          value,
        const _TCHAR *  eventDetails,
        const _TCHAR *  eventSource,
        unsigned long   eventID,
        bool            areDetailsInFile,
        bool            deleteDetailsFile = true,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::ExportData.
    //
    // Parameters:
    // - exportKey
    //     A string that is a key for the exported value.  This key must be used 
    //     to retrieve the value.
    // - exportValue
    //     A string value that will be exported.
    //     
    // Notes:
    //   The Windows MC allows values to be exported and imported between jobs,
    //   but the UNIX Agent does not.
    //
    //---------------------------------------------------------------------------

    virtual
    void
    ExportData(
        const _TCHAR *  exportKey,
        const _TCHAR *  exportValue,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::ExportHugeData_pl.
    //
    // Parameters:
    // - exportKey
    //     A string that is a key for the exported value.  This key must be used 
    //     to retrieve the value.
    // - exportValue
    //     An NQValue object whose value will be exported.
    //     
    // Notes:
    //   Although the Windows MC does not support this function, the
    //   NQExtWrapper class does support it, so that you can use this function
    //   on either Windows or Unix.
    //
    //---------------------------------------------------------------------------

    virtual
    void
    ExportHugeData(
        const _TCHAR *  exportKey,
        NQValue *       exportValue,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::IterationCount.
    //
    //---------------------------------------------------------------------------

    virtual
    long
    GetIterationCount(
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::GetJobID.
    //
    //---------------------------------------------------------------------------

    virtual
    long
    GetJobID(
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::GetMachName.
    //
    //---------------------------------------------------------------------------

    virtual
    STD_WSTRING 
    GetMachineName(
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::GetScriptInterval.
    //
    //---------------------------------------------------------------------------

    virtual
    long
    GetScriptInterval(
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::GetSecurityContext.
    //
    // Parameters:
    // - label
    //     A string that is a first-level key for the security context.
    // - sublabel
    //     A string that is a second-level key for the security context.
    // - value1
    //     If successful, on return from this function, this parameter
    //     will be set to the value of the "Val1" field of the security context.
    // - value2
    //     If successful, on return from this function, this parameter
    //     will be set to the value of the "Val2" field of the security context.
    // - value3
    //     If successful, on return from this function, this parameter
    //     will be set to the value of the "Val3" field of the security context.
    //
    //---------------------------------------------------------------------------

    virtual
    void
    GetSecurityContext(
        const _TCHAR *  label,
        const _TCHAR *  sublabel,
        STD_WSTRING  &  value1,
        STD_WSTRING  &  value2,
        STD_WSTRING  &  value3,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::GetTempFileName.
    //
    // Parameters:
    // - tempFilePath
    //     The directory in which the temp file will reside.
    // - fileNamePrefix
    //     A prefix for the file name of the temp file.
    // - uniqueID
    //     A unique identifier that is used to generate a suffix for the
    //     file name of the temp file.
    //
    //---------------------------------------------------------------------------

    virtual
    STD_WSTRING 
    GetTempFileName(
        const _TCHAR *  tempFilePath,
        const _TCHAR *  fileNamePrefix,
        unsigned long   uniqueID,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::GetVersion.
    //
    //---------------------------------------------------------------------------

    virtual
    STD_WSTRING 
    GetAgentVersion(
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::ImportData.
    //
    // Parameters:
    // - importKey
    //     A string that is a key for value to import.
    //     
    // Notes:
    //   If a value with the specified key has not yet been exported for the job,
    //   an empty string is returned.
    //
    //   The Windows MC allows values to be exported and imported between jobs,
    //   but the UNIX Agent does not.
    //
    //---------------------------------------------------------------------------

    virtual
    STD_WSTRING 
    ImportData(
        const _TCHAR *  importKey,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::ImportHugeData_pl.
    //
    // Parameters:
    // - importKey
    //     A string that is a key for value to import.
    //     
    // Returns:
    // - A dynamically allocated NQValue object.  The caller is responsible
    //   for deleting it.
    //
    // Notes:
    //   If a value with the specified key has not yet been exported for the job,
    //   an NQValue object with a value of the empty string is returned.
    //
    //   Although the Windows MC does not support this function, the
    //   NQExtWrapper class does support it, so that you can use this function
    //   on either Windows or Unix.
    //
    //---------------------------------------------------------------------------

    virtual
    NQValue *
    ImportHugeData(
        const _TCHAR *  importKey,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::ExecCmd on Unix.  There is no equivalent in
    // NQExt on Windows.
    //
    // It performs a command and returns the output that was written to
    // stdout and optionally stderr.
    //
    // Parameters:
    // - commandAndArgs
    //     The command and any arguments that it requires.
    // - bIncludeStderr
    //     Indicates whether the results should include what was written to
    //     stderr.
    // - bWriteResultsToFile
    //     If true, indicates that the output to stdout and/or stderr should be
    //     written to a file.  If so, the return value will be the name of 
    //     the file containing the output.  The caller is responsible for
    //     deleting the file.  If false, the return value will be 
    //     the output that was written to stdout and optionally stderr.
    // - bEncryptInLogFile
    //     The string used to perform the command will be written to the log file 
    //     using the Trace function.  This parameter determines whether that 
    //     string can be written in plain text or if it should be encrypted.
    // - workingDirectory
    //     The directory from which the command should be run.
    // - environmentVariables
    //     A list of strings containing the environment variables that should
    //     be set for the command.  Each string should be of the form:
    //     NAME=VALUE.
    //
    // Returns:
    //   A string containing the results written to stdout (and possibly stderr),
    //   or the name of a file containing the results.
    //
    //---------------------------------------------------------------------------

    virtual
    STD_WSTRING
    PerformCommand(
        const _TCHAR *  commandAndArgs,
        bool            bIncludeStderr = true,
        bool            bWriteResultsToFile = false,
        bool            bEncryptInLogFile = false,
        const _TCHAR *  workingDirectory = _T("."),
        NQStringList *  environmentVariables = NULL,
        const char *    fromFile = NULL,
        int             fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::ExecCmd on Unix.  There is no equivalent in
    // NQExt on Windows.
    //
    // It starts a background process.  Output from this process cannot be
    // directly captured and returned to the caller.
    //
    // Parameters:
    // - executableName
    //     The absolute path name of the executable, including any file
    //     extension.
    // - parameters
    //     The parameters that should be passed to the executable.
    // - bEncryptInLogFile
    //     The string used to create the process will be written to the log file 
    //     using the Trace function.  This parameter determines whether that 
    //     string can be written in plain text or if it should be encrypted.
    // - workingDirectory
    //     The directory from which the executable should be run.
    // - environmentVariables
    //     A list of strings containing the environment variables that should
    //     be set for the command.  Each string should be of the form:
    //     NAME=VALUE.
    //
    //---------------------------------------------------------------------------

    virtual
    void
    StartBackgroundProcess(
        const _TCHAR *  executableName,
        const _TCHAR *  parameters,
        bool            bEncryptInLogFile = false,
        const _TCHAR *  workingDirectory = _T("."),
        NQStringList *  environmentVariables = NULL,
        const char *    fromFile = NULL,
        int             fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::QTrace on Windows and NQExt::WriteLog on Unix.
    //
    // Parameters:
    // - traceData
    //     The data to be written to the trace file on Windows or log file 
    //     on Unix.
    //
    //---------------------------------------------------------------------------

    virtual
    void
    Trace(
        const _TCHAR *  traceData,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // The following functions work only on Windows.  They will assert if
    // called on UNIX.
    //
    //---------------------------------------------------------------------------

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::DataHeader.
    //
    // Parameters:
    // - legend
    //     A more human-friendly string that describes the datastream.
    //     AppManager only uses the first 128 characters of this parameter.
    // - datastreamID
    //     An identifier for the datastream which must be unique for all of the 
    //     TreeView objects on which the KS was dropped.  The identifier for a 
    //     given datastream must be the same for each iteration of the job.
    // - treeViewObject
    //     The type and name of the TreeView object that is currently being 
    //     processed.  This string should be of the form: "OBJECT_TYPE = name".
    //
    //---------------------------------------------------------------------------

    virtual
    void
    DataHeader(
        const _TCHAR *  legend,
        const _TCHAR *  datastreamID,
        const _TCHAR *  treeViewObject = NULL,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::DataLog.
    //
    // Parameters:
    // - datastreamID
    //     An identifier for the datastream which must be unique for all of the 
    //     TreeView objects on which the KS was dropped.  The identifier for a 
    //     given datastream must be the same for each iteration of the job.
    // - value
    //     The value for the datastream.
    // - dataDetails
    //     Detailed data for the datastream.  This can be either a free-formatted
    //     string or it can be an XML representation of one or more tables.
    //     See NQDetailsTable.h for classes to help build the XML representation.
    //
    // Notes:
    //   If the length of dataDetails is greater than 32K, the dataDetails 
    //   will be written to a temporary file and LongDataLog will be called 
    //   with the name of that file, so that you do not have to check the length
    //   of dataDetails in your code.
    //
    //---------------------------------------------------------------------------

    virtual
    void
    DataLog(
        const _TCHAR *  datastreamID,
        double          value,
        const _TCHAR *  dataDetails,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::DynaCollectData.
    //
    // Parameters:
    // - datastreamID
    //     An identifier for the datastream which must be unique for all of the 
    //     TreeView objects on which the KS was dropped.  The identifier for a 
    //     given datastream must be the same for each iteration of the job.
    // - legend
    //     A more human-friendly string that describes the datastream.
    //     AppManager only uses the first 128 characters of this parameter.
    // - dynamicLegend
    //     A longer, more descriptive string describing the datastream.
    // - treeViewObject
    //     The type and name of the TreeView object that is currently being 
    //     processed.  This string should be of the form: "OBJECT_TYPE = name".
    // - value
    //     The value for the datastream.
    // - dataDetails
    //     Detailed data for the datastream.  This can be either a free-formatted
    //     string or it can be an XML representation of one or more tables.
    //     See NQDetailsTable.h for classes to help build the XML representation.
    // - areDetailsInFile
    //     True if "dataDetails" is the name of a file containing the detailed
    //     data.
    // - dynamicTableSchema
    //     XML schema for dynamic table creation in RDB.
    // - logLimitInDays
    //     The number of days to keep this datastream in the database.  A value
    //     of -1 indicates that the datastream should always be kept in the
    //     database.
    // - lowWatermark
    //     Low watermark for the datastream.
    // - highWatermark
    //     High watermark for the datastream.
    // - deleteDetailsFile
    //     If true, this function will delete the file containing the detailed
    //     data.
    // - logOnHeaderCreate
    //     If true, this function logs a data point when a data header 
    //     is created.
    //
    //---------------------------------------------------------------------------

    virtual
    bool
    DynaCollectData(
        const _TCHAR *  datastreamID,
        const _TCHAR *  legend,
        const _TCHAR *  dynamicLegend,
        const _TCHAR *  treeViewObject,
        double          value,
        const _TCHAR *  dataDetails,
        bool            areDetailsInFile,
        const _TCHAR *  dynamicTableSchema = NULL,
        long            logLimitInDays = -1,
        double          lowWatermark = -1.0,
        double          highWatermark = -1.0,
        bool            deleteDetailsFile = true,
        bool            logOnHeaderCreate = true,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::DynaDataLog.
    //
    // Parameters:
    // - datastreamID
    //     An identifier for the datastream which must be unique for all of the 
    //     TreeView objects on which the KS was dropped.  The identifier for a 
    //     given datastream must be the same for each iteration of the job.
    // - legend
    //     A more human-friendly string that describes the datastream.
    //     AppManager only uses the first 128 characters of this parameter.
    // - value
    //     The value for the datastream.
    // - dataDetails
    //     Detailed data for the datastream.  This can be either a free-formatted
    //     string or it can be an XML representation of one or more tables.
    //     See NQDetailsTable.h for classes to help build the XML representation.
    // - treeViewObject
    //     The type and name of the TreeView object that is currently being 
    //     processed.  This string should be of the form: "OBJECT_TYPE = name".
    //
    // Notes:
    //   If the length of dataDetails is greater than 32K, the dataDetails 
    //   will be written to a temporary file and LongDynaDataLog will be called
    //   with the name of that file, so that you do not have to check the length
    //   of dataDetails in your code.
    //
    //---------------------------------------------------------------------------

    virtual
    bool
    DynaDataLog(
        const _TCHAR *  datastreamID,
        const _TCHAR *  legend,
        double          value,
        const _TCHAR *  dataDetails,
        const _TCHAR *  treeViewObject = NULL,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::LongDataLog.
    //
    // Parameters:
    // - datastreamID
    //     An identifier for the datastream which must be unique for all of the 
    //     TreeView objects on which the KS was dropped.  The identifier for a 
    //     given datastream must be the same for each iteration of the job.
    // - value
    //     The value for the datastream.
    // - dataDetailsFileName
    //     The name of a file containing the data details.
    // - deleteDetailsFile
    //     If true, this function will delete the file containing the detailed
    //     data.
    //
    //---------------------------------------------------------------------------

    virtual
    void
    LongDataLog(
        const _TCHAR *  datastreamID,
        double          value,
        const _TCHAR *  dataDetailsFileName,
        bool            deleteDetailsFile = true,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::LongDynaDataLog.
    //
    // Parameters:
    // - datastreamID
    //     An identifier for the datastream which must be unique for all of the 
    //     TreeView objects on which the KS was dropped.  The identifier for a 
    //     given datastream must be the same for each iteration of the job.
    // - legend
    //     A more human-friendly string that describes the datastream.
    //     AppManager only uses the first 128 characters of this parameter.
    // - value
    //     The value for the datastream.
    // - dataDetailsFileName
    //     The name of a file containing the data details.
    // - deleteDetailsFile
    //     If true, this function will delete the file containing the detailed
    //     data.
    // - treeViewObject
    //     The type and name of the TreeView object that is currently being 
    //     processed.  This string should be of the form: "OBJECT_TYPE = name".
    //
    //---------------------------------------------------------------------------

    virtual
    bool
    LongDynaDataLog(
        const _TCHAR *  datastreamID,
        const _TCHAR *  legend,
        double          value,
        const _TCHAR *  dataDetailsFileName,
        bool            deleteDetailsFile = true,
        const _TCHAR *  treeViewObject = NULL,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::MCAbort.
    //
    // Parameters:
    // - treeViewObject
    //     The type and name of the TreeView object that is currently being 
    //     processed.  This string should be of the form: "OBJECT_TYPE = name".
    // - abortMessage
    //     An explanation of why the job is being stopped.
    // - severity
    //     The severity level for the event.
    // - raiseEvent
    //     Indicates whether an event should be created.
    // - raiseError
    //     Should the status of the job be set to "Error"?
    //
    //---------------------------------------------------------------------------

    virtual
    void
    MCAbort(
        const _TCHAR *  treeViewObject,
        const _TCHAR *  abortMessage,
        unsigned long   severity,
        bool            raiseEvent,
        bool            raiseError,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::MCEnterCS.
    //
    //---------------------------------------------------------------------------

    virtual
    long
    MCEnterCS(
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::MCExitCS.
    //
    //---------------------------------------------------------------------------

    virtual
    void
    MCExitCS(
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::MCGetMOID.
    //
    // Parameters:
    // - programID
    //     A version-independent MO program ID
    // - version
    //     A KS version string
    //
    //---------------------------------------------------------------------------

    virtual
    STD_WSTRING 
    MCGetMOID(
        const _TCHAR *  programID,
        const _TCHAR *  version,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::NQSleep.
    //
    // Parameters:
    // - millisecondsToSleep
    //     The number of milliseconds to sleep.
    // - noAbort
    //     A value of true indicates that sleep should not be aborted under
    //     any circumstance.
    //
    //---------------------------------------------------------------------------

    virtual
    long
    NQSleep(
        unsigned long   millisecondsToSleep,
        bool            noAbort = false,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::MCVersion.
    //
    // Parameters:
    // - whichDll
    //     The MO component file name.
    // - fullpath
    //     If true, "whichDll" includes the directory in which the component
    //     resides.  If false, the component's location is relative to the
    //     AppManager\bin directory.
    //
    //---------------------------------------------------------------------------

    virtual
    STD_WSTRING 
    MCVersion(
        const _TCHAR *  whichDll,
        bool            fullpath = false,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::MSActions.
    //
    // Parameters:
    // - severity
    //     The severity level of the event.
    // - shortMessage
    //     A string containing the text for the short message for the event.
    // - actionName
    //     A string containing the value of the action name for the KS.
    // - treeViewObject
    //     The type and name of the TreeView object that is currently being 
    //     processed.  This string should be of the form: "OBJECT_TYPE = name".
    // - detailedMessage
    //     Detailed data for the event.  This can be either a free-formatted
    //     string or it can be an XML representation of one or more tables.
    //     See NQDetailsTable.h for classes to help build the XML representation.
    // - value
    //     The current value to raise an event.
    //
    // Notes:
    //   If the length of detailedMessage is greater than 32K, the 
    //   detailedMessage will be written to a temporary file and MCLongActions 
    //   will be called with the name of that file, so that you do not have to 
    //   check the length of detailedMessage in your code.
    //
    //---------------------------------------------------------------------------

    virtual
    void
    MSActions(
        unsigned long   severity,
        const _TCHAR *  shortMessage,
        const _TCHAR *  actionName,
        const _TCHAR *  treeViewObject,
        const _TCHAR *  detailedMessage,
        double          value = 0.0,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::MSLongActions.
    //
    // Parameters:
    // - severity
    //     The severity level of the event.
    // - shortMessage
    //     A string containing the text for the short message for the event.
    // - actionName
    //     A string containing the value of the action name for the KS.
    // - treeViewObject
    //     The type and name of the TreeView object that is currently being 
    //     processed.  This string should be of the form: "OBJECT_TYPE = name".
    // - detailedMessageFile
    //     The name of a file containing the detailed data for the event.
    // - deleteDetailedMessageFile
    //     If true, this function will delete the file containing the detailed
    //     data.
    // - value
    //     The current value to raise an event.
    //
    //---------------------------------------------------------------------------

    virtual
    void
    MSLongActions(
        unsigned long   severity,
        const _TCHAR *  shortMessage,
        const _TCHAR *  actionName,
        const _TCHAR *  treeViewObject,
        const _TCHAR *  detailedMessageFile,
        bool            deleteDetailedMessageFile = true,
        double          value = 0.0,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::DictionaryInsertValue.
    //
    // Parameters:
    // - name
    //     A key for the value to be added to the dictionary.
    // - value
    //     The value to insert into the dictionary.
    //
    //---------------------------------------------------------------------------

    virtual
    long
    DictionaryInsertValue(
        const _TCHAR *  name,
        const _TCHAR *  value,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::DictionaryRetrieveValue.
    //
    // Parameters:
    // - name
    //     A key for the value to be retrieved from the dictionary.
    //
    // Notes:
    //   If the key is not in the dictionary, an empty string is returned.
    //
    //---------------------------------------------------------------------------

    virtual
    STD_WSTRING
    DictionaryRetrieveValue(
        const _TCHAR *  name,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::DictionaryRetrieveAllValues.
    //
    // Parameters:
    // - values
    //     A map into which all of the <key, value> pairs retrieved from the
    //     dictionary will be added.
    //
    // Notes:
    //   Any existing contents of the map are removed when this function is
    //   called.
    //
    //---------------------------------------------------------------------------

    virtual
    void
    DictionaryRetrieveAllValues(
        NQMapValue &    values,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::DictionaryRetrieveByPattern.
    //
    // Parameters:
    // - values
    //     A map into which the <key, value> pairs retrieved from the
    //     dictionary will be added.
    // - pattern
    //     A regular expression for selecting the keys of the values that
    //     should be retrieved.
    //
    // Notes:
    //   Any existing contents of the map are removed when this function is
    //   called.
    //
    //---------------------------------------------------------------------------

    virtual
    void
    DictionaryRetrieveByPattern(
        NQMapValue &    values,
        const _TCHAR *  pattern,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::DictionaryRemoveValue.
    //
    // Parameters:
    // - name
    //     A key for the value to be removed from the dictionary.
    //
    //---------------------------------------------------------------------------

    virtual
    long
    DictionaryRemoveValue(
        const _TCHAR *  name,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::IsMCAction.
    //
    //---------------------------------------------------------------------------

    virtual
    bool
    IsMCAction(
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::IsActionAllow.
    //
    // Parameters:
    // - actionType
    //     Only two values are supported for this parameter:
    //       1 - for rebooting the system
    //       2 - for performing a DOS command
    // - hoursBetweenActions
    //     The amount of elapsed time required between two instances
    //     of the same action type.
    // - errorMessage
    //     A returned error message if the operation fails.
    //
    //---------------------------------------------------------------------------

    virtual
    bool
    IsActionAllowed(
        long            actionType,
        long            hoursBetweenActions,
        STD_WSTRING &   errorMessage,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::MCIsActionRunning.
    //
    // Parameters:
    // - actionName
    //     The name of the action.
    //
    //---------------------------------------------------------------------------

    virtual
    bool
    MCIsActionRunning(
        const _TCHAR *  actionName,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

    //---------------------------------------------------------------------------
    //
    // This function wraps NQExt::CreateProxyEvent.
    //
    // Parameters:
    // - severity
    //     The severity level of the event.
    // - shortMessage
    //     A string containing the text for the short message for the event.
    // - actionName
    //     A string containing the value of the action name for the KS.
    // - treeViewObject
    //     The type and name of the TreeView object that is currently being 
    //     processed.  This string should be of the form: "OBJECT_TYPE = name".
    // - value
    //     Not used.  Set to 0.0.
    // - eventDetails
    //     Detailed data for the event.  This can be either a free-formatted
    //     string or it can be an XML representation of one or more tables.
    //     See NQDetailsTable.h for classes to help build the XML representation.
    // - eventSource
    //     Reserved for future use.  Set to "".
    // - eventID
    //     Reserved for future use.  Set to 0.
    // - areDetailsInFile
    //     True if "eventDetails" is the name of a file containing the event
    //     details.
    // - deleteDetailsFile
    //     If true, this function will delete the file containing the event 
    //     details.
    //
    //---------------------------------------------------------------------------
    
    virtual
    void
        CreateProxyEvent(
        unsigned long   severity,
        const _TCHAR *  shortMessage,
        const _TCHAR *  actionName,
        const _TCHAR *  treeViewObject,
        double          value,
        const _TCHAR *  eventDetails,
        const _TCHAR *  eventSource,
        unsigned long   eventID,
        bool            areDetailsInFile,
        bool            deleteDetailsFile,
        const char *    fromFile = NULL,
        int             fromLine = 0) = 0;

protected:
    NQExtWrapper(
        NQDebugUtilities & debugUtils,
        NQAMEnvironment &  amEnvironment);
    
    //---------------------------------------------------------------------------
    //
    // This function reads in the contents of a file created by PerformCommand.
    //
    // Parameters:
    // - filename
    //     The name of the file.
    // - contents
    //     A string, that upon return, will contain the contents of the file.
    //
    //---------------------------------------------------------------------------

    void
    GetContentsOfFile(
        const STD_WSTRING & filename,
        STD_WSTRING &       contents,
        const char *        fromFile,
        int                 fromLine);

    //---------------------------------------------------------------------------
    //
    // This function builds the dynamic table schema from the data details.
    //
    // Parameters:
    // - dataDetails
    //     The data details.
    //
    // Returns:
    //   A string containing the dynamic table schema, or an empty string if
    //   the data details are not in XML.
    //
    //---------------------------------------------------------------------------

    STD_WSTRING
    GetDynamicTableSchema(
        const _TCHAR *  dataDetails,
        const char *    fromFile,
        int             fromLine);

    //---------------------------------------------------------------------------
    //
    // This function makes sure that a datastream ID is <= 64 characters long.
    //
    // Parameters:
    // - datastreamID
    //     The datastream ID on input
    //
    // Returns:
    //   A datastream ID <= 64 characters long that is guaranteed to be unique.
    //
    //---------------------------------------------------------------------------

    STD_WSTRING
    AdjustDatastreamID(
        const _TCHAR *  datastreamID,
        const char *    fromFile,
        int             fromLine);

    //---------------------------------------------------------------------------
    //
    // This function sets a pointer to the NQBaseMO object.
    //
    //---------------------------------------------------------------------------

    void
    SetNQBaseMOPointer(
        NQBaseMO *   baseMOPointer,
        const char * fromFile = NULL,
        int          fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // Instance variables:
    // - m_debugUtils
    //     A reference to an NQDebugUtilities object.  This object is used
    //     for asserts, tracing, and logging.
    // - m_amEnvironment
    //     A reference to an NQAMEnvironment object.  This object provides a
    //     lot of information about the AppManager environment.
    // - m_baseMO
    //     A pointer to an NQBaseMO object.  The NQExtWrapper object does not
    //     own the NQBaseMO object and should not delete it.
    //
    //---------------------------------------------------------------------------

    NQDebugUtilities & m_debugUtils;
    NQAMEnvironment &  m_amEnvironment;
    NQBaseMO *         m_baseMO;  // no ownership

private:
    //
    // These two functions are intentionally declared private and
    // are not implemented.
    //
    NQExtWrapper(const NQExtWrapper &);
    NQExtWrapper & operator=(const NQExtWrapper &);
};

#endif /* NQExtWrapper_H_INCLUDED */
