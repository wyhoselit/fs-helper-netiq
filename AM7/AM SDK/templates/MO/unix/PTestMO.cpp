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
#include "PBaseMO.h"
#include "../common/TestMO.h"


extern "C" {

//------------------------------------------------------------------------------
//
// TestMO Implementation
//
//------------------------------------------------------------------------------

/* _TestMO_new
 *
 * Construct an SV containing a pointer to a new TestMO object, and return
 * a pointer to the SV.
 *
 * Parameters:
 *   testMode - True to run in test mode, false (the default) otherwise
 *
 * Returns:
 *   A new TestMO object instance
 */
SV *
_TestMO_new(SV * svTestMode)
{
    //
    // Note: We can't use the NQCALLSTACK macro until AFTER the
    //       callstack code has been initialized, so we use the
    //	     "NO_CALLSTACK" macro here.
    //
    WRAPPER_PROLOG_SV_NO_CALLSTACK("_TestMO_new");

    TestMO * mo = new TestMO();
    svResult = newSViv((IV) mo);

    //
    // Initialze the NQBaseMO (our "superclass").
    // This initialization is REQUIRED.
    //
    _BaseMO_Initialize(svResult, svTestMode);

    WRAPPER_EPILOG_SV
}


/* _TestMO_delete
 *
 * Destruct the TestMO object pointed to by the SV.
 *
 * Parameters:
 *   svTestMO - The TestMO object, wrapped in an SV
 *
 * Returns:
 *   undef
 */
SV *
_TestMO_delete(
    SV * svTestMO)
{
    WRAPPER_PROLOG_SV("_TestMO_delete");

    //
    // Deallocate the underlying TestMO object.
    //
    TestMO * mo = (TestMO *) SvIV(svTestMO);
    delete mo;

    //
    // Deallocate NQBaseMO resources.
    //
    _BaseMO_CleanUp();

    WRAPPER_EPILOG_SV
}



/* _TestMO_GetMOVersion
 *
 * Returns the version of the MO.
 *
 * Parameters:
 *   svTestMO - The TestMO object, wrapped in an SV
 *
 * Returns:
 *   undef
 */
SV *
_TestMO_GetMOVersion(
    SV * svTestMO)
{
    WRAPPER_PROLOG_SV("_TestMO_GetMOVersion");

    TestMO * mo = (TestMO *) SvIV(svTestMO);

    const STD_WSTRING moVersion = mo->GetMOVersion(NQCALLEDFROM);

    svResult = newSVpv(moVersion.c_str(), moVersion.length());

    WRAPPER_EPILOG_SV
}



// TODO - Insert Custom Methods Here


} // extern "C"
