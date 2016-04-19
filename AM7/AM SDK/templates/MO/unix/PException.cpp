//------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//------------------------------------------------------------------------------

#define __HPACC_USING_MULTIPLIES_IN_FUNCTIONAL

#include "NQCallStack.h"
#include "NQExceptions.h"
#include "NQDebugUtilities.h"

#include "AMSDK.h"
#include "AMSDKUtil.h"
#include "PException.h"
#include "NQExceptionToXmlDetail.h"

#include <time.h>


extern "C" {

//------------------------------------------------------------------------------
//
// Exception Implementation
//
//------------------------------------------------------------------------------


/* _Exception_new
 *
 * Construct an Exception object from the NQRuntimeError object.
 *
 * Parameters:
 *   exception     - The NQRuntimeError (or subclass) exception
 *   exceptionType - A string representing the type of exception
 *
 * Returns:
 *   A new Exception object
 */
SV *
_Exception_new(void * vexception, char * exceptionType)
{
    WRAPPER_PROLOG_SV("_Exception_new");

    NQRuntimeError * exception = (NQRuntimeError *) vexception;

    HV * hv = newHV();

    if (exception != NULL) {
        SV * svType = newSVpv(exceptionType, 0);
        StoreHV(hv, "Type", svType);

        SV * svDetails = newSVpv(exception->GetErrorDetails().c_str(), 0);
        StoreHV(hv, "Details", svDetails);

        SV * svStack = newSVpv(exception->GetCallStack().c_str(), 0);
        StoreHV(hv, "CallStack", svStack);

        SV * svTime = newSViv(exception->GetTimeOfOccurrence());
        StoreHV(hv, "OccurrenceTime", svTime);

        SV * svXML = newSVpv(NQExceptionToXmlDetail::ConvertToXmlDetailTable(*exception, DEFAULT_SUPPORT_MESSAGE).c_str(), 0);
        StoreHV(hv, "DetailXML", svXML);
    }
    else {
        SV * svType = newSVpv(exceptionType, 0);
        StoreHV(hv, "Type", svType);

        SV * svDetails = newSVpv("(Unknown)", 0);
        StoreHV(hv, "Details", svDetails);

        SV * svStack = newSVpv("(Unknown)", 0);
        StoreHV(hv, "CallStack", svStack);

        SV * svTime = newSViv(0);
        StoreHV(hv, "OccurrenceTime", svTime);
    }

    SV * svHash  = newRV_noinc((SV *) hv);
    HV * hvStash = gv_stashpv("NetIQ::AMSDK::Exception", 0);

    svResult = sv_bless(svHash, hvStash);

    WRAPPER_EPILOG_SV
}


/* _Exception_throw
 *
 * Throw the exception.  This calls the Perl croak function, which emulates
 * a Perl "die" statement.  However, unlike die, this function sets $@ to a
 * bless Exception reference.  Application code must wrap calls in an eval
 * and examine $@ to determine whether an exception has occurred.
 *
 * Parameters:
 *   svException - The Exception object to throw
 *
 * Returns:
 *   None - This method throws an exception and never returns
 */
void
_Exception_Throw(SV * svException)
{
    SetPerlContext();
    PerlInterpreter * my_perl = GetPerlContext();

    SV * errSV = get_sv("@", true);
    sv_setsv(errSV, svException);
    croak(Nullch);
}

}
