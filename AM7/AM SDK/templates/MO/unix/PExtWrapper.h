//------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//------------------------------------------------------------------------------

#ifdef __cplusplus
extern "C" {
#endif

    extern SV * 
    _ExtWrapper_AbortScript(
        SV * svExtWrapper,
        SV * svTreeViewObject,
        SV * svAbortMessage,
        SV * svSeverity,
        SV * svRaiseError);

    extern SV * 
    _ExtWrapper_AbortScriptEx(
        SV * svExtWrapper,
        SV * svKBID,
        SV * svMetadataXML,
        SV * svTreeViewObject,
        SV * svAbortMessage,
        SV * svSeverity,
        SV * svRaiseError);

    extern SV * 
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
        SV * svDeleteDetailsFile);

    extern SV * 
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
        SV * svDeleteDetailsFile);

    extern SV * 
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
        SV * svDeleteDetailsFile);

    extern SV * 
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
        SV * svDeleteDetailsFile);

    extern SV * 
    _ExtWrapper_ExportData(
        SV * svExtWrapper,
        SV * svExportKey,
        SV * svExportValue);

    extern SV * 
    _ExtWrapper_ExportHugeData(
        SV * svExtWrapper,
        SV * svExportKey,
        SV * svExportValue);

    extern SV * 
    _ExtWrapper_ImportData(
        SV * svExtWrapper,
        SV * svImportKey);

    extern SV * 
    _ExtWrapper_ImportHugeData(
        SV * svExtWrapper,
        SV * svImportKey);

    extern SV * 
    _ExtWrapper_GetAgentVersion(
        SV * svExtWrapper);

    extern SV * 
    _ExtWrapper_GetJobID(
        SV * svExtWrapper);

    extern SV * 
    _ExtWrapper_GetMachineName(
        SV * svExtWrapper);

    extern SV * 
    _ExtWrapper_GetScriptInterval(
        SV * svExtWrapper);

    extern AV * 
    _ExtWrapper_GetSecurityContext(
        SV * svExtWrapper,
        SV * svLabel,
        SV * svSubLabel);

    extern SV * 
    _ExtWrapper_GetTempFileName(
        SV * svExtWrapper,
        SV * svTempFilePath,
        SV * svFileNamePrefix,
        SV * svUniqueID);

    extern SV * 
    _ExtWrapper_GetIterationCount(
        SV * svExtWrapper);

    extern SV *
    _ExtWrapper_PerformCommand(
        SV * svExtWrapper,
        SV * svCommandAndArgs,
        SV * svIncludeStderr,
        SV * svWriteResultsToFile,
        SV * svEncryptInLogFile,
        SV * svWorkingDirectory,
        SV * svEnvironmentVariables);

    extern SV *
    _ExtWrapper_StartBackgroundProcess(
        SV * svExtWrapper,
        SV * svExecutableName,
        SV * svParameters,
        SV * svEncryptInLogFile,
        SV * svWorkingDirectory,
        SV * svEnvironmentVariables);

    extern SV * 
    _ExtWrapper_Trace(
        SV * svExtWrapper,
        SV * svTrace);

#ifdef __cplusplus
}
#endif

