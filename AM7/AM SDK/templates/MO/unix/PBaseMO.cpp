//------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//------------------------------------------------------------------------------

#define __HPACC_USING_MULTIPLIES_IN_FUNCTIONAL

#include "NQValue.h"
#include "NQCallStack.h"
#include "NQExceptions.h"
#include "NQAMEnvironment.h"
#include "NQDebugUtilities.h"
#include "NQBaseMO.h"

#include "AMSDK.h"
#include "AMSDKUtil.h"


extern "C" {

//------------------------------------------------------------------------------
//
// BaseMO Implementation
//
//------------------------------------------------------------------------------

/* _BaseMO_Initialize
 *
 * Initialize an NQBaseMO object.  This method MUST be called by the NQBaseMO
 * constructor, as well as by all "subclass" constructors.
 *
 * Parameters:
 *   testMode  - True to run in test mode, false (the default) otherwise
 *
 * Returns:
 *   undef
 */
SV *
_BaseMO_Initialize(SV * svBaseMO, SV * svTestMode)
{
    //
    // Note: We can't use the NQCALLSTACK macro until AFTER the
    //       callstack code has been initialized, so we use the
    //	     "NO_CALLSTACK" macro here.
    //
    WRAPPER_PROLOG_SV_NO_CALLSTACK("_BaseMO_new");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);

    baseMO->GetAMEnvironment().SetTestMode(SvTRUE(svTestMode));

    NQCallStack::InitializeProcess();
    NQCallStack::InitializeThread();

    WRAPPER_EPILOG_SV
}


/* _BaseMO_CleanUp
 *
 * Deallocate the NQBaseMO resources (but not the object itself).
 *
 * Parameters:
 *   none
 *
 * Returns:
 *   undef
 */
SV *
_BaseMO_CleanUp()
{
    WRAPPER_PROLOG_SV_NO_CALLSTACK("_BaseMO_CleanUp");

    NQCallStack::CleanupThread();

    //
    // Note: We don't clean up the process here, because there may
    //       be other objects still active.
    //
    // NQCallStack::CleanupProcess();

    WRAPPER_EPILOG_SV
}


/* _BaseMO_new
 *
 * Construct an SV containing a pointer to a new BaseMO object, and return
 * a pointer to the SV.
 *
 * Parameters:
 *   testMode  - True to run in test mode, false (the default) otherwise
 *
 * Returns:
 *   A new NQBaseMO object instance
 */
SV *
_BaseMO_new(SV * svTestMode)
{
    // Note: We can't use the NQCALLSTACK macro until AFTER the
    //       callstack code has been initialized, or we'll crash.
    WRAPPER_PROLOG_SV_NO_CALLSTACK("_BaseMO_new");

    NQBaseMO * baseMO = new NQBaseMO();
    svResult = newSViv((IV) baseMO);

    _BaseMO_Initialize(svResult, svTestMode);

    WRAPPER_EPILOG_SV
}


/* _BaseMO_delete
 *
 * Destruct the BaseMO object pointed to by the SV.
 *
 * Parameters:
 *   svBaseMO - The NQBaseMO object, wrapped in an SV
 *
 * Returns:
 *   undef
 */
SV *
_BaseMO_delete(
    SV * svBaseMO)
{
    WRAPPER_PROLOG_SV("_BaseMO_delete");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);
    delete baseMO;

    _BaseMO_CleanUp();

    WRAPPER_EPILOG_SV
}


/* _BaseMO_GetNQExtWrapper
 *
 * Get the NQExtWrapper associated with the BaseMO.
 *
 * Parameters:
 *   svBaseMO - The NQBaseMO object, wrapped in an SV
 *
 * Returns:
 *   The blessed NQExtWrapper Perl object, wrapped in an SV
 */
SV *
_BaseMO_GetNQExtWrapper(
    SV * svBaseMO)
{
    WRAPPER_PROLOG_SV("_BaseMO_GetNQExtWrapper");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);
    NQExtWrapper & extWrapper = baseMO->GetNQExt();

    SV * sv = newSViv((IV) & extWrapper);
    svResult = BlessNQObject(sv, (char *) "NQExtWrapper", 0);

    WRAPPER_EPILOG_SV
}


/* _BaseMO_GetAMEnvironment
 *
 * Get the AMEnvironment associated with the BaseMO.
 *
 * Parameters:
 *   svBaseMO - The NQBaseMO object, wrapped in an SV
 *
 * Returns:
 *   The blessed AMEnvironment Perl object, wrapped in an SV
 */
SV *
_BaseMO_GetAMEnvironment(
    SV * svBaseMO)
{
    WRAPPER_PROLOG_SV("_BaseMO_GetAMEnvironment");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);
    NQAMEnvironment & amEnvironment = baseMO->GetAMEnvironment();

    SV * sv = newSViv((IV) & amEnvironment);
    svResult = BlessNQObject(sv, (char *) "NQAMEnvironment", 0);

    WRAPPER_EPILOG_SV
}


/* _BaseMO_GetPlatformCode
 *
 * Get the platform code for the machine on which the agent is running.
 *
 * Parameters:
 *   svBaseMO - The NQBaseMO object, wrapped in an SV
 *
 * Returns:
 *   The platform code
 */
SV *
_BaseMO_GetPlatformCode(
    SV * svBaseMO)
{
    WRAPPER_PROLOG_SV("_BaseMO_GetPlatformCode");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);
    int platformCode = baseMO->GetPlatformCode();

    svResult = newSViv(platformCode);

    WRAPPER_EPILOG_SV
}


/* _BaseMO_SetTraceLevel
 *
 * Set the tracing level.  Only those traces which specify a level less
 * than or equal to this value will be traced.
 *
 * Parameters:
 *   svBaseMO - The NQBaseMO object, wrapped in an SV
 *   svLevel  - The global trace level
 *
 * Returns:
 *   undef
 */
SV *
_BaseMO_SetTraceLevel(
    SV * svBaseMO,
    SV * svLevel)
{
    WRAPPER_PROLOG_SV("_BaseMO_SetTraceLevel");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);

    ulong level = SvIV(svLevel);

    NQAMEnvironment  & amEnvironment  = baseMO->GetAMEnvironment();
    NQDebugUtilities & debugUtilities = amEnvironment.GetDebugUtilities();

    debugUtilities.m_traceLevel = level;

    WRAPPER_EPILOG_SV
}


/* _BaseMO_SetTraceSections
 *
 * Set the sections to be traced.  The sections are specified as a bitmask.
 *
 * Parameters:
 *   svBaseMO   - The NQBaseMO object, wrapped in an SV
 *   svSections - The bitmask specifying the sections to trace
 *
 * Returns:
 *   undef
 */
SV *
_BaseMO_SetTraceSections(
    SV * svBaseMO,
    SV * svSections)
{
    WRAPPER_PROLOG_SV("_BaseMO_SetTraceSections");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);

    ulong sections = SvIV(svSections);

    NQAMEnvironment  & amEnvironment  = baseMO->GetAMEnvironment();
    NQDebugUtilities & debugUtilities = amEnvironment.GetDebugUtilities();

    debugUtilities.m_traceSections = sections;

    WRAPPER_EPILOG_SV
}


/* _BaseMO_Trace
 *
 * Write a line to the trace file, if the global trace level is set to
 * a value greater than or equal to the level passed to the Trace method.
 *
 * Parameters:
 *   svBaseMO - The NQBaseMO object, wrapped in an SV
 *   svLevel  - The trace level for this trace
 *   svTrace  - The string to write to the trace file
 *
 * Returns:
 *   undef
 */
SV *
_BaseMO_Trace(
    SV * svBaseMO,
    SV * svLevel,
    SV * svTrace)
{
    WRAPPER_PROLOG_SV("_BaseMO_Trace");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);

    ulong  level = SvIV(svLevel);
    char * trace = SvPV_nolen(svTrace);

    NQAMEnvironment  & amEnvironment  = baseMO->GetAMEnvironment();
    NQDebugUtilities & debugUtilities = amEnvironment.GetDebugUtilities();

    if (debugUtilities.m_traceLevel >= level) {
        debugUtilities.Trace(NQCALLEDFROM,
                             trace);
    }

    WRAPPER_EPILOG_SV
}


/* _BaseMO_TraceSection
 *
 * Write a line to the trace file, if the specified section is enabled
 * in the global trace sections bitmask.
 *
 * Parameters:
 *   svBaseMO  - The NQBaseMO object, wrapped in an SV
 *   svSection - The section with which this trace is associated
 *   svTrace   - The string to write to the trace file
 *
 * Returns:
 *   undef
 */
SV *
_BaseMO_TraceSection(
    SV * svBaseMO,
    SV * svSection,
    SV * svTrace)
{
    WRAPPER_PROLOG_SV("_BaseMO_TraceSection");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);

    ulong  section = SvIV(svSection);
    char * trace   = SvPV_nolen(svTrace);

    NQAMEnvironment  & amEnvironment  = baseMO->GetAMEnvironment();
    NQDebugUtilities & debugUtilities = amEnvironment.GetDebugUtilities();

    if ((debugUtilities.m_traceSections & section) != 0) {
        debugUtilities.Trace(NQCALLEDFROM,
                             trace);
    }

    WRAPPER_EPILOG_SV
}


/* _BaseMO_LogInfo
 *
 * Write a line to the log file.
 *
 * Parameters:
 *   svBaseMO - The NQBaseMO object, wrapped in an SV
 *   svLog    - The string to write to the log file
 *
 * Returns:
 *   undef
 */
SV *
_BaseMO_LogInfo(
    SV * svBaseMO,
    SV * svLogData)
{
    WRAPPER_PROLOG_SV("_BaseMO_LogInfo");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);

    char * logData = SvPV_nolen(svLogData);

    NQAMEnvironment  & amEnvironment  = baseMO->GetAMEnvironment();
    NQDebugUtilities & debugUtilities = amEnvironment.GetDebugUtilities();

    debugUtilities.LogInfo(NQCALLEDFROM,
                           logData);

    WRAPPER_EPILOG_SV
}


/* _BaseMO_Assert
 *
 * Write a message to the assert file.  The actual check for whether an
 * assertion expression is true is done by the higher level Perl code;
 * this method should be called only if an assertion failed.
 *
 * Parameters:
 *   svBaseMO - The NQBaseMO object, wrapped in an SV
 *   svText   - The text to be written to the assert log
 *
 * Returns:
 *   undef
 */
SV *
_BaseMO_Assert(
    SV * svBaseMO,
    SV * svText)
{
    WRAPPER_PROLOG_SV("_BaseMO_Assert");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);

    char * text = SvPV_nolen(svText);

    NQAMEnvironment  & amEnvironment  = baseMO->GetAMEnvironment();
    NQDebugUtilities & debugUtilities = amEnvironment.GetDebugUtilities();

    debugUtilities.Assert(NQCALLEDFROM,
                          text);

    WRAPPER_EPILOG_SV
}


/* _BaseMO_SetProperty
 *
 * Set the value of a BaseMO property.  The property name must be a string
 * recognized as valid by the BaseMO.  The property value can be a simple
 * scalar (int/double/string), or an array or hash reference.
 *
 * Parameters:
 *   svBaseMO        - The NQBaseMO object, wrapped in an SV
 *   svPropertyName  - The name of the property
 *   svPropertyValue - The value of the property
 *
 * Returns:
 *   undef
 */
SV *
_BaseMO_SetProperty(
    SV * svBaseMO,
    SV * svPropertyName,
    SV * svPropertyValue)
{
    WRAPPER_PROLOG_SV("_BaseMO_SetProperty");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);

    char * propertyName = SvPV_nolen(svPropertyName);
    NQValue * nqPropertyValue = NewNQValueFromSV(svPropertyValue);

    baseMO->SetProperty(propertyName,
                        nqPropertyValue,
                        NQCALLEDFROM);

    WRAPPER_EPILOG_SV
}


/* _BaseMO_GetProperty
 *
 * Get the value of a BaseMO property.  The result will be either a simple
 * scalar (int/double/string) or an array or hash reference.
 *
 * Parameters:
 *   svBaseMO       - The NQBaseMO object, wrapped in an SV
 *   SvPropertyName - The name of the property whose value is desired
 *
 * Returns:
 *   The value of the named BaseMO property
 */
SV *
_BaseMO_GetProperty(
    SV * svBaseMO,
    SV * svPropertyName)
{
    WRAPPER_PROLOG_SV("_BaseMO_GetProperty");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);

    char * propertyName = SvPV_nolen(svPropertyName);

    const NQValue & nqPropertyValue = baseMO->GetProperty(propertyName,
                                                          NQCALLEDFROM);
    svResult = NewSVFromNQValue(& nqPropertyValue);

    WRAPPER_EPILOG_SV
}


/* _BaseMO_GetThreadLock
 *
 * Get the thread lock for the specified function.
 *
 * Parameters:
 *   svBaseMO       - The NQBaseMO object, wrapped in an SV
 *   SvFunctionName - The name of the function to be locked
 *
 * Returns:
 *   undef
 */
SV *
_BaseMO_GetThreadLock(
    SV * svBaseMO,
    SV * svFunctionName)
{
    WRAPPER_PROLOG_SV("_BaseMO_GetThreadLock");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);

    char * functionName = SvPV_nolen(svFunctionName);

    baseMO->GetThreadLock(functionName,
                          NQCALLEDFROM);

    WRAPPER_EPILOG_SV
}


/* _BaseMO_ReleaseThreadLock
 *
 * Releases the thread lock for the specified function.
 *
 * Parameters:
 *   svBaseMO       - The NQBaseMO object, wrapped in an SV
 *   SvFunctionName - The name of the function to be locked
 *
 * Returns:
 *   undef
 */
SV *
_BaseMO_ReleaseThreadLock(
    SV * svBaseMO,
    SV * svFunctionName)
{
    WRAPPER_PROLOG_SV("_BaseMO_ReleaseThreadLock");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);

    char * functionName = SvPV_nolen(svFunctionName);

    baseMO->ReleaseThreadLock(functionName,
                              NQCALLEDFROM);

    WRAPPER_EPILOG_SV
}


/* _BaseMO_CompareVersionStrings
 *
 * Compares two version strings.
 *
 * Parameters:
 *   svBaseMO             - The NQBaseMO object, wrapped in an SV
 *   svVersionA           - The first version string
 *   svVersionB           - The second version string
 *   svNumTokensToCompare - Number of tokens in the version
 *                          strings to compare
 *   SvFunctionName - The name of the function to be locked
 *
 * Returns:
 *   1 if svVersionA is later than svVersionB
 *   0 if svVersionA equals svVersionB
 *   -1 if svVersionA is earlier than svVersionB
 */
SV *
_BaseMO_CompareVersionStrings(
    SV * svBaseMO,
    SV * svVersionA,
    SV * svVersionB,
    SV * svNumTokensToCompare)
{
    WRAPPER_PROLOG_SV("_BaseMO_CompareVersionStrings");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);

    char * versionA = SvPV_nolen(svVersionA);
    char * versionB = SvPV_nolen(svVersionB);
    int    numTokensToCompare = SvIV(svNumTokensToCompare);

    int comparisonValue = 
        NQBaseMO::CompareVersionStrings(
            versionA,
            versionB,
            numTokensToCompare,
            NQCALLEDFROM);

    svResult = newSViv((I32) comparisonValue);

    WRAPPER_EPILOG_SV
}


/* _BaseMO_GetDatastreamProperty
 *
 * Get the value of a datastream property.
 *
 * Parameters:
 *   svBaseMO         - The NQBaseMO object, wrapped in an SV
 *   svDatastreamName - The name of the datastream
 *   svPropertyName   - The name of the property
 *
 * Returns:
 *   The value of the named datastream property
 */
SV *
_BaseMO_GetDatastreamProperty(
    SV * svBaseMO,
    SV * svDatastreamName,
    SV * svPropertyName)
{
    WRAPPER_PROLOG_SV("_BaseMO_GetDatastreamProperty");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);

    char * datastreamName = SvPV_nolen(svDatastreamName);
    char * propertyName   = SvPV_nolen(svPropertyName);

    const NQValue & nqValue = baseMO->GetDatastreamProperty(datastreamName,
                                                            propertyName,
                                                            NQCALLEDFROM);
    svResult = NewSVFromNQValue(& nqValue);

    WRAPPER_EPILOG_SV
}


/* _BaseMO_GetKsParameterProperty
 *
 * Get the value of a Knowledge Script parameter property.
 *
 * Parameters:
 *   svBaseMO          - The NQBaseMO object, wrapped in an SV
 *   svKsParameterName - The name of the KS parameter
 *   svPropertyName    - The name of the property
 *
 * Returns:
 *   The value of the named Knowledge Script parameter property
 */
SV *
_BaseMO_GetKsParameterProperty(
    SV * svBaseMO,
    SV * svKsParameterName,
    SV * svPropertyName)
{
    WRAPPER_PROLOG_SV("_BaseMO_GetKsParameterProperty");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);

    char * ksParameterName = SvPV_nolen(svKsParameterName);
    char * propertyName    = SvPV_nolen(svPropertyName);

    const NQValue & nqValue = baseMO->GetKsParameterProperty(ksParameterName,
                                                             propertyName,
                                                             NQCALLEDFROM);
    svResult = NewSVFromNQValue(& nqValue);

    WRAPPER_EPILOG_SV
}


/* _BaseMO_GetThresholdProperty
 *
 * Get the value of a threshold property for a datastream.
 *
 * Parameters:
 *   svBaseMO         - The NQBaseMO object, wrapped in an SV
 *   svDatastreamName - The name of the datastream
 *   svThresholdIndex - The index of the threshold
 *   svPropertyName   - The name of the property
 *
 * Returns:
 *   The value of the specified threshold property
 */
SV *
_BaseMO_GetThresholdProperty(
    SV * svBaseMO,
    SV * svDatastreamName,
    SV * svThresholdIndex,
    SV * svPropertyName)
{
    WRAPPER_PROLOG_SV("_BaseMO_GetThresholdProperty");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);

    uint   thresholdIndex = SvIV(svThresholdIndex);
    char * datastreamName = SvPV_nolen(svDatastreamName);
    char * propertyName   = SvPV_nolen(svPropertyName);

    const NQValue & nqValue = baseMO->GetThresholdProperty(datastreamName,
                                                           thresholdIndex,
                                                           propertyName,
                                                           NQCALLEDFROM);
    svResult = NewSVFromNQValue(& nqValue);

    WRAPPER_EPILOG_SV
}


/* _BaseMO_GetEventFlagsProperty
 *
 * Get the value of an event flags property for an event code.
 *
 * Parameters:
 *   svBaseMO       - The NQBaseMO object, wrapped in an SV
 *   svEventCode    - The event code whose flags are desired
 *   svPropertyName - The name of the property
 *
 * Returns:
 *   The value of the specified property for the event code
 */
SV *
_BaseMO_GetEventFlagsProperty(
    SV * svBaseMO,
    SV * svEventCode,
    SV * svPropertyName)
{
    WRAPPER_PROLOG_SV("_BaseMO_GetEventFlagsProperty");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);

    char * eventCode    = SvPV_nolen(svEventCode);
    char * propertyName = SvPV_nolen(svPropertyName);

    const NQValue & nqValue = baseMO->GetEventFlagsProperty(eventCode,
                                                            propertyName,
                                                            NQCALLEDFROM);
    svResult = NewSVFromNQValue(& nqValue);

    WRAPPER_EPILOG_SV
}


/* _BaseMO_Validate
 *
 * Validate the properties that have been set in the BaseMO.
 *
 * Parameters:
 *   svBaseMO - The NQBaseMO object, wrapped in an SV
 *
 * Returns:
 *   A string indicating a problem if there is one, otherwise undef.
 */
SV *
_BaseMO_Validate(
    SV * svBaseMO)
{
    WRAPPER_PROLOG_SV("_BaseMO_Validate");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);

    STD_WSTRING str = baseMO->Validate(NQCALLEDFROM);

    if (str.length() > 0) {
        svResult = newSVpv(str.c_str(), str.length());
    }

    WRAPPER_EPILOG_SV
}


/* _BaseMO_MoveToFirstTreeViewObject
 *
 * Move to the first TreeView object.
 *
 * Parameters:
 *   svBaseMO - The NQBaseMO object, wrapped in an SV
 *
 * Returns:
 *   True if there is at least one selected TreeView object, false
 *   otherwise.
 */
SV *
_BaseMO_MoveToFirstTreeViewObject(
    SV * svBaseMO)
{
    WRAPPER_PROLOG_SV("_BaseMO_MoveToFirstTreeViewObject");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);

    bool success = baseMO->MoveToFirstTreeViewObject(NQCALLEDFROM);

    svResult = newSViv((I32) success);

    WRAPPER_EPILOG_SV
}


/* _BaseMO_MoveToNextTreeViewObject
 *
 * Move to the next TreeView object.
 *
 * Parameters:
 *   svBaseMO - The NQBaseMO object, wrapped in an SV
 *
 * Returns:
 *   True if there is at least one selected TreeView object, false
 *   otherwise.
 */
SV *
_BaseMO_MoveToNextTreeViewObject(
    SV * svBaseMO)
{
    WRAPPER_PROLOG_SV("_BaseMO_MoveToNextTreeViewObject");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);

    bool success = baseMO->MoveToNextTreeViewObject(NQCALLEDFROM);

    svResult = newSViv((I32) success);

    WRAPPER_EPILOG_SV
}


/* _BaseMO_ValidateResults
 *
 * Validate the results collected for a TreeView object.
 *
 * Parameters:
 *   svBaseMO        - The NQBaseMO object, wrapped in an SV
 *   svObjectResults - The NQTreeViewObjectResults object, wrapped in an SV
 *
 * Returns:
 *   undef
 */
SV *
_BaseMO_ValidateResults(
    SV * svBaseMO,
    SV * svObjectResults)
{
    WRAPPER_PROLOG_SV("_BaseMO_ValidateResults");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);

    NQTreeViewObjectResults * objectResults =
            (NQTreeViewObjectResults *) SvIV(svObjectResults);

    baseMO->ValidateResults(* objectResults,
                            NQCALLEDFROM);

    WRAPPER_EPILOG_SV
}


/* _BaseMO_CalculateDeltaBetweenIterations
 *
 * Calculate the delta for datastreams for which the _calculateDelta
 * property is true.
 *
 * Parameters:
 *   svBaseMO        - The NQBaseMO object, wrapped in an SV
 *   svObjectResults - The NQTreeViewObjectResults object, wrapped in an SV
 *
 * Returns:
 *   undef
 */
SV *
_BaseMO_CalculateDeltaBetweenIterations(
    SV * svBaseMO,
    SV * svObjectResults)
{
    WRAPPER_PROLOG_SV("_BaseMO_CalculateDeltaBetweenIterations");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);

    NQTreeViewObjectResults * objectResults =
            (NQTreeViewObjectResults *) SvIV(svObjectResults);

    baseMO->CalculateDeltaBetweenIterations(* objectResults,
                                            NQCALLEDFROM);

    WRAPPER_EPILOG_SV
}


/* _BaseMO_CheckIfThresholdsCrossed
 *
 * Check to see whether any thresholds have been crossed.
 *
 * Parameters:
 *   svBaseMO        - The NQBaseMO object, wrapped in an SV
 *   svObjectResults - The NQTreeViewObjectResults object, wrapped in an SV
 *
 * Returns:
 *   undef
 */
SV *
_BaseMO_CheckIfThresholdsCrossed(
    SV * svBaseMO,
    SV * svObjectResults)
{
    WRAPPER_PROLOG_SV("_BaseMO_CheckIfThresholdsCrossed");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);

    NQTreeViewObjectResults * objectResults =
            (NQTreeViewObjectResults *) SvIV(svObjectResults);

    baseMO->CheckIfThresholdsCrossed(* objectResults,
                                     NQCALLEDFROM);

    WRAPPER_EPILOG_SV
}


/* _BaseMO_GetCurrentTreeViewObjectDetail
 *
 * Get the text for the specified detail for the current TreeView object.
 *
 * Parameters:
 *   svBaseMO     - The NQBaseMO object, wrapped in an SV
 *   svDetailName - The name of the desired detail
 *
 * Returns:
 *   The detail text for the TreeView object
 */
SV *
_BaseMO_GetCurrentTreeViewObjectDetail(
    SV * svBaseMO,
    SV * svDetailName)
{
    WRAPPER_PROLOG_SV("_BaseMO_GetCurrentTreeViewObjectDetail");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);

    char * detailName = SvPV_nolen(svDetailName);

    STD_WSTRING str = baseMO->GetCurrentTreeViewObjectDetail(detailName,
                                                             NQCALLEDFROM);
    svResult = newSVpv(str.c_str(), str.length());

    WRAPPER_EPILOG_SV
}


/* _BaseMO_GetCurrentTreeViewObjectName
 *
 * Get the name of the current TreeView object.
 *
 * Parameters:
 *   svBaseMO - The NQBaseMO object, wrapped in an SV
 *
 * Returns:
 *   The name of the current TreeView object
 */
SV *
_BaseMO_GetCurrentTreeViewObjectName(
    SV * svBaseMO)
{
    WRAPPER_PROLOG_SV("_BaseMO_GetCurrentTreeViewObjectName");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);

    STD_WSTRING str = baseMO->GetCurrentTreeViewObjectName(NQCALLEDFROM);
    svResult = newSVpv(str.c_str(), str.length());

    WRAPPER_EPILOG_SV
}


/* _BaseMO_GetCurrentTreeViewObjectLeafName
 *
 * Get the leaf name of the current TreeView object.
 *
 * Parameters:
 *   svBaseMO - The NQBaseMO object, wrapped in an SV
 *
 * Returns:
 *   The name of the current TreeView object
 */
SV *
_BaseMO_GetCurrentTreeViewObjectLeafName(
    SV * svBaseMO)
{
    WRAPPER_PROLOG_SV("_BaseMO_GetCurrentTreeViewObjectLeafName");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);

    STD_WSTRING str = baseMO->GetCurrentTreeViewObjectLeafName(NQCALLEDFROM);
    svResult = newSVpv(str.c_str(), str.length());

    WRAPPER_EPILOG_SV
}


/* _BaseMO_GetCurrentObjectTypeIndex
 *
 * Get the index of the current TreeView object type.
 *
 * Parameters:
 *   svBaseMO - The NQBaseMO object, wrapped in an SV
 *
 * Returns:
 *   The index of the current TreeView object type
 */
SV *
_BaseMO_GetCurrentObjectTypeIndex(
    SV * svBaseMO)
{
    WRAPPER_PROLOG_SV("_BaseMO_GetCurrentObjectTypeIndex");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);

    long index = baseMO->GetCurrentObjectTypeIndex(NQCALLEDFROM);
    svResult = newSViv(index);

    WRAPPER_EPILOG_SV
}


/* _BaseMO_GetCurrentObjectTypeAsString
 *
 * Get the name of the object type currently being processed.
 *
 * Parameters:
 *   svBaseMO - The NQBaseMO object, wrapped in an SV
 *
 * Returns:
 *   The name of the object type being processed
 */
SV *
_BaseMO_GetCurrentObjectTypeAsString(
    SV * svBaseMO)
{
    WRAPPER_PROLOG_SV("_BaseMO_GetCurrentObjectTypeAsString");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);

    STD_WSTRING str = baseMO->GetCurrentObjectTypeAsString(NQCALLEDFROM);
    svResult = newSVpv(str.c_str(), str.length());

    WRAPPER_EPILOG_SV
}


/* _BaseMO_GetCurrentObjectInstanceIndex
 *
 * Get the index of the current TreeView object instance.
 *
 * Parameters:
 *   svBaseMO - The NQBaseMO object, wrapped in an SV
 *
 * Returns:
 *   The index of the current TreeView object instance
 */
SV *
_BaseMO_GetCurrentObjectInstanceIndex(
    SV * svBaseMO)
{
    WRAPPER_PROLOG_SV("_BaseMO_GetCurrentObjectInstanceIndex");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);

    long index = baseMO->GetCurrentObjectInstanceIndex(NQCALLEDFROM);
    svResult = newSViv(index);

    WRAPPER_EPILOG_SV
}


/* _BaseMO_GetTreeViewObjectDetail
 *
 * Get the object detail for the specified TreeView instance.
 *
 * Parameters:
 *   svBaseMO              - The NQBaseMO object, wrapped in an SV
 *   svObjectTypeIndex     - The index of the object type
 *   svObjectInstanceIndex - The index of the object instance
 *   svDetailName          - The name of the desired detail
 *
 * Returns:
 *   The detail text associated with the specified object instance
 */
SV *
_BaseMO_GetTreeViewObjectDetail(
    SV * svBaseMO,
    SV * svObjectTypeIndex,
    SV * svObjectInstanceIndex,
    SV * svDetailName)
{
    WRAPPER_PROLOG_SV("_BaseMO_GetTreeViewObjectDetail");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);

    long   objectTypeIndex     = SvIV(svObjectTypeIndex);
    long   objectInstanceIndex = SvIV(svObjectInstanceIndex);
    char * detailName          = SvPV_nolen(svDetailName);

    STD_WSTRING str = baseMO->GetTreeViewObjectDetail(objectTypeIndex,
                                                      objectInstanceIndex,
                                                      detailName,
                                                      NQCALLEDFROM);
    svResult = newSVpv(str.c_str(), str.length());

    WRAPPER_EPILOG_SV
}


/* _BaseMO_GetMessageTemplate
 *
 * Return the message template string associated with the given ID.
 *
 * Parameters:
 *   svBaseMO            - The NQBaseMO object, wrapped in an SV
 *   svMessageSymbolicID - The symbolic message ID
 *
 * Returns:
 *   The message template string
 */
SV *
_BaseMO_GetMessageTemplate(
    SV * svBaseMO,
    SV * svMessageSymbolicID)
{
    WRAPPER_PROLOG_SV("_BaseMO_GetMessageTemplate");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);

    char * messageSymbolicID = SvPV_nolen(svMessageSymbolicID);

    STD_WSTRING value = baseMO->GetMessageTemplate(messageSymbolicID,
                                                   NQCALLEDFROM);

    svResult = newSVpv(value.c_str(), value.length());

    WRAPPER_EPILOG_SV
}


/* _BaseMO_SetPrincipalMO
 *
 * Sets a pointer to the principal MO
 *
 * Parameters:
 *   svBaseMO      - The NQBaseMO object, wrapped in an SV
 *   svPrincipalMO - A pointer to the principal MO
 *
 * Returns:
 *   undef
 */
SV *
_BaseMO_SetPrincipalMO(
    SV * svBaseMO,
    SV * svPrincipalMO)
{
    WRAPPER_PROLOG_SV("_BaseMO_SetPrincipalMO");

    NQBaseMO * baseMO = (NQBaseMO *) SvIV(svBaseMO);
    NQBaseMO * principalMO = (NQBaseMO *) SvIV(svPrincipalMO);

    baseMO->SetPrincipalMO(principalMO, NQCALLEDFROM);

    WRAPPER_EPILOG_SV
}


}
