//------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//------------------------------------------------------------------------------

#define HAS_BOOL 1
#define __HPACC_USING_MULTIPLIES_IN_FUNCTIONAL

#include "NQValue.h"
#include "NQCallStack.h"
#include "NQExceptions.h"
#include "NQDebugUtilities.h"
#include "NQAMEnvironment.h"
#include "NQExtWrapper.h"

#include "AMSDK.h"
#include "AMSDKUtil.h"
#include "PAMEnvironment.h"


extern "C" {

//------------------------------------------------------------------------------
//
// AMEnvironment Implementation
//
//------------------------------------------------------------------------------

/* _AMEnvironment_SetLogFile
 *
 * Set the log file.  This should be called only when in test mode.
 *
 * Parameters:
 *   svFileName - The pathname of the log file
 *
 * Returns:
 *   undef
 */
SV *
_AMEnvironment_SetLogFile(
    SV * svAMEnvironment,
    SV * svDirectory,
    SV * svFileName)
{
    WRAPPER_PROLOG_SV("_AMEnvironment_SetLogFile");

    NQAMEnvironment * amEnvironment = (NQAMEnvironment *) SvIV(svAMEnvironment);

    char * directory = SvPV_nolen(svDirectory);
    char * fileName  = SvPV_nolen(svFileName);

    amEnvironment->SetProperties(directory,
                                 fileName,
                                 fileName,
                                 fileName,
                                 NQCALLEDFROM);

    WRAPPER_EPILOG_SV
}


/* _AMEnvironment_SetJobID
 *
 * Set the job id.
 *
 * Parameters:
 *   svJobID - The job id
 *
 * Returns:
 *   undef
 */
SV *
_AMEnvironment_SetJobID(
    SV * svAMEnvironment,
    SV * svJobID)
{
    WRAPPER_PROLOG_SV("_AMEnvironment_SetJobID");

    NQAMEnvironment * amEnvironment = (NQAMEnvironment *) SvIV(svAMEnvironment);

    long jobID = SvIV(svJobID);

    amEnvironment->SetJobID(jobID);

    WRAPPER_EPILOG_SV
}


/* _AMEnvironment_GetJobID
 *
 * Get the job id.
 *
 * Parameters:
 *   None
 *
 * Returns:
 *   undef
 */
SV *
_AMEnvironment_GetJobID(
    SV * svAMEnvironment)
{
    WRAPPER_PROLOG_SV("_AMEnvironment_GetJobID");

    NQAMEnvironment * amEnvironment = (NQAMEnvironment *) SvIV(svAMEnvironment);

    long jobID = amEnvironment->GetJobID();

    svResult = newSViv(jobID);

    WRAPPER_EPILOG_SV
}


/* _AMEnvironment_SetMachineName
 *
 * Set the machine name.
 *
 * Parameters:
 *   svMachineName - The machine name
 *
 * Returns:
 *   undef
 */
SV *
_AMEnvironment_SetMachineName(
    SV * svAMEnvironment,
    SV * svMachineName)
{
    WRAPPER_PROLOG_SV("_AMEnvironment_SetMachineName");

    NQAMEnvironment * amEnvironment = (NQAMEnvironment *) SvIV(svAMEnvironment);

    char * machineName = SvPV_nolen(svMachineName);

    amEnvironment->SetMachineName(machineName);

    WRAPPER_EPILOG_SV
}


/* _AMEnvironment_GetMachineName
 *
 * Get the machine name.
 *
 * Parameters:
 *   None
 *
 * Returns:
 *   undef
 */
SV *
_AMEnvironment_GetMachineName(
    SV * svAMEnvironment)
{
    WRAPPER_PROLOG_SV("_AMEnvironment_GetMachineName");

    NQAMEnvironment * amEnvironment = (NQAMEnvironment *) SvIV(svAMEnvironment);

    STD_WSTRING str = amEnvironment->GetMachineName();

    svResult = newSVpv(str.c_str(), str.length());

    WRAPPER_EPILOG_SV
}


/* _AMEnvironment_SetScriptInterval
 *
 * Set the script interval, in seconds.
 *
 * Parameters:
 *   svInterval - The script interval
 *
 * Returns:
 *   undef
 */
SV *
_AMEnvironment_SetScriptInterval(
    SV * svAMEnvironment,
    SV * svInterval)
{
    WRAPPER_PROLOG_SV("_AMEnvironment_SetScriptInterval");

    NQAMEnvironment * amEnvironment = (NQAMEnvironment *) SvIV(svAMEnvironment);

    long interval = SvIV(svInterval);

    amEnvironment->SetScriptInterval(interval);

    WRAPPER_EPILOG_SV
}


/* _AMEnvironment_GetScriptInterval
 *
 * Get the script interval, in seconds.
 *
 * Parameters:
 *   None
 *
 * Returns:
 *   undef
 */
SV *
_AMEnvironment_GetScriptInterval(
    SV * svAMEnvironment)
{
    WRAPPER_PROLOG_SV("_AMEnvironment_GetScriptInterval");

    NQAMEnvironment * amEnvironment = (NQAMEnvironment *) SvIV(svAMEnvironment);

    long interval = amEnvironment->GetScriptInterval();

    svResult = newSViv(interval);

    WRAPPER_EPILOG_SV
}


/* _AMEnvironment_SetIterationCount
 *
 * Set the current iteration count.
 *
 * Parameters:
 *   svIteration - The current iteration
 *
 * Returns:
 *   undef
 */
SV *
_AMEnvironment_SetIterationCount(
    SV * svAMEnvironment,
    SV * svIteration)
{
    WRAPPER_PROLOG_SV("_AMEnvironment_SetIterationCount");

    NQAMEnvironment * amEnvironment = (NQAMEnvironment *) SvIV(svAMEnvironment);

    long iteration = SvIV(svIteration);

    amEnvironment->SetIterationCount(iteration);

    WRAPPER_EPILOG_SV
}


/* _AMEnvironment_GetIterationCount
 *
 * Get the current iteration count.
 *
 * Parameters:
 *   None
 *
 * Returns:
 *   undef
 */
SV *
_AMEnvironment_GetIterationCount(
    SV * svAMEnvironment)
{
    WRAPPER_PROLOG_SV("_AMEnvironment_GetIterationCount");

    NQAMEnvironment * amEnvironment = (NQAMEnvironment *) SvIV(svAMEnvironment);

    long iteration = amEnvironment->GetIterationCount();

    svResult = newSViv(iteration);

    WRAPPER_EPILOG_SV
}


/* _AMEnvironment_SetSecurityContext
 *
 * Set the security context.
 *
 * Parameters:
 *   svLabel       - The label
 *   svSubLabel    - The sublabel
 *   svValue1      - The first value associated with the label/sublabel
 *   svValue2      - The second value associated with the label/sublabel
 *   svValue3      - The third value associated with the label/sublabel
 *   svEncryptValues - True if the values should be stored in encrypted form
 *
 * Returns:
 *   undef
 */
SV *
_AMEnvironment_SetSecurityContext(
    SV * svAMEnvironment,
    SV * svLabel,
    SV * svSubLabel,
    SV * svValue1,
    SV * svValue2,
    SV * svValue3,
    SV * svEncryptValues)
{
    WRAPPER_PROLOG_SV("_AMEnvironment_SetSecurityContext");

    NQAMEnvironment * amEnvironment = (NQAMEnvironment *) SvIV(svAMEnvironment);

    char * label       = SvPV_nolen(svLabel);
    char * sublabel    = SvPV_nolen(svSubLabel);
    char * value1      = SvPV_nolen(svValue1);
    char * value2      = SvPV_nolen(svValue2);
    char * value3      = SvPV_nolen(svValue3);
    int    encryptValues = SvIV(svEncryptValues);

    amEnvironment->SetSecurityContext(label,
                                      sublabel,
                                      value1,
                                      value2,
                                      value3,
                                      encryptValues);

    WRAPPER_EPILOG_SV
}


/* _AMEnvironment_GetSecurityContext
 *
 * Get the security context.
 *
 * Parameters:
 *   svLabel       - The label
 *   svSubLabel    - The sublabel
 *
 * Returns:
 *   undef
 */
AV *
_AMEnvironment_GetSecurityContext(
    SV * svAMEnvironment,
    SV * svLabel,
    SV * svSubLabel)
{
    WRAPPER_PROLOG_AV("_AMEnvironment_GetSecurityContext");

    NQAMEnvironment * amEnvironment = (NQAMEnvironment *) SvIV(svAMEnvironment);

    char * label    = SvPV_nolen(svLabel);
    char * sublabel = SvPV_nolen(svSubLabel);

    STD_WSTRING value1, value2, value3;
    bool isEncrypted;

    amEnvironment->GetSecurityContext(label,
                                      sublabel,
                                      value1,
                                      value2,
                                      value3,
                                      isEncrypted);

    av_push(avResult, newSVpv(value1.c_str(), value1.length()));
    av_push(avResult, newSVpv(value2.c_str(), value2.length()));
    av_push(avResult, newSVpv(value3.c_str(), value3.length()));
    av_push(avResult, newSViv(isEncrypted));

    WRAPPER_EPILOG_AV
}


/* _AMEnvironment_SetAgentVersion
 *
 * Set the agent version.
 *
 * Parameters:
 *   svAgentVersion - The agent version
 *
 * Returns:
 *   undef
 */
SV *
_AMEnvironment_SetAgentVersion(
    SV * svAMEnvironment,
    SV * svAgentVersion)
{
    WRAPPER_PROLOG_SV("_AMEnvironment_SetAgentVersion");

    NQAMEnvironment * amEnvironment = (NQAMEnvironment *) SvIV(svAMEnvironment);

    char * agentVersion = SvPV_nolen(svAgentVersion);

    amEnvironment->SetAgentVersion(agentVersion);

    WRAPPER_EPILOG_SV
}


/* _AMEnvironment_GetAgentVersion
 *
 * Get the agent version.
 *
 * Parameters:
 *   None
 *
 * Returns:
 *   undef
 */
SV *
_AMEnvironment_GetAgentVersion(
    SV * svAMEnvironment)
{
    WRAPPER_PROLOG_SV("_AMEnvironment_GetAgentVersion");

    NQAMEnvironment * amEnvironment = (NQAMEnvironment *) SvIV(svAMEnvironment);

    STD_WSTRING str = amEnvironment->GetAgentVersion();

    svResult = newSVpv(str.c_str(), str.length());

    WRAPPER_EPILOG_SV
}



}
