/*------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//  AMSDK.xs - Perl XSUB wrapper for the AppManager SDK
//
//  This file contains XSUB functions that operate as the glue that binds
//  the AppManager SDK Perl API subroutines to the underlying C++ library.
//  These functions are thin wrappers that serve only to delegate processing
//  to global C++ functions, which in turn wrap calls to the core C++ API.
//  The idea is to minimize the amount of XSUB code required (because it's
//  ugly compared to C++).  Also, by delegating all significant processing
//  to the C++ code, we can use C++ exception handling to catch exceptions
//  thrown by the core API, and convert these to Perl exceptions.
//
//----------------------------------------------------------------------------*/

#include "EXTERN.h"
#include "perl.h"
#include "XSUB.h"
#include "AMSDK.h"
#include "PBaseMO.h"
#include "PExtWrapper.h"
#include "PAMEnvironment.h"
#include "PXmlDetailBuilder.h"
#include "PTreeViewObjectResults.h"
#include "PValue.h"
@@INCLUDE_FILES@@

MODULE = NetIQ::AMSDK PACKAGE = NetIQ::AMSDK

REQUIRE:	1.929
PROTOTYPES:	ENABLE


################################################################################
#
# BaseMO Wrappers
#
################################################################################

MODULE = NetIQ::AMSDK PACKAGE = NetIQ::AMSDK::NQBaseMO

SV *
BaseMO_new(SV * svTestMode)
    CODE:
    RETVAL = _BaseMO_new(svTestMode);
    OUTPUT:
    RETVAL


SV *
BaseMO_delete(SV * svBaseMO)
    CODE:
    RETVAL = _BaseMO_delete(
                svBaseMO);
    OUTPUT:
    RETVAL


SV *
BaseMO_GetNQExtWrapper(SV * svBaseMO)
    CODE:
    RETVAL = _BaseMO_GetNQExtWrapper(svBaseMO);
    OUTPUT:
    RETVAL


SV *
BaseMO_GetAMEnvironment(SV * svBaseMO)
    CODE:
    RETVAL = _BaseMO_GetAMEnvironment(svBaseMO);
    OUTPUT:
    RETVAL


SV *
BaseMO_GetPlatformCode(SV * svBaseMO)
    CODE:
    RETVAL = _BaseMO_GetPlatformCode(svBaseMO);
    OUTPUT:
    RETVAL


SV *
BaseMO_SetTraceLevel(SV * svBaseMO, SV * svLevel)
    CODE:
    RETVAL = _BaseMO_SetTraceLevel(
                svBaseMO,
                svLevel);
    OUTPUT:
    RETVAL


SV *
BaseMO_SetTraceSections(SV * svBaseMO, SV * svSections)
    CODE:
    RETVAL = _BaseMO_SetTraceSections(
                svBaseMO,
                svSections);
    OUTPUT:
    RETVAL


SV *
BaseMO_Trace(SV * svBaseMO, SV * svLevel, SV * svTrace)
    CODE:
    RETVAL = _BaseMO_Trace(
                svBaseMO,
                svLevel,
                svTrace);
    OUTPUT:
    RETVAL


SV *
BaseMO_TraceSection(SV * svBaseMO, SV * svSection, SV * svTrace)
    CODE:
    RETVAL = _BaseMO_TraceSection(
                svBaseMO,
                svSection,
                svTrace);
    OUTPUT:
    RETVAL


SV *
BaseMO_LogInfo(SV * svBaseMO, SV * svLogData)
    CODE:
    RETVAL = _BaseMO_LogInfo(
                svBaseMO,
                svLogData);
    OUTPUT:
    RETVAL


SV *
BaseMO_Assert(SV * svBaseMO, SV * svText)
    CODE:
    RETVAL = _BaseMO_Assert(
                svBaseMO,
                svText);
    OUTPUT:
    RETVAL


SV *
BaseMO_SetProperty(SV * svBaseMO, SV * svKey, SV * svValue)
    CODE:
    RETVAL = _BaseMO_SetProperty(
                svBaseMO,
                svKey,
                svValue);
    OUTPUT:
    RETVAL


SV *
BaseMO_GetProperty(SV * svBaseMO, SV * svKey)
    CODE:
    RETVAL = _BaseMO_GetProperty(
                svBaseMO,
                svKey);
    OUTPUT:
    RETVAL


SV *
BaseMO_GetThreadLock(SV * svBaseMO, SV * svFunctionName)
    CODE:
    RETVAL = _BaseMO_GetThreadLock(
                svBaseMO,
                svFunctionName);
    OUTPUT:
    RETVAL


SV *
BaseMO_ReleaseThreadLock(SV * svBaseMO, SV * svFunctionName)
    CODE:
    RETVAL = _BaseMO_ReleaseThreadLock(
                svBaseMO,
                svFunctionName);
    OUTPUT:
    RETVAL


SV *
BaseMO_CompareVersionStrings(SV * svBaseMO, SV * svVersionA, SV * svVersionB, SV * svNumTokensToCompare)
    CODE:
    RETVAL = _BaseMO_CompareVersionStrings(
                svBaseMO,
                svVersionA,
                svVersionB,
                svNumTokensToCompare);
    OUTPUT:
    RETVAL


SV *
BaseMO_GetDatastreamProperty(SV * svBaseMO, SV * svDatastreamName, SV * svPropertyName)
    CODE:
    RETVAL = _BaseMO_GetDatastreamProperty(
                svBaseMO,
                svDatastreamName,
                svPropertyName);
    OUTPUT:
    RETVAL


SV *
BaseMO_GetKsParameterProperty(SV * svBaseMO, SV * svKsParameterName, SV * svPropertyName)
    CODE:
    RETVAL = _BaseMO_GetKsParameterProperty(
                svBaseMO,
                svKsParameterName,
                svPropertyName);
    OUTPUT:
    RETVAL


SV *
BaseMO_GetThresholdProperty(SV * svBaseMO, SV * svDatastreamName, SV * svThresholdIndex, SV * svPropertyName)
    CODE:
    RETVAL = _BaseMO_GetThresholdProperty(
                svBaseMO,
                svDatastreamName,
                svThresholdIndex,
                svPropertyName);
    OUTPUT:
    RETVAL


SV *
BaseMO_GetEventFlagsProperty(SV * svBaseMO, SV * svEventCode, SV * svPropertyName)
    CODE:
    RETVAL = _BaseMO_GetEventFlagsProperty(
                svBaseMO,
                svEventCode,
                svPropertyName);
    OUTPUT:
    RETVAL


SV *
BaseMO_Validate(SV * svBaseMO)
    CODE:
    RETVAL = _BaseMO_Validate(
                svBaseMO);
    OUTPUT:
    RETVAL


SV *
BaseMO_MoveToFirstTreeViewObject(SV * svBaseMO)
    CODE:
    RETVAL = _BaseMO_MoveToFirstTreeViewObject(
                svBaseMO);
    OUTPUT:
    RETVAL


SV *
BaseMO_MoveToNextTreeViewObject(SV * svBaseMO)
    CODE:
    RETVAL = _BaseMO_MoveToNextTreeViewObject(
                svBaseMO);
    OUTPUT:
    RETVAL


SV *
BaseMO_ValidateResults(SV * svBaseMO, SV * svObjectResults)
    CODE:
    RETVAL = _BaseMO_ValidateResults(
                svBaseMO,
                svObjectResults);
    OUTPUT:
    RETVAL


SV *
BaseMO_CalculateDeltaBetweenIterations(SV * svBaseMO, SV * svObjectResults)
    CODE:
    RETVAL = _BaseMO_CalculateDeltaBetweenIterations(
                svBaseMO,
                svObjectResults);
    OUTPUT:
    RETVAL


SV *
BaseMO_CheckIfThresholdsCrossed(SV * svBaseMO, SV * svObjectResults)
    CODE:
    RETVAL = _BaseMO_CheckIfThresholdsCrossed(
                svBaseMO,
                svObjectResults);
    OUTPUT:
    RETVAL


SV *
BaseMO_GetCurrentTreeViewObjectDetail(SV * svBaseMO, SV * svDetailName)
    CODE:
    RETVAL = _BaseMO_GetCurrentTreeViewObjectDetail(
                svBaseMO,
                svDetailName);
    OUTPUT:
    RETVAL


SV *
BaseMO_GetCurrentTreeViewObjectName(SV * svBaseMO)
    CODE:
    RETVAL = _BaseMO_GetCurrentTreeViewObjectName(
                svBaseMO);
    OUTPUT:
    RETVAL


SV *
BaseMO_GetCurrentTreeViewObjectLeafName(SV * svBaseMO)
    CODE:
    RETVAL = _BaseMO_GetCurrentTreeViewObjectLeafName(
                svBaseMO);
    OUTPUT:
    RETVAL


SV *
BaseMO_GetCurrentObjectTypeIndex(SV * svBaseMO)
    CODE:
    RETVAL = _BaseMO_GetCurrentObjectTypeIndex(
                svBaseMO);
    OUTPUT:
    RETVAL


SV *
BaseMO_GetCurrentObjectTypeAsString(SV * svBaseMO)
    CODE:
    RETVAL = _BaseMO_GetCurrentObjectTypeAsString(
                svBaseMO);
    OUTPUT:
    RETVAL


SV *
BaseMO_GetCurrentObjectInstanceIndex(SV * svBaseMO)
    CODE:
    RETVAL = _BaseMO_GetCurrentObjectInstanceIndex(
                svBaseMO);
    OUTPUT:
    RETVAL


SV *
BaseMO_GetTreeViewObjectDetail(SV * svBaseMO, SV * svObjectTypeIndex, SV * svObjectInstanceIndex, SV * svDetailName)
    CODE:
    RETVAL = _BaseMO_GetTreeViewObjectDetail(
                svBaseMO,
                svObjectTypeIndex,
                svObjectInstanceIndex,
                svDetailName);
    OUTPUT:
    RETVAL


SV *
BaseMO_GetMessageTemplate(SV * svBaseMO, SV * svMessageSymbolicID)
    CODE:
    RETVAL = _BaseMO_GetMessageTemplate(
                svBaseMO,
                svMessageSymbolicID);
    OUTPUT:
    RETVAL


SV *
BaseMO_SetPrincipalMO(SV * svBaseMO, SV * svPrincipalMO)
    CODE:
    RETVAL = _BaseMO_SetPrincipalMO(
                svBaseMO,
                svPrincipalMO);
    OUTPUT:
    RETVAL


################################################################################
#
# ExtWrapper Wrappers
#
################################################################################

MODULE = NetIQ::AMSDK PACKAGE = NetIQ::AMSDK::NQExtWrapper

SV *
ExtWrapper_AbortScript(SV * svExtWrapper, SV * svTreeViewObject, SV * svAbortMessage, SV * svSeverity, SV * svRaiseError)
    CODE:
    RETVAL = _ExtWrapper_AbortScript(
                svExtWrapper,
                svTreeViewObject,
                svAbortMessage,
                svSeverity,
                svRaiseError);
    OUTPUT:
    RETVAL


SV *
ExtWrapper_AbortScriptEx(SV * svExtWrapper, SV * svKBID, SV * svMetadataXML, SV * svTreeViewObject, SV * svAbortMessage, SV * svSeverity, SV * svRaiseError)
    CODE:
    RETVAL = _ExtWrapper_AbortScriptEx(
                svExtWrapper,
                svKBID,
                svMetadataXML,
                svTreeViewObject,
                svAbortMessage,
                svSeverity,
                svRaiseError);
    OUTPUT:
    RETVAL


SV *
ExtWrapper_CreateData(SV * svExtWrapper, SV * svDatastreamID, SV * svLegend, SV * svDynamicLegend, SV * svTreeViewObject, SV * svValue, SV * svDataDetails, SV * svAreDetailsInFile, SV * svDynamicTableSchema, SV * svLogLimitInDays, SV * svDeleteDetailsFile)
    CODE:
    RETVAL = _ExtWrapper_CreateData(
                svExtWrapper,
                svDatastreamID,
                svLegend,
                svDynamicLegend,
                svTreeViewObject,
                svValue,
                svDataDetails,
                svAreDetailsInFile,
                svDynamicTableSchema,
                svLogLimitInDays,
                svDeleteDetailsFile);
    OUTPUT:
    RETVAL


SV *
ExtWrapper_CreateDataEx(SV * svExtWrapper, SV * svKBID, SV * svMetadataXML, SV * svDatastreamID, SV * svLegend, SV * svDynamicLegend, SV * svTreeViewObject, SV * svValue, SV * svDataDetails, SV * svAreDetailsInFile, SV * svDynamicTableSchema, SV * svLogLimitInDays, SV * svDeleteDetailsFile)
    CODE:
    RETVAL = _ExtWrapper_CreateDataEx(
                svExtWrapper,
                svKBID,
                svMetadataXML,
                svDatastreamID,
                svLegend,
                svDynamicLegend,
                svTreeViewObject,
                svValue,
                svDataDetails,
                svAreDetailsInFile,
                svDynamicTableSchema,
                svLogLimitInDays,
                svDeleteDetailsFile);
    OUTPUT:
    RETVAL


SV *
ExtWrapper_CreateEvent(SV * svExtWrapper, SV * svSeverity, SV * svShortMessage, SV * svActionName, SV * svTreeViewObject, SV * svValue, SV * svEventDetails, SV * svEventSource, SV * svEventID, SV * svAreDetailsInFile, SV * svDeleteDetailsFile)
    CODE:
    RETVAL = _ExtWrapper_CreateEvent(
                svExtWrapper,
                svSeverity,
                svShortMessage,
                svActionName,
                svTreeViewObject,
                svValue,
                svEventDetails,
                svEventSource,
                svEventID,
                svAreDetailsInFile,
                svDeleteDetailsFile);
    OUTPUT:
    RETVAL


SV *
ExtWrapper_CreateEventEx(SV * svExtWrapper, SV * svKBID, SV * svMetadataXML, SV * svSeverity, SV * svShortMessage, SV * svActionName, SV * svTreeViewObject, SV * svValue, SV * svEventDetails, SV * svEventSource, SV * svEventID, SV * svAreDetailsInFile, SV * svDeleteDetailsFile)
    CODE:
    RETVAL = _ExtWrapper_CreateEventEx(
                svExtWrapper,
                svKBID,
                svMetadataXML,
                svSeverity,
                svShortMessage,
                svActionName,
                svTreeViewObject,
                svValue,
                svEventDetails,
                svEventSource,
                svEventID,
                svAreDetailsInFile,
                svDeleteDetailsFile);
    OUTPUT:
    RETVAL


SV *
ExtWrapper_ExportData(SV * svExtWrapper, SV * svExportKey, SV * svExportValue)
    CODE:
    RETVAL = _ExtWrapper_ExportData(
                svExtWrapper,
                svExportKey,
                svExportValue);
    OUTPUT:
    RETVAL


SV *
ExtWrapper_ExportHugeData(SV * svExtWrapper, SV * svExportKey, SV * svExportValue)
    CODE:
    RETVAL = _ExtWrapper_ExportHugeData(
                svExtWrapper,
                svExportKey,
                svExportValue);
    OUTPUT:
    RETVAL


SV *
ExtWrapper_ImportData(SV * svExtWrapper, SV * svImportKey)
    CODE:
    RETVAL = _ExtWrapper_ImportData(
                svExtWrapper,
                svImportKey);
    OUTPUT:
    RETVAL


SV *
ExtWrapper_ImportHugeData(SV * svExtWrapper, SV * svImportKey)
    CODE:
    RETVAL = _ExtWrapper_ImportHugeData(
                svExtWrapper,
                svImportKey);
    OUTPUT:
    RETVAL


SV *
ExtWrapper_GetAgentVersion(SV * svExtWrapper)
    CODE:
    RETVAL = _ExtWrapper_GetAgentVersion(
                svExtWrapper);
    OUTPUT:
    RETVAL


SV *
ExtWrapper_GetJobID(SV * svExtWrapper)
    CODE:
    RETVAL = _ExtWrapper_GetJobID(
                svExtWrapper);
    OUTPUT:
    RETVAL


SV *
ExtWrapper_GetMachineName(SV * svExtWrapper)
    CODE:
    RETVAL = _ExtWrapper_GetMachineName(
                svExtWrapper);
    OUTPUT:
    RETVAL


SV *
ExtWrapper_GetScriptInterval(SV * svExtWrapper)
    CODE:
    RETVAL = _ExtWrapper_GetScriptInterval(
                svExtWrapper);
    OUTPUT:
    RETVAL


AV *
ExtWrapper_GetSecurityContext(SV * svExtWrapper, SV * svLabel, SV * svSubLabel)
    CODE:
    RETVAL = _ExtWrapper_GetSecurityContext(
                svExtWrapper,
                svLabel,
                svSubLabel);
    OUTPUT:
    RETVAL


SV *
ExtWrapper_GetTempFileName(SV * svExtWrapper, SV * svTempFilePath, SV * svFileNamePrefix, SV * svUniqueID)
    CODE:
    RETVAL = _ExtWrapper_GetTempFileName(
                svExtWrapper,
                svTempFilePath,
                svFileNamePrefix,
                svUniqueID);
    OUTPUT:
    RETVAL


SV *
ExtWrapper_GetIterationCount(SV * svExtWrapper)
    CODE:
    RETVAL = _ExtWrapper_GetIterationCount(
                svExtWrapper);
    OUTPUT:
    RETVAL

SV *
ExtWrapper_PerformCommand(SV * svExtWrapper, SV * svCommandAndArgs, SV * svIncludeStderr, SV * svWriteResultsToFile, SV * svEncryptInLogFile, SV * svWorkingDirectory, SV * svEnvironmentVariables)
    CODE:
    RETVAL = _ExtWrapper_PerformCommand(
                svExtWrapper,
                svCommandAndArgs,
                svIncludeStderr,
                svWriteResultsToFile,
                svEncryptInLogFile,
                svWorkingDirectory,
                svEnvironmentVariables);
    OUTPUT:
    RETVAL

SV *
ExtWrapper_StartBackgroundProcess(SV * svExtWrapper, SV * svExecutableName, SV * svParameters, SV * svEncryptInLogFile, SV * svWorkingDirectory, SV * svEnvironmentVariables)
    CODE:
    RETVAL = _ExtWrapper_StartBackgroundProcess(
                svExtWrapper,
                svExecutableName,
                svParameters,
                svEncryptInLogFile,
                svWorkingDirectory,
                svEnvironmentVariables);
    OUTPUT:
    RETVAL

SV *
ExtWrapper_Trace(SV * svExtWrapper, SV * svTrace)
    CODE:
    RETVAL = _ExtWrapper_Trace(
                svExtWrapper,
                svTrace);
    OUTPUT:
    RETVAL


################################################################################
#
# AMEnvironment Wrappers
#
################################################################################

MODULE = NetIQ::AMSDK PACKAGE = NetIQ::AMSDK::NQAMEnvironment

SV *
AMEnvironment_SetLogFile(SV * svAMEnvironment, SV * svDirectory, SV * svFileName)
    CODE:
    RETVAL = _AMEnvironment_SetLogFile(
                svAMEnvironment,
                svDirectory,
                svFileName);
    OUTPUT:
    RETVAL


SV *
AMEnvironment_SetAgentVersion(SV * svAMEnvironment, SV * svAgentVersion)
    CODE:
    RETVAL = _AMEnvironment_SetAgentVersion(
                svAMEnvironment,
                svAgentVersion);
    OUTPUT:
    RETVAL


SV *
AMEnvironment_GetAgentVersion(SV * svAMEnvironment)
    CODE:
    RETVAL = _AMEnvironment_GetAgentVersion(
                svAMEnvironment);
    OUTPUT:
    RETVAL


SV *
AMEnvironment_SetJobID(SV * svAMEnvironment, SV * svJobID)
    CODE:
    RETVAL = _AMEnvironment_SetJobID(
                svAMEnvironment,
                svJobID);
    OUTPUT:
    RETVAL


SV *
AMEnvironment_GetJobID(SV * svAMEnvironment)
    CODE:
    RETVAL = _AMEnvironment_GetJobID(
                svAMEnvironment);
    OUTPUT:
    RETVAL


SV *
AMEnvironment_SetMachineName(SV * svAMEnvironment, SV * svMachineName)
    CODE:
    RETVAL = _AMEnvironment_SetMachineName(
                svAMEnvironment,
                svMachineName);
    OUTPUT:
    RETVAL


SV *
AMEnvironment_GetMachineName(SV * svAMEnvironment)
    CODE:
    RETVAL = _AMEnvironment_GetMachineName(
                svAMEnvironment);
    OUTPUT:
    RETVAL


SV *
AMEnvironment_SetScriptInterval(SV * svAMEnvironment, SV * svScriptInterval)
    CODE:
    RETVAL = _AMEnvironment_SetScriptInterval(
                svAMEnvironment,
                svScriptInterval);
    OUTPUT:
    RETVAL


SV *
AMEnvironment_GetScriptInterval(SV * svAMEnvironment)
    CODE:
    RETVAL = _AMEnvironment_GetScriptInterval(
                svAMEnvironment);
    OUTPUT:
    RETVAL


SV *
AMEnvironment_SetIterationCount(SV * svAMEnvironment, SV * svIterationCount)
    CODE:
    RETVAL = _AMEnvironment_SetIterationCount(
                svAMEnvironment,
                svIterationCount);
    OUTPUT:
    RETVAL


SV *
AMEnvironment_GetIterationCount(SV * svAMEnvironment)
    CODE:
    RETVAL = _AMEnvironment_GetIterationCount(
                svAMEnvironment);
    OUTPUT:
    RETVAL


SV *
AMEnvironment_SetSecurityContext(SV * svAMEnvironment, SV * svLabel, SV * svSubLabel, SV * svValue1, SV * svValue2, SV * svValue3, SV * svIsEncrypted)
    CODE:
    RETVAL = _AMEnvironment_SetSecurityContext(
                svAMEnvironment,
                svLabel,
                svSubLabel,
                svValue1,
                svValue2,
                svValue3,
                svIsEncrypted);
    OUTPUT:
    RETVAL


AV *
AMEnvironment_GetSecurityContext(SV * svAMEnvironment, SV * svLabel, SV * svSubLabel)
    CODE:
    RETVAL = _AMEnvironment_GetSecurityContext(
                svAMEnvironment,
                svLabel,
                svSubLabel);
    OUTPUT:
    RETVAL


################################################################################
#
# TreeViewObjectResults Wrappers
#
################################################################################

MODULE = NetIQ::AMSDK PACKAGE = NetIQ::AMSDK::NQTreeViewObjectResults

SV *
TreeViewObjectResults_new()
    CODE:
    RETVAL = _TreeViewObjectResults_new();
    OUTPUT:
    RETVAL


SV *
TreeViewObjectResults_delete(SV * svTreeViewObjectResults)
    CODE:
    RETVAL = _TreeViewObjectResults_delete(
                svTreeViewObjectResults);
    OUTPUT:
    RETVAL


SV *
TreeViewObjectResults_SetProperty(SV * svTreeViewObjectResults, SV * svPropertyName, SV * svPropertyValue)
    CODE:
    RETVAL = _TreeViewObjectResults_SetProperty(
                svTreeViewObjectResults,
                svPropertyName,
                svPropertyValue);
    OUTPUT:
    RETVAL


SV *
TreeViewObjectResults_SetEventProperties(SV * svTreeViewObjectResults, SV * svEventCode, SV * svEventMsgArguments)
    CODE:
    RETVAL = _TreeViewObjectResults_SetEventProperties(
                svTreeViewObjectResults,
                svEventCode,
                svEventMsgArguments);
    OUTPUT:
    RETVAL


SV *
TreeViewObjectResults_GetProperty(SV * svTreeViewObjectResults, SV * svPropertyName)
    CODE:
    RETVAL = _TreeViewObjectResults_GetProperty(
                svTreeViewObjectResults,
                svPropertyName);
    OUTPUT:
    RETVAL


SV *
TreeViewObjectResults_GetNumberOfProperties(SV * svTreeViewObjectResults)
    CODE:
    RETVAL = _TreeViewObjectResults_GetNumberOfProperties(
                svTreeViewObjectResults);
    OUTPUT:
    RETVAL


SV *
TreeViewObjectResults_GetPropertyName(SV * svTreeViewObjectResults, SV * svIndex)
    CODE:
    RETVAL = _TreeViewObjectResults_GetPropertyName(
                svTreeViewObjectResults,
                svIndex);
    OUTPUT:
    RETVAL


AV *
TreeViewObjectResults_GetEventProperties(SV * svTreeViewObjectResults)
    CODE:
    RETVAL = _TreeViewObjectResults_GetEventProperties(
                svTreeViewObjectResults);
    OUTPUT:
    RETVAL


SV *
TreeViewObjectResults_SetDatastreamProperty(SV * svTreeViewObjectResults, SV * svDatastreamName, SV * svPropertyName, SV * svPropertyValue)
    CODE:
    RETVAL = _TreeViewObjectResults_SetDatastreamProperty(
                svTreeViewObjectResults,
                svDatastreamName,
                svPropertyName,
                svPropertyValue);
    OUTPUT:
    RETVAL


SV *
TreeViewObjectResults_GetDatastreamProperty(SV * svTreeViewObjectResults, SV * svDatastreamName, SV * svPropertyName)
    CODE:
    RETVAL = _TreeViewObjectResults_GetDatastreamProperty(
                svTreeViewObjectResults,
                svDatastreamName,
                svPropertyName);
    OUTPUT:
    RETVAL


SV *
TreeViewObjectResults_SetDatastreamProperties(SV * svTreeViewObjectResults, SV * svDatastreamName, SV * svLegendInstance, SV * svValue, SV * svIsBaseline, SV * svEventCode, SV * svEventMsgArguments)
    CODE:
    RETVAL = _TreeViewObjectResults_SetDatastreamProperties(
                svTreeViewObjectResults,
                svDatastreamName,
                svLegendInstance,
                svValue,
                svIsBaseline,
                svEventCode,
                svEventMsgArguments);
    OUTPUT:
    RETVAL


SV *
TreeViewObjectResults_GetNumberOfDatastreams(SV * svTreeViewObjectResults)
    CODE:
    RETVAL = _TreeViewObjectResults_GetNumberOfDatastreams(
                svTreeViewObjectResults);
    OUTPUT:
    RETVAL


SV *
TreeViewObjectResults_GetDatastreamName(SV * svTreeViewObjectResults, SV * svIndex)
    CODE:
    RETVAL = _TreeViewObjectResults_GetDatastreamName(
                svTreeViewObjectResults,
                svIndex);
    OUTPUT:
    RETVAL


SV *
TreeViewObjectResults_GetNumberOfDatastreamProperties(SV * svTreeViewObjectResults, SV * svDatastreamName)
    CODE:
    RETVAL = _TreeViewObjectResults_GetNumberOfDatastreamProperties(
                svTreeViewObjectResults,
                svDatastreamName);
    OUTPUT:
    RETVAL


SV *
TreeViewObjectResults_GetDatastreamPropertyName(SV * svTreeViewObjectResults, SV * svDatastreamName, SV * svPropertyIndex)
    CODE:
    RETVAL = _TreeViewObjectResults_GetDatastreamPropertyName(
                svTreeViewObjectResults,
                svDatastreamName,
                svPropertyIndex);
    OUTPUT:
    RETVAL


SV *
TreeViewObjectResults_SetDatastreamToUndefined(SV * svTreeViewObjectResults, SV * svDatastreamName)
    CODE:
    RETVAL = _TreeViewObjectResults_SetDatastreamToUndefined(
                svTreeViewObjectResults,
                svDatastreamName);
    OUTPUT:
    RETVAL


SV *
TreeViewObjectResults_AddDynamicObjectResults(SV * svTreeViewObjectResults, SV * svDynamicObjectName, SV * svNewObjectResults)
    CODE:
    RETVAL = _TreeViewObjectResults_AddDynamicObjectResults(
                svTreeViewObjectResults,
                svDynamicObjectName,
                svNewObjectResults);
    OUTPUT:
    RETVAL


SV *
TreeViewObjectResults_GetDynamicObjectResults(SV * svTreeViewObjectResults, SV * svIndex)
    CODE:
    RETVAL = _TreeViewObjectResults_GetDynamicObjectResults(
                svTreeViewObjectResults,
                svIndex);
    OUTPUT:
    RETVAL


SV *
TreeViewObjectResults_GetNumberOfDynamicObjectResults(SV * svTreeViewObjectResults)
    CODE:
    RETVAL = _TreeViewObjectResults_GetNumberOfDynamicObjectResults(
                svTreeViewObjectResults);
    OUTPUT:
    RETVAL


################################################################################
#
# XmlDetailBuilder Wrappers
#
################################################################################

MODULE = NetIQ::AMSDK PACKAGE = NetIQ::AMSDK::NQXmlDetailBuilder

SV *
XmlDetailBuilder_new(SV * svDetailType, SV * svWriteXmlToFile)
    CODE:
    RETVAL = _XmlDetailBuilder_new(
                svDetailType,
                svWriteXmlToFile);
    OUTPUT:
    RETVAL


SV *
XmlDetailBuilder_delete(SV * svXmlDetailBuilder)
    CODE:
    RETVAL = _XmlDetailBuilder_delete(svXmlDetailBuilder);
    OUTPUT:
    RETVAL


SV *
XmlDetailBuilder_StartNewTable(SV * svXmlDetailBuilder, SV * svTableName, SV * svTableUUID, SV * svTableType, SV * svDescription, SV * svExtendedName)
    CODE:
    RETVAL = _XmlDetailBuilder_StartNewTable(
                svXmlDetailBuilder,
                svTableName,
                svTableUUID,
                svTableType,
                svDescription,
                svExtendedName);
    OUTPUT:
    RETVAL


SV *
XmlDetailBuilder_FinishTable(SV * svXmlDetailBuilder)
    CODE:
    RETVAL = _XmlDetailBuilder_FinishTable(svXmlDetailBuilder);
    OUTPUT:
    RETVAL


SV *
XmlDetailBuilder_AddColumnDefinition(SV * svDetailTable, SV * svColumnName, SV * svColumnType, SV * svMaxLength, SV * svMaxValue, SV * svMinValue, SV * svKey, SV * svDecimalPlaces)
    CODE:
    RETVAL = _XmlDetailBuilder_AddColumnDefinition(
                svDetailTable,
                svColumnName,
                svColumnType,
                svMaxLength,
                svMaxValue,
                svMinValue,
                svKey,
                svDecimalPlaces);
    OUTPUT:
    RETVAL


SV *
XmlDetailBuilder_AddRowDefinition(SV * svDetailTable, SV * svRowName, SV * svRowType, SV * svMaxLength, SV * svMaxValue, SV * svMinValue, SV * svKey, SV * svDecimalPlaces)
    CODE:
    RETVAL = _XmlDetailBuilder_AddRowDefinition(
                svDetailTable,
                svRowName,
                svRowType,
                svMaxLength,
                svMaxValue,
                svMinValue,
                svKey,
                svDecimalPlaces);
    OUTPUT:
    RETVAL


SV *
XmlDetailBuilder_StartRow(SV * svXmlDetailBuilder)
    CODE:
    RETVAL = _XmlDetailBuilder_StartRow(svXmlDetailBuilder);
    OUTPUT:
    RETVAL


SV *
XmlDetailBuilder_StartColumn(SV * svXmlDetailBuilder)
    CODE:
    RETVAL = _XmlDetailBuilder_StartColumn(svXmlDetailBuilder);
    OUTPUT:
    RETVAL


SV *
XmlDetailBuilder_AddCell(SV * svDetailTable, SV * svValue, SV * svStyle)
    CODE:
    RETVAL = _XmlDetailBuilder_AddCell(svDetailTable, svValue, svStyle);
    OUTPUT:
    RETVAL


SV *
XmlDetailBuilder_FinishRow(SV * svXmlDetailBuilder)
    CODE:
    RETVAL = _XmlDetailBuilder_FinishRow(svXmlDetailBuilder);
    OUTPUT:
    RETVAL


SV *
XmlDetailBuilder_FinishColumn(SV * svXmlDetailBuilder)
    CODE:
    RETVAL = _XmlDetailBuilder_FinishColumn(svXmlDetailBuilder);
    OUTPUT:
    RETVAL


SV *
XmlDetailBuilder_AsXml(SV * svXmlDetailBuilder)
    CODE:
    RETVAL = _XmlDetailBuilder_AsXml(svXmlDetailBuilder);
    OUTPUT:
    RETVAL


SV *
XmlDetailBuilder_GetXmlFileName(SV * svXmlDetailBuilder)
    CODE:
    RETVAL = _XmlDetailBuilder_GetXmlFileName(svXmlDetailBuilder);
    OUTPUT:
    RETVAL


################################################################################
#
# OctetStringValue Wrappers
#
################################################################################

MODULE = NetIQ::AMSDK PACKAGE = NetIQ::AMSDK::NQOctetStringValue

SV *
OctetStringValue_new(...)
    CODE:
    RETVAL = _OctetStringValue_new();
    if (items > 0) {
        _OctetStringValue_SetValue(RETVAL, ST(0));
    }
    OUTPUT:
    RETVAL


SV *
OctetStringValue_delete(SV * svOctetStringValue)
    CODE:
    RETVAL = _OctetStringValue_delete(svOctetStringValue);
    OUTPUT:
    RETVAL


SV *
OctetStringValue_SetValue(SV * svOctetStringValue, SV * svValue)
    CODE:
    RETVAL = _OctetStringValue_SetValue(svOctetStringValue, svValue);
    OUTPUT:
    RETVAL


SV *
OctetStringValue_GetValue(SV * svOctetStringValue)
    CODE:
    RETVAL = _OctetStringValue_GetValue(svOctetStringValue);
    OUTPUT:
    RETVAL


SV *
OctetStringValue_AsString(SV * svOctetStringValue)
    CODE:
    RETVAL = _OctetStringValue_AsString(svOctetStringValue);
    OUTPUT:
    RETVAL


################################################################################
#
# OIDValue Wrappers
#
################################################################################

MODULE = NetIQ::AMSDK PACKAGE = NetIQ::AMSDK::NQOIDValue

SV *
OIDValue_new(...)
    CODE:
    RETVAL = _OIDValue_new();
    if (items > 0) {
        _OIDValue_SetValue(RETVAL, ST(0));
    }
    OUTPUT:
    RETVAL


SV *
OIDValue_delete(SV * svOIDValue)
    CODE:
    RETVAL = _OIDValue_delete(svOIDValue);
    OUTPUT:
    RETVAL


SV *
OIDValue_SetValue(SV * svOIDValue, SV * svValue)
    CODE:
    RETVAL = _OIDValue_SetValue(svOIDValue, svValue);
    OUTPUT:
    RETVAL


SV *
OIDValue_GetValue(SV * svOIDValue)
    CODE:
    RETVAL = _OIDValue_GetValue(svOIDValue);
    OUTPUT:
    RETVAL


SV *
OIDValue_AsString(SV * svOIDValue)
    CODE:
    RETVAL = _OIDValue_AsString(svOIDValue);
    OUTPUT:
    RETVAL


################################################################################
#
# IPAddressValue Wrappers
#
################################################################################

MODULE = NetIQ::AMSDK PACKAGE = NetIQ::AMSDK::NQIPAddressValue

SV *
IPAddressValue_new(...)
    CODE:
    RETVAL = _IPAddressValue_new();
    if (items > 0) {
        _IPAddressValue_SetValue(RETVAL, ST(0));
    }
    OUTPUT:
    RETVAL


SV *
IPAddressValue_delete(SV * svIPAddressValue)
    CODE:
    RETVAL = _IPAddressValue_delete(svIPAddressValue);
    OUTPUT:
    RETVAL


SV *
IPAddressValue_SetValue(SV * svIPAddressValue, SV * svValue)
    CODE:
    RETVAL = _IPAddressValue_SetValue(svIPAddressValue, svValue);
    OUTPUT:
    RETVAL


SV *
IPAddressValue_GetValue(SV * svIPAddressValue)
    CODE:
    RETVAL = _IPAddressValue_GetValue(svIPAddressValue);
    OUTPUT:
    RETVAL


SV *
IPAddressValue_AsString(SV * svIPAddressValue)
    CODE:
    RETVAL = _IPAddressValue_AsString(svIPAddressValue);
    OUTPUT:
    RETVAL


################################################################################
#
# TimeValue Wrappers
#
################################################################################

MODULE = NetIQ::AMSDK PACKAGE = NetIQ::AMSDK::NQTimeValue

SV *
TimeValue_new(...)
    CODE:
    RETVAL = _TimeValue_new();
    if (items > 0) {
        _TimeValue_SetValue(RETVAL, ST(0));
    }
    OUTPUT:
    RETVAL


SV *
TimeValue_delete(SV * svTimeValue)
    CODE:
    RETVAL = _TimeValue_delete(svTimeValue);
    OUTPUT:
    RETVAL


SV *
TimeValue_SetValue(SV * svTimeValue, SV * svValue)
    CODE:
    RETVAL = _TimeValue_SetValue(svTimeValue, svValue);
    OUTPUT:
    RETVAL


AV *
TimeValue_GetValue(SV * svTimeValue)
    CODE:
    RETVAL = _TimeValue_GetValue(svTimeValue);
    OUTPUT:
    RETVAL


SV *
TimeValue_AsString(SV * svTimeValue)
    CODE:
    RETVAL = _TimeValue_AsString(svTimeValue);
    OUTPUT:
    RETVAL


################################################################################
#
# DateTimeValue Wrappers
#
################################################################################

MODULE = NetIQ::AMSDK PACKAGE = NetIQ::AMSDK::NQDateTimeValue

SV *
DateTimeValue_new(...)
    CODE:
    RETVAL = _DateTimeValue_new();
    if (items > 0) {
        _DateTimeValue_SetValue(RETVAL, ST(0));
    }
    OUTPUT:
    RETVAL


SV *
DateTimeValue_delete(SV * svDateTimeValue)
    CODE:
    RETVAL = _DateTimeValue_delete(svDateTimeValue);
    OUTPUT:
    RETVAL


SV *
DateTimeValue_SetValue(SV * svDateTimeValue, SV * svValue)
    CODE:
    RETVAL = _DateTimeValue_SetValue(svDateTimeValue, svValue);
    OUTPUT:
    RETVAL


SV *
DateTimeValue_GetValue(SV * svDateTimeValue)
    CODE:
    RETVAL = _DateTimeValue_GetValue(svDateTimeValue);
    OUTPUT:
    RETVAL


SV *
DateTimeValue_AsString(SV * svDateTimeValue)
    CODE:
    RETVAL = _DateTimeValue_AsString(svDateTimeValue);
    OUTPUT:
    RETVAL

################################################################################
#
# Counter64Value Wrappers
#
################################################################################

MODULE = NetIQ::AMSDK PACKAGE = NetIQ::AMSDK::NQCounter64Value

SV *
Counter64Value_new(...)
    CODE:
    RETVAL = _Counter64Value_new();
    if (items > 1) {
        _Counter64Value_SetValue(RETVAL, ST(0), ST(1));
    }
    OUTPUT:
    RETVAL


SV *
Counter64Value_delete(SV * svCounter64Value)
    CODE:
    RETVAL = _Counter64Value_delete(svCounter64Value);
    OUTPUT:
    RETVAL


SV *
Counter64Value_SetValue(SV * svCounter64Value, SV * svHighOrderWord, SV * svLowOrderWord)
    CODE:
    RETVAL = _Counter64Value_SetValue(svCounter64Value, svHighOrderWord, svLowOrderWord);
    OUTPUT:
    RETVAL


SV *
Counter64Value_SetValueFromString(SV * svCounter64Value, SV * svStringValue)
    CODE:
    RETVAL = _Counter64Value_SetValueFromString(svCounter64Value, svStringValue);
    OUTPUT:
    RETVAL


SV *
Counter64Value_AsDouble(SV * svCounter64Value)
    CODE:
    RETVAL = _Counter64Value_AsDouble(svCounter64Value);
    OUTPUT:
    RETVAL


SV *
Counter64Value_AsString(SV * svCounter64Value)
    CODE:
    RETVAL = _Counter64Value_AsString(svCounter64Value);
    OUTPUT:
    RETVAL


SV *
Counter64Value_GetHighOrderWord(SV * svCounter64Value)
    CODE:
    RETVAL = _Counter64Value_GetHighOrderWord(svCounter64Value);
    OUTPUT:
    RETVAL


SV *
Counter64Value_GetLowOrderWord(SV * svCounter64Value)
    CODE:
    RETVAL = _Counter64Value_GetLowOrderWord(svCounter64Value);
    OUTPUT:
    RETVAL


SV *
Counter64Value_Equals(SV * svCounter64Value, SV * svOtherCounter64Value)
    CODE:
    RETVAL = _Counter64Value_Equals(svCounter64Value, svOtherCounter64Value);
    OUTPUT:
    RETVAL


SV *
Counter64Value_LessThan(SV * svCounter64Value, SV * svOtherCounter64Value)
    CODE:
    RETVAL = _Counter64Value_LessThan(svCounter64Value, svOtherCounter64Value);
    OUTPUT:
    RETVAL


SV *
Counter64Value_GreaterThan(SV * svCounter64Value, SV * svOtherCounter64Value)
    CODE:
    RETVAL = _Counter64Value_GreaterThan(svCounter64Value, svOtherCounter64Value);
    OUTPUT:
    RETVAL


SV *
Counter64Value_Subtract(SV * svCounter64Value, SV * svOtherCounter64Value)
    CODE:
    RETVAL = _Counter64Value_Subtract(svCounter64Value, svOtherCounter64Value);
    OUTPUT:
    RETVAL


SV *
Counter64Value_Add(SV * svCounter64Value, SV * svOtherCounter64Value)
    CODE:
    RETVAL = _Counter64Value_Add(svCounter64Value, svOtherCounter64Value);
    OUTPUT:
    RETVAL


################################################################################
#
# Test Functions
#
################################################################################

MODULE = NetIQ::AMSDK PACKAGE = NetIQ::AMSDK

SV *
Value_Test(SV * svValue)
    CODE:
    RETVAL = _Value_Test(svValue);
    OUTPUT:
    RETVAL


@@XS_CODE@@
