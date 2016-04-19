//------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//------------------------------------------------------------------------------

#define __HPACC_USING_MULTIPLIES_IN_FUNCTIONAL

#include <ctype.h>
#include "NQValue.h"
#include "NQCallStack.h"
#include "NQStringList.h"
#include "NQExceptions.h"
#include "NQDebugUtilities.h"
#include "NQPortableFunctions.h"
#include "NQMutex.h"
#include "AMSDK.h"
#include "AMSDKUtil.h"


extern "C" {

//------------------------------------------------------------------------------
//
// Utility Functions
//
//------------------------------------------------------------------------------

/* IsUndef
 *
 * Return true if the sv is undef, false otherwise.
 *
 * Parameters:
 *   sv - The value to be examined
 *
 * Returns:
 *   True if undefined, false otherwise.
 */
bool
IsUndef(SV * sv)
{
    NQCALLSTACK("IsUndef");

    PerlInterpreter * my_perl = GetPerlContext();

    return (sv == & PL_sv_undef) || (SvTYPE(sv) == SVt_NULL);
}


/* IsInteger
 *
 * Return true if the sv is an integer, false otherwise.
 *
 * Parameters:
 *   sv - The value to be examined
 *
 * Returns:
 *   True if the sv is an integer, false otherwise.
 */
bool
IsInteger(SV * sv)
{
    NQCALLSTACK("IsInteger");

    PerlInterpreter * my_perl = GetPerlContext();

    char * str = SvPV_nolen(sv);
    int length = strlen(str);

    bool isInteger = true;

    if (length == 0) {
        isInteger = false;
    }
    else {
        for (int i = 0; i < length; ++i) {
            if (! isdigit(str[i])) {
                isInteger = false;
                break;
            }
        }
    }

    return isInteger;
}


/* IsFloat
 *
 * Return true if the sv is floating point number, false otherwise.
 *
 * Parameters:
 *   sv - The value to be examined
 *
 * Returns:
 *   True if the sv is a floating point number, false otherwise.
 */
bool
IsFloat(SV * sv)
{
    NQCALLSTACK("IsFloat");

    PerlInterpreter * my_perl = GetPerlContext();

    char * str = SvPV_nolen(sv);
    int length = strlen(str);

    bool isFloat = true;
    int gotDotAt = -1;
    int gotEAt = -1;

    if (length == 0) {
        isFloat = false;
    }
    else {
        if (str[0] == '-') {
            str++;
        }
        for (int i = 0; i < length; ++i) {
            if (! isdigit(str[i])) {
                if (str[i] == '.' && (gotDotAt == -1)) {
                    gotDotAt = i;
                }
                else if ((str[i] == 'e' || str[i] == 'E') && (gotEAt == -1)) {
                    gotEAt = i;
                }
                else if (str[i] != '-' || (gotEAt == i-1)) {
                    isFloat = false;
                    break;
                }
            }
        }
    }

    return isFloat;
}


/* FetchAV
 *
 * Fetch an SV from an AV.  Return undef if there is no such element in the
 * array.
 *
 * Parameters:
 *   av    - The array to fetch the SV from
 *   index - The index of the element to be fetched
 *
 * Returns:
 *   The fetched SV, or undef if there is no such element
 */
SV *
FetchAV(AV * av, int index)
{
    NQCALLSTACK("FetchAV");

    PerlInterpreter * my_perl = GetPerlContext();

    SV ** psv = av_fetch(av, index, 0);
    return (psv != NULL) ? *psv : & PL_sv_undef;
}


/* FetchHV
 *
 * Fetch an SV from an HV.  Return undef if there is no such element in the
 * hash.
 *
 * Parameters:
 *   hv  - The hash to fetch the SV from
 *   key - The key whose value is desired
 *
 * Returns:
 *   The fetched SV, or undef if the key does not exist
 */
SV *
FetchHV(HV * hv, const char * key)
{
    NQCALLSTACK("FetchHV");

    PerlInterpreter * my_perl = GetPerlContext();

    SV ** psv = hv_fetch(hv, key, strlen(key), 0);
    return (psv != NULL) ? *psv : & PL_sv_undef;
}


/* StoreHV
 *
 * Store a key/value pair in an HV.
 * hash.
 *
 * Parameters:
 *   hv    - The hash to store the key/value pair in
 *   key   - The key (a string)
 *   value - The value (an SV)
 *
 * Returns:
 *   Nothing
 */
void
StoreHV(HV * hv, const char * key, SV * svValue)
{
    NQCALLSTACK("StoreHV");

    PerlInterpreter * my_perl = GetPerlContext();

    hv_store(hv, key, strlen(key), svValue, 0);
}


/* BlessNQObject
 *
 * This function takes an SV that wraps an underlying NQXxx object and
 * constructs a Perl object that wraps it.  The convention is that the
 * blessed reference returned by this function will be a hash with two
 * elements.  For type Xxx, a key called _Xxx is created, whose value
 * is a pointer to the underlying C++ object.  The other key is _Delete,
 * which is set to zero if doIOwnIt is false, one if doIOwnIt is true.
 * The result is blessed into class NetIQ::AMSDK::Xxx.
 *
 * Parameters:
 *   svObject - The SV that wraps the pointer to the underlying C++ object
 *   typeName - The basic type name, e.g., BaseMO, TreeViewObjectResults
 *   doIOwnIt - True if the underlying object should be destructed with us
 *
 * Returns:
 *   A blessed reference to a Perl object that wraps the SV
 */
SV *
BlessNQObject(
    SV   * svObject,
    char * typeName,
    bool   doIOwnIt)
{
    NQCALLSTACK("BlessNQObject");

    PerlInterpreter * my_perl = GetPerlContext();

    char buffer[256];
    sprintf(buffer, "_%s", typeName);

    HV * hv = newHV();
    StoreHV(hv, (const char *) buffer, svObject);

    // Store a value for _Delete to indicate to the Perl destructor
    // whether or not we shoould delete the object when we're done.
    StoreHV(hv, "_Delete", newSViv(doIOwnIt));

    sprintf(buffer, "NetIQ::AMSDK::%s", typeName);

    SV * svHash  = newRV_noinc((SV *) hv);
    HV * hvStash = gv_stashpv(buffer, 0);

    return sv_bless(svHash, hvStash);
}


/* ValidateParam
 *
 * Verify that the SV is of a type specified by svType.  If svType is SVt_RV,
 * svFinalType should specify the type referenced by the SV (which must be a
 * ref).  If the type is as expected, this function does nothing; however, if
 * not, an AssertionFailed exception is thrown.
 *
 * Parameters:
 *   methodName  - The name of the method whose parameter this is
 *   paramIndex  - The index of the parameter in the method signature
 *   sv          - The SV to be examined
 *   svType      - The Perl svtype that we expect the SV to be
 *   svFinalType - If svType is SVt_RV, what we expect the referenced SV to be
 *
 * Returns:
 *   undef
 */
void
ValidateParam(
    char * methodName,
    int    paramIndex,
    SV   * sv,
    svtype svType,
    svtype svFinalType)
{
    NQCALLSTACK("ValidateParam");

    const char * needType = NULL;

    switch (svType) {
      case SVt_IV:
        if (! SvIOK(sv)) {
            needType = "an integer";
        }
        break;

      case SVt_PV:
        if (! SvPOK(sv)) {
            needType = "a string";
        }
        break;

      case SVt_RV:
        if (! SvROK(sv)) {
            needType = "a reference";
        }
        else if (svFinalType != SVt_NULL) {
            if (svFinalType == SVt_PVAV) {
                if (SvTYPE(SvRV(sv)) != SVt_PVAV) {
                    needType = "an array";
                }
            }
            else {
                NQAssertionFailed assertionFailed("Ref is not an ARRAY ref");
                throw assertionFailed;
            }
        }
        break;
    }

    if (needType != NULL) {
        char buffer[256];
        sprintf(buffer, "Parameter %d to method %s must be %s.",
                               paramIndex, methodName, needType);
        NQAssertionFailed assertionFailed(buffer);
        throw assertionFailed;
    }
}


/* NewAVFromNQStringList
 * 
 * Convert an NQStringList to a Perl array.
 *
 * Parameters:
 *   nqStringList - The NQStringList object
 *
 * Returns:
 *   An array of strings
 */
AV *
NewAVFromNQStringList(
    NQStringList * nqStringList)
{
    NQCALLSTACK("NewAVFromNQStringList");

    PerlInterpreter * my_perl = GetPerlContext();

    AV * avResult = newAV();

    int count = nqStringList->GetNumberOfElements();

    for (int i = 0; i < count; ++i) {
        STD_WSTRING value = nqStringList->GetElement(i);
        SV * sv = newSVpv(value.c_str(), value.length());
        av_push(avResult, sv);
    }

    return avResult;
}


/* FillInNQStringListFromAV
 *
 * Convert a Perl array to an NQStringList.  The array must contain only
 * simple scalars (int/double/string), not references.
 *
 * Parameters:
 *   nqStringList - The NQStringList that should be filled in
 *   av - The array to be converted to an NQStringList.
 *
 * Returns:
 *   void
 */
void
FillInNQStringListFromAV(
	NQStringList & nqStringList,
    AV * av)
{
    NQCALLSTACK("FillInNQStringListFromAV");

    PerlInterpreter * my_perl = GetPerlContext();

    I32 count = av_len(av) + 1;

    for (I32 i = 0; i < count; ++i) {
        SV * sv = FetchAV(av, i);
        char * str = IsUndef(sv) ? (char *) "" : SvPV_nolen(sv);
        nqStringList.AddElement(str, NQCALLEDFROM);
    }
}


/* NewSVFromNQValue
 *
 * Convert an NQValue to an SV instance.  Simple NQValues map to simple Perl
 * scalars, while NQListValues map to Perl arrays (actually, array refs) and 
 * NQMapValues map to Perl hashes (actually, hash refs).
 *
 * Parameters:
 *   nqValue - The NQValue object
 *
 * Returns:
 *   An SV that (structurally and content-wise)  mirrors the NQValue
 */
SV *
NewSVFromNQValue(
    const NQValue * nqValue)
{
    NQCALLSTACK("NewSVFromNQValue");

    PerlInterpreter * my_perl = GetPerlContext();

    SV * sv = & PL_sv_undef;

    if (nqValue == NULL) {
        sv = & PL_sv_undef;
    }
    else if (nqValue->type == NQ_UNDEFINED) {
	//
	// It's the undefined type, so return undef.
	//
	sv = & PL_sv_undef;
    }
    else if (nqValue->type == NQ_OID) {
        //
        // It's an NQOIDValue.
        //
        SV * svResult = newSViv((IV) nqValue);
        sv = BlessNQObject(svResult, (char *) "NQOIDValue", 0);
    }
    else if (nqValue->type == NQ_OCTETSTRING) {
        //
        // It's an NQOctetStringValue.
        //
        SV * svResult = newSViv((IV) nqValue);
        sv = BlessNQObject(svResult, (char *) "NQOctetStringValue", 0);
    }
    else if (nqValue->type == NQ_IPADDRESS) {
	//
	// It's an NQIPAddressValue.
	//
        SV * svResult = newSViv((IV) nqValue);
        sv = BlessNQObject(svResult, (char *) "NQIPAddressValue", 0);
    }
    else if (nqValue->type == NQ_TIME) {
	//
	// It's a "Time" NQValue.
	//
        SV * svResult = newSViv((IV) nqValue);
        sv = BlessNQObject(svResult, (char *) "NQTimeValue", 0);
    }
    else if (nqValue->type == NQ_DATETIME) {
	//
	// It's a "DateTime" NQValue.
	//
        SV * svResult = newSViv((IV) nqValue);
        sv = BlessNQObject(svResult, (char *) "NQDateTimeValue", 0);
    }
    else if (nqValue->type == NQ_COUNTER64) {
	//
	// It's a "Counter64" NQValue.
	//
        SV * svResult = newSViv((IV) nqValue);
        sv = BlessNQObject(svResult, (char *) "NQCounter64Value", 0);
    }
    else if (nqValue->type == NQ_BOOLEAN  ||
        nqValue->type == NQ_INTEGER  ||
        nqValue->type == NQ_LONG     ||
        nqValue->type == NQ_DOUBLE   ||
        nqValue->type == NQ_UNSIGNED ||
        nqValue->type == NQ_STRING) {
        //
        // Whatever it is, it maps to a Perl scalar.  Note that we always
        // create it as a string, because this works for all types.  Perl
        // will coerce the type as appropriate when the variable is used.
        //
        STD_WSTRING str = nqValue->AsString();
        sv = newSVpv(str.c_str(), str.length());
    }
    else if (nqValue->type == NQ_MAP) {
        //
        // It's a map.  Create a Perl hash via recursive traversal.
        //
        NQMapValue * nqMapValue = (NQMapValue *) nqValue;
        
        // Get the list of map keys.
        NQStringList nqStringList;
        nqMapValue->GetKeys(nqStringList);
        int count = nqStringList.GetNumberOfElements();
        
        //
        // For each map key, create a hash element with the same key,
        // and recursively call NewSVFromNQValue to create the value.
        //
        HV * hv = newHV();
        for (int i = 0; i < count; ++i) {
            const STD_WSTRING str = nqStringList.GetElement(i);
            NQValue * nqTmpValue = nqMapValue->GetElement(str);
            SV * svTmp = NewSVFromNQValue(nqTmpValue);
            StoreHV(hv, str.c_str(), svTmp);
        }
        
        sv = newRV_noinc((SV *) hv);	// create the hash ref
    }
    else if (nqValue->type == NQ_LIST) {
        //
        // It's a list.  Create a Perl array by traversing the list.
        //
        NQListValue * nqListValue = (NQListValue *) nqValue;
        int count = nqListValue->GetNumberOfElements();
        
        //
        // For each list element, construct an appropriate SV, and add
        // it to the Perl array.  Note that if a list element is a map
        // or list, the corresponding Perl structure will be built via
        // the recursive call to this function.
        //
        AV * av = newAV();
        for (int i = 0; i < count; ++i) {
            NQValue * nqTmpValue = nqListValue->GetElement(i);
            SV * svTmp = NewSVFromNQValue(nqTmpValue);
            av_push(av, svTmp);
        }
        
        sv = newRV_noinc((SV *) av);	// create the array ref
    }

    return sv;
}


/* NewNQValueFromSV
 *
 * Convert an SV to an NQValue instance.  A simple scalar (int, string) maps
 * to a simple NQValue type.  Arrays map to NQListValues and hashes map to
 * NQMapValues.  An undef SV maps to a NULL pointer.
 *
 * Parameters:
 *   sv - The SV to be converted to an NQValue
 *
 * Returns:
 *   An NQValue that (structurally and content-wise) mirrors the SV
 */
NQValue *
NewNQValueFromSV(
    SV * sv,
    bool asString)
{
    NQCALLSTACK("NewNQValueFromSV");

    PerlInterpreter * my_perl = GetPerlContext();

    NQValue * nqValue = NULL;

    if (IsUndef(sv)) {
        nqValue = NQValue::NewValue();
    }
    else {
        if (sv_isobject(sv) &&
            sv_derived_from(sv, "NetIQ::AMSDK::NQOIDValue")) {
            //
            // It's a blessed OIDValue object.
            //
            HV * hv = (HV *) SvRV(sv);
            SV * svValue = FetchHV(hv, "_NQOIDValue");
            nqValue = (NQValue *) (IsUndef(svValue) ? 0 : SvIV(svValue));
            StoreHV(hv, "_Delete", & PL_sv_no);
        }
        else if (sv_isobject(sv) &&
            sv_derived_from(sv, "NetIQ::AMSDK::NQOctetStringValue")) {
            //
            // It's a blessed OctetStringValue object.
            //
            HV * hv = (HV *) SvRV(sv);
            SV * svValue = FetchHV(hv, "_NQOctetStringValue");
            nqValue = (NQValue *) (IsUndef(svValue) ? 0 : SvIV(svValue));
            StoreHV(hv, "_Delete", & PL_sv_no);
        }
        else if (sv_isobject(sv) &&
            sv_derived_from(sv, "NetIQ::AMSDK::NQIPAddressValue")) {
            //
            // It's a blessed IPAddressValue object.
            //
            HV * hv = (HV *) SvRV(sv);
            SV * svValue = FetchHV(hv, "_NQIPAddressValue");
            nqValue = (NQValue *) (IsUndef(svValue) ? 0 : SvIV(svValue));
            StoreHV(hv, "_Delete", & PL_sv_no);
        }
        else if (sv_isobject(sv) &&
            sv_derived_from(sv, "NetIQ::AMSDK::NQTimeValue")) {
            //
            // It's a blessed TimeValue object.
            //
            HV * hv = (HV *) SvRV(sv);
            SV * svValue = FetchHV(hv, "_NQTimeValue");
            nqValue = (NQValue *) (IsUndef(svValue) ? 0 : SvIV(svValue));
            StoreHV(hv, "_Delete", & PL_sv_no);
        }
        else if (sv_isobject(sv) &&
            sv_derived_from(sv, "NetIQ::AMSDK::NQDateTimeValue")) {
            //
            // It's a blessed DateTimeValue object.
            //
            HV * hv = (HV *) SvRV(sv);
            SV * svValue = FetchHV(hv, "_NQDateTimeValue");
            nqValue = (NQValue *) (IsUndef(svValue) ? 0 : SvIV(svValue));
            StoreHV(hv, "_Delete", & PL_sv_no);
        }
        else if (sv_isobject(sv) &&
            sv_derived_from(sv, "NetIQ::AMSDK::NQCounter64Value")) {
            //
            // It's a blessed Counter64Value object.
            //
            HV * hv = (HV *) SvRV(sv);
            SV * svValue = FetchHV(hv, "_NQCounter64Value");
            nqValue = (NQValue *) (IsUndef(svValue) ? 0 : SvIV(svValue));
            StoreHV(hv, "_Delete", & PL_sv_no);
        }
        else if (SvROK(sv)) {
            //
            // It's a reference to something.
            //
            I32 type = SvTYPE(SvRV(sv));

            if (type == SVt_IV || type == SVt_IV ||
                type == SVt_IV || type == SVt_IV) {
                //
                // It's a scalar reference.
                //
                sv = (SV *) SvRV(sv);

                char * str = SvPV_nolen(sv);
                nqValue = NQValue::NewValue(str);
            }
            else if (type == SVt_PVAV) {
                //
                // It's an array reference.  Construct a new list value and
                // fill it with items in the array.  Note that if an item is
                // a reference, it will be processed recursively.
                //
                AV * av = (AV *) SvRV(sv);
                I32 count = av_len(av) + 1;

                NQListValue * nqListValue = NQListValue::NewValue();

                for (int i = 0; i < count; ++i) {
                    sv = FetchAV(av, i);
                    NQValue * nqTmpValue = (IsUndef(sv) ? NULL
                                         : NewNQValueFromSV(sv, false));
                    nqListValue->AddElement(nqTmpValue, NQCALLEDFROM);
                }

                nqValue = nqListValue;
            }
            else if (type == SVt_PVHV) {
                //
                // It's a hash reference.  Construct a new map value by
                // recursively traversing the hash.
                //
                HV * hv = (HV *) SvRV(sv);

                NQMapValue * nqMapValue = NQMapValue::NewValue();

                hv_iterinit(hv);
                HE * he;

                while ((he = hv_iternext(hv)) != NULL) {
                    SV * svKey = hv_iterkeysv(he);
                    SV * svVal = hv_iterval(hv, he);

                    NQValue * nqKey = NewNQValueFromSV(svKey, true);
                    NQValue * nqVal = NewNQValueFromSV(svVal, false);

                    nqMapValue->AddElement(nqKey, nqVal, NQCALLEDFROM);
                    delete nqKey;
                }

                nqValue = nqMapValue;
            }
        }
        else if (SvIOK(sv) || SvNOK(sv) || SvPOK(sv)) {
            //
            // It's a scalar of some sort.  We'll coerce it to the most
            // appropriate type, since the SDK requires that the values
            // of some keys be integers rather than strings.  Note that
            // if the asString parameter to this method is true, we
            // always coerce to a string, because this value is being
            // used as a map key, which must be a string.
            //
            if (! asString && IsInteger(sv)) {
                IV ival = SvIV(sv);
                nqValue = NQValue::NewValue(ival);
            }
            else if (! asString && IsFloat(sv)) {
                NV nval = SvNV(sv);
                nqValue = NQValue::NewValue(nval);
            }
            else {
                char * str = SvPV_nolen(sv);
                nqValue = NQValue::NewValue(str);
            }
        }
    }

    return nqValue;
}

static
NQMapValue * pContextMap = NULL;

void
SetPerlContext()
{
    NQCALLSTACK("SetPerlContext");

    NQIntraProcessMutex mapMutex("NQAMSDK_PerlContext");

    if (NULL == pContextMap) {
        pContextMap = NQMapValue::NewValue();
    }

    PerlInterpreter * context = (PerlInterpreter *) Perl_get_context();

    char threadIDString[20];
    unsigned int threadID = NQCurrentThreadId();
    sprintf(threadIDString, "%u", threadID);

    pContextMap->AddElement(threadIDString, NQValue::NewValue((int) context));
}


PerlInterpreter *
GetPerlContext()
{
    NQCALLSTACK("GetPerlContext");

    NQIntraProcessMutex mapMutex("NQAMSDK_PerlContext");
  
    NQASSERT(NULL != pContextMap);

    char threadIDString[20];
    unsigned int threadID = NQCurrentThreadId();
    sprintf(threadIDString, "%u", threadID);

    NQValue * contextValue = pContextMap->GetElement(threadIDString); 

    NQASSERT(NULL != contextValue);

    return (PerlInterpreter *) contextValue->value.intVal;
}


void
ReleasePerlContext()
{
    NQCALLSTACK("ReleasePerlContext");

    NQIntraProcessMutex mapMutex("NQAMSDK_PerlContext");

    NQASSERT(NULL != pContextMap);
 
    char threadIDString[20];
    unsigned int threadID = NQCurrentThreadId();
    sprintf(threadIDString, "%u", threadID);

    pContextMap->RemoveElement(threadIDString);
}

}

