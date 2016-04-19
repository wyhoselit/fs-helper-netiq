//------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//------------------------------------------------------------------------------

#ifdef __cplusplus
extern "C" {
#endif

    extern SV * 
    _BaseMO_new(
        SV * svTestMode);

    extern SV * 
    _BaseMO_delete(
        SV * svBaseMO);

    extern SV * 
    _BaseMO_Initialize(
		SV * svBaseMO,
		SV * svTestMode);

    extern SV * 
    _BaseMO_CleanUp();

    extern SV * 
    _BaseMO_GetNQExtWrapper(
        SV * svBaseMO);

    extern SV * 
    _BaseMO_GetAMEnvironment(
        SV * svBaseMO);

    extern SV * 
    _BaseMO_GetPlatformCode(
        SV * svBaseMO);

    extern SV * 
    _BaseMO_SetTraceLevel(
        SV * svBaseMO,
        SV * svLevel);

    extern SV * 
    _BaseMO_SetTraceSections(
        SV * svBaseMO,
        SV * svSections);

    extern SV * 
    _BaseMO_Trace(
        SV * svBaseMO,
        SV * svLevel,
        SV * svTrace);

    extern SV * 
    _BaseMO_TraceSection(
        SV * svBaseMO,
        SV * svSection,
        SV * svTrace);

    extern SV * 
    _BaseMO_LogInfo(
        SV * svBaseMO,
        SV * svLogData);

    extern SV * 
    _BaseMO_Assert(
        SV * svBaseMO,
        SV * svText);

    extern SV * 
    _BaseMO_SetProperty(
        SV * svBaseMO,
        SV * svKey,
        SV * svValue);

    extern SV * 
    _BaseMO_GetProperty(
        SV * svBaseMO,
        SV * svKey);

    extern SV * 
    _BaseMO_GetThreadLock(
        SV * svBaseMO,
        SV * svFunctionName);

    extern SV * 
    _BaseMO_ReleaseThreadLock(
        SV * svBaseMO,
        SV * svFunctionName);

    extern SV * 
    _BaseMO_CompareVersionStrings(
        SV * svBaseMO,
        SV * svVersionA,
        SV * svVersionB,
        SV * svNumTokensToCompare);

    extern SV * 
    _BaseMO_GetDatastreamProperty(
        SV * svBaseMO,
        SV * svDatastreamName,
        SV * svPropertyName);

    extern SV * 
    _BaseMO_GetKsParameterProperty(
        SV * svBaseMO,
        SV * svKsParameterName,
        SV * svPropertyName);

    extern SV * 
    _BaseMO_GetThresholdProperty(
        SV * svBaseMO,
        SV * svDatastreamName,
        SV * svThresholdIndex,
        SV * svPropertyName);

    extern SV * 
    _BaseMO_GetEventFlagsProperty(
        SV * svBaseMO,
        SV * svEventCode,
        SV * svPropertyName);

    extern SV * 
    _BaseMO_Validate(
        SV * svBaseMO);

    extern SV * 
    _BaseMO_MoveToFirstTreeViewObject(
        SV * svBaseMO);

    extern SV * 
    _BaseMO_MoveToNextTreeViewObject(
        SV * svBaseMO);

    extern SV * 
    _BaseMO_ValidateResults(
        SV * svBaseMO,
        SV * svObjectResults);

    extern SV * 
    _BaseMO_CalculateDeltaBetweenIterations(
        SV * svBaseMO,
        SV * svObjectResults);

    extern SV * 
    _BaseMO_CheckIfThresholdsCrossed(
        SV * svBaseMO,
        SV * svObjectResults);

    extern SV * 
    _BaseMO_GetCurrentTreeViewObjectDetail(
        SV * svBaseMO,
        SV * svDetailName);

    extern SV * 
    _BaseMO_GetCurrentTreeViewObjectName(
        SV * svBaseMO);

    extern SV * 
    _BaseMO_GetCurrentTreeViewObjectLeafName(
        SV * svBaseMO);

    extern SV * 
    _BaseMO_GetCurrentObjectTypeIndex(
        SV * svBaseMO);

    extern SV * 
    _BaseMO_GetCurrentObjectTypeAsString(
        SV * svBaseMO);

    extern SV * 
    _BaseMO_GetCurrentObjectInstanceIndex(
        SV * svBaseMO);

    extern SV * 
    _BaseMO_GetTreeViewObjectDetail(
        SV * svBaseMO,
        SV * svObjectTypeIndex,
        SV * svObjectInstanceIndex,
        SV * svDetailName);

    extern SV * 
    _BaseMO_SetRecognizedProperties(
        SV * svBaseMO,
        SV * svPropertyNames);

    extern SV * 
    _BaseMO_SetRecognizedDatastreamProperties(
        SV * svBaseMO,
        SV * svPropertyNames);

    extern SV * 
    _BaseMO_GetMessageTemplate(
        SV * svBaseMO,
        SV * svMessageSymbolicID);

    extern SV * 
    _BaseMO_SetPrincipalMO(
        SV * svBaseMO,
        SV * svPrincipalMO);

#ifdef __cplusplus
}
#endif

