//------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//------------------------------------------------------------------------------

#ifdef __cplusplus
extern "C" {
#endif

    extern SV * 
    _AMEnvironment_SetLogFile(
        SV * svAMEnvironment,
        SV * svDirectory,
        SV * svFileName);

    extern SV * 
    _AMEnvironment_SetJobID(
        SV * svAMEnvironment,
        SV * svJobID);

    extern SV * 
    _AMEnvironment_GetJobID(
        SV * svAMEnvironment);

    extern SV * 
    _AMEnvironment_SetMachineName(
        SV * svAMEnvironment,
        SV * svMachineName);

    extern SV * 
    _AMEnvironment_GetMachineName(
        SV * svAMEnvironment);

    extern SV * 
    _AMEnvironment_SetScriptInterval(
        SV * svAMEnvironment,
        SV * svInterval);

    extern SV * 
    _AMEnvironment_GetScriptInterval(
        SV * svAMEnvironment);

    extern SV * 
    _AMEnvironment_SetIterationCount(
        SV * svAMEnvironment,
        SV * svIteration);

    extern SV * 
    _AMEnvironment_GetIterationCount(
        SV * svAMEnvironment);

    extern SV * 
    _AMEnvironment_SetSecurityContext(
        SV * svAMEnvironment,
        SV * svLabel,
        SV * svSubLabel,
        SV * svValue1,
        SV * svValue2,
        SV * svValue3,
        SV * svEncryptValues);

    extern AV * 
    _AMEnvironment_GetSecurityContext(
        SV * svAMEnvironment,
        SV * svLabel,
        SV * svSubLabel);

    extern SV * 
    _AMEnvironment_SetAgentVersion(
        SV * svAMEnvironment,
        SV * svAgentVersion);

    extern SV * 
    _AMEnvironment_GetAgentVersion(
        SV * svAMEnvironment);

#ifdef __cplusplus
}
#endif
