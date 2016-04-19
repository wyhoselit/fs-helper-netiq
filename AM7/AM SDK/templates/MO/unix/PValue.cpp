//------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//------------------------------------------------------------------------------

#define __HPACC_USING_MULTIPLIES_IN_FUNCTIONAL

#include "NQValue.h"
#include "NQCallStack.h"
#include "NQExceptions.h"
#include "NQDebugUtilities.h"

#include "AMSDK.h"
#include "AMSDKUtil.h"


extern "C" {

//------------------------------------------------------------------------------
//
// OctetStringValue Implementation
//
//------------------------------------------------------------------------------

/* _OctetStringValue_new
 *
 * Construct an SV containing a pointer to a new NQOctetStringValue object,
 * and return a pointer to the SV.
 *
 * Parameters:
 *   None
 *
 * Returns:
 *   A new OctetStringValue object instance
 */
SV *
_OctetStringValue_new()
{
    WRAPPER_PROLOG_SV("_OctetStringValue_new");

    NQOctetStringValue * octetStringValue = NQOctetStringValue::NewValue();
    svResult = newSViv((IV) octetStringValue);

    WRAPPER_EPILOG_SV
}


/* _OctetStringValue_delete
 *
 * Destruct the OctetStringValue object pointed to by the SV.
 *
 * Parameters:
 *   svOctetStringValue - The NQOctetStringValue object, wrapped in an SV
 *
 * Returns:
 *   undef
 */
SV *
_OctetStringValue_delete(
    SV * svOctetStringValue)
{
    WRAPPER_PROLOG_SV("_OctetStringValue_delete");

    NQOctetStringValue * octetStringValue =
            (NQOctetStringValue *) SvIV(svOctetStringValue);

    delete octetStringValue;

    WRAPPER_EPILOG_SV
}


/* _OctetStringValue_SetValue
 *
 * Set the value of the OctetStringValue.  The value should be a string
 * scalar, which may contain arbitrary characters (including nul bytes).
 *
 * Parameters:
 *   svOctetStringValue - The NQOctetStringValue object, wrapped in an SV
 *   svValue            - The value to set
 *
 * Returns:
 *   undef
 */
SV *
_OctetStringValue_SetValue(
    SV * svOctetStringValue,
    SV * svValue)
{
    WRAPPER_PROLOG_SV("_OctetStringValue_SetValue");

    NQOctetStringValue * octetStringValue =
            (NQOctetStringValue *) SvIV(svOctetStringValue);

    STRLEN length;
    char * value = SvPV(svValue, length);
    octetStringValue->SetValue((const unsigned char *) value, length);

    WRAPPER_EPILOG_SV
}


/* _OctetStringValue_GetValue
 *
 * Get the value of the OctetStringValue.  The result is a scalar string
 * which may contain nul bytes.
 *
 * Parameters:
 *   svOctetStringValue - The NQOctetStringValue object, wrapped in an SV
 *
 * Returns:
 *   The octet string in binary form
 */
SV *
_OctetStringValue_GetValue(
    SV * svOctetStringValue)
{
    WRAPPER_PROLOG_SV("_OctetStringValue_GetValue");

    NQOctetStringValue * octetStringValue =
            (NQOctetStringValue *) SvIV(svOctetStringValue);

    const unsigned char * octets = octetStringValue->GetOctets();
    uint length = octetStringValue->GetLength();

    svResult = newSVpv((const char *) octets, length);

    WRAPPER_EPILOG_SV
}


/* _OctetStringValue_AsString
 *
 * Get the value as a string, where each octet (byte) in the octet string
 * is encoded as two hex characters.
 *
 * Parameters:
 *   svOctetStringValue - The NQOctetStringValue object, wrapped in an SV
 *
 * Returns:
 *   A string of hexidecimal characters
 */
SV *
_OctetStringValue_AsString(
    SV * svOctetStringValue)
{
    WRAPPER_PROLOG_SV("_OctetStringValue_AsString");

    NQOctetStringValue * octetStringValue =
            (NQOctetStringValue *) SvIV(svOctetStringValue);

    STD_WSTRING str = octetStringValue->AsString();
    svResult = newSVpv(str.c_str(), str.length());

    WRAPPER_EPILOG_SV
}


//------------------------------------------------------------------------------
//
// OIDValue Implementation
//
//------------------------------------------------------------------------------

/* _OIDValue_new
 *
 * Construct an SV containing a pointer to a new NQOIDValue object,
 * and return a pointer to the SV.
 *
 * Parameters:
 *   None
 *
 * Returns:
 *   A new OIDValue object instance
 */
SV *
_OIDValue_new()
{
    WRAPPER_PROLOG_SV("_OIDValue_new");

    NQOIDValue * oidValue = NQOIDValue::NewValue();
    svResult = newSViv((IV) oidValue);

    WRAPPER_EPILOG_SV
}


/* _OIDValue_delete
 *
 * Destruct the OIDValue object pointed to by the SV.
 *
 * Parameters:
 *   svOIDValue - The NQOIDValue object, wrapped in an SV
 *
 * Returns:
 *   undef
 */
SV *
_OIDValue_delete(
    SV * svOIDValue)
{
    WRAPPER_PROLOG_SV("_OIDValue_delete");

    NQOIDValue * oidValue = (NQOIDValue *) SvIV(svOIDValue);

    delete oidValue;

    WRAPPER_EPILOG_SV
}


/* _OIDValue_SetValue
 *
 * Set the value of the OIDValue.
 *
 * Parameters:
 *   svOIDValue - The NQOIDValue object, wrapped in an SV
 *   svValue    - The value to set
 *
 * Returns:
 *   undef
 */
SV *
_OIDValue_SetValue(
    SV * svOIDValue,
    SV * svValue)
{
    WRAPPER_PROLOG_SV("_OIDValue_SetValue");

    NQOIDValue * oidValue = (NQOIDValue *) SvIV(svOIDValue);

    NQASSERT(SvROK(svValue) && SvTYPE(SvRV(svValue)) == SVt_PVAV);

    AV * av = (AV *) SvRV(svValue);
    I32 count = av_len(av) + 1;

    ulong * oidData = new ulong[count];

    for (int i = 0; i < count; ++i) {
        SV * sv = FetchAV(av, i);
        oidData[i] = (IsUndef(sv) ? 0 : SvIV(sv));
    }

    oidValue->SetValue(oidData, count);
    delete [] oidData;

    WRAPPER_EPILOG_SV
}


/* _OIDValue_GetValue
 *
 * Get the value of the OIDValue.  The result is a reference to an array
 * of long integers.
 *
 * Parameters:
 *   svOIDValue - The NQOIDValue object, wrapped in an SV
 *
 * Returns:
 *   A reference to an array of long integers
 */
SV *
_OIDValue_GetValue(
    SV * svOIDValue)
{
    WRAPPER_PROLOG_SV("_OIDValue_GetValue");

    NQOIDValue * oidValue = (NQOIDValue *) SvIV(svOIDValue);

    const ulong * oidData = oidValue->GetOID();
    uint oidLength = oidValue->GetLength();

    AV * av = newAV();
    for (int i = 0; i < oidLength; ++i) {
        av_push(av, newSViv(oidData[i]));
    }

    svResult = newRV_noinc((SV *) av);

    WRAPPER_EPILOG_SV
}


/* _OIDValue_AsString
 *
 * Get the value as a string, in the normal OID dotted decimal notation.
 *
 * Parameters:
 *   svOIDValue - The NQOIDValue object, wrapped in an SV
 *
 * Returns:
 *   A string in dotted decimal notation
 */
SV *
_OIDValue_AsString(
    SV * svOIDValue)
{
    WRAPPER_PROLOG_SV("_OIDValue_AsString");

    NQOIDValue * oidValue = (NQOIDValue *) SvIV(svOIDValue);

    STD_WSTRING str = oidValue->AsString();
    svResult = newSVpv(str.c_str(), str.length());

    WRAPPER_EPILOG_SV
}


//------------------------------------------------------------------------------
//
// IPAddressValue Implementation
//
//------------------------------------------------------------------------------

/* _IPAddressValue_new
 *
 * Construct an SV containing a pointer to a new NQIPAddressValue object,
 * and return a pointer to the SV.
 *
 * Parameters:
 *   None
 *
 * Returns:
 *   A new IPAddressValue object instance
 */
SV *
_IPAddressValue_new()
{
    WRAPPER_PROLOG_SV("_IPAddressValue_new");

    NQIPAddressValue * ipAddressValue = NQIPAddressValue::NewValue();
    svResult = newSViv((IV) ipAddressValue);

    WRAPPER_EPILOG_SV
}


/* _IPAddressValue_delete
 *
 * Destruct the IPAddressValue object pointed to by the SV.
 *
 * Parameters:
 *   svIPAddressValue - The NQIPAddressValue object, wrapped in an SV
 *
 * Returns:
 *   undef
 */
SV *
_IPAddressValue_delete(
    SV * svIPAddressValue)
{
    WRAPPER_PROLOG_SV("_IPAddressValue_delete");

    NQIPAddressValue * ipAddressValue =
            (NQIPAddressValue *) SvIV(svIPAddressValue);

    delete ipAddressValue;

    WRAPPER_EPILOG_SV
}


/* _IPAddressValue_SetValue
 *
 * Set the value of the IPAddressValue.  The value can be either an integer
 * (an unsigned long, actually) or a string in dotted decimal notation.
 *
 * Parameters:
 *   svIPAddressValue - The NQIPAddressValue object, wrapped in an SV
 *   svValue          - The value to set (unsigned long or x.x.x.x)
 *
 * Returns:
 *   undef
 */
SV *
_IPAddressValue_SetValue(
    SV * svIPAddressValue,
    SV * svValue)
{
    WRAPPER_PROLOG_SV("_IPAddressValue_SetValue");

    NQIPAddressValue * ipAddressValue =
            (NQIPAddressValue *) SvIV(svIPAddressValue);

    // Note: Both the higher level (Perl code) and lower level (C++ SDK code)
    //       validate the value parameter as being of the appropriate format,
    //       so we forego that validation here.

    ulong  valueAsInteger = SvIV(svValue);
    char * valueAsString  = SvPV_nolen(svValue);

    char * firstDot = strchr(valueAsString, '.');

    if (firstDot != NULL && strchr(firstDot+1, '.') != NULL) {
        ipAddressValue->SetValue(valueAsString);
    }
    else {
        ipAddressValue->SetValue(valueAsInteger);
    }

    WRAPPER_EPILOG_SV
}


/* _IPAddressValue_GetValue
 *
 * Get the value of the IPAddressValue as an unsigned long integer scalar.
 *
 * Parameters:
 *   svIPAddressValue - The NQIPAddressValue object, wrapped in an SV
 *
 * Returns:
 *   The IP address, formatted as an unsigned long value
 */
SV *
_IPAddressValue_GetValue(
    SV * svIPAddressValue)
{
    WRAPPER_PROLOG_SV("_IPAddressValue_GetValue");

    NQIPAddressValue * ipAddressValue =
            (NQIPAddressValue *) SvIV(svIPAddressValue);

    ulong value = ipAddressValue->GetIPAddressAsUnsigned();
    svResult = newSViv(value);

    WRAPPER_EPILOG_SV
}


/* _IPAddressValue_AsString
 *
 * Get the value as a string, in x.x.x.x dotted decimal notation.
 *
 * Parameters:
 *   svIPAddressValue - The NQIPAddressValue object, wrapped in an SV
 *
 * Returns:
 *   A string in dotted decimal notation
 */
SV *
_IPAddressValue_AsString(
    SV * svIPAddressValue)
{
    WRAPPER_PROLOG_SV("_IPAddressValue_AsString");

    NQIPAddressValue * ipAddressValue =
            (NQIPAddressValue *) SvIV(svIPAddressValue);

    STD_WSTRING str = ipAddressValue->AsString();
    svResult = newSVpv(str.c_str(), str.length());

    WRAPPER_EPILOG_SV
}


//------------------------------------------------------------------------------
//
// TimeValue Implementation
//
//------------------------------------------------------------------------------

/* _TimeValue_new
 *
 * Construct an SV containing a pointer to a new NQValue object,
 * and return a pointer to the SV.
 *
 * Parameters:
 *   None
 *
 * Returns:
 *   A new TimeValue object instance
 */
SV *
_TimeValue_new()
{
    WRAPPER_PROLOG_SV("_TimeValue_new");

    NQTimeType timeType = { 0, 0, 0 };

    NQValue * timeValue = NQValue::NewTimeValue(& timeType);
    svResult = newSViv((IV) timeValue);

    WRAPPER_EPILOG_SV
}


/* _TimeValue_delete
 *
 * Destruct the TimeValue object pointed to by the SV.
 *
 * Parameters:
 *   svTimeValue - The NQValue object, wrapped in an SV
 *
 * Returns:
 *   undef
 */
SV *
_TimeValue_delete(
    SV * svTimeValue)
{
    WRAPPER_PROLOG_SV("_TimeValue_delete");

    NQValue * timeValue = (NQValue *) SvIV(svTimeValue);

    delete timeValue;

    WRAPPER_EPILOG_SV
}


/* _TimeValue_SetValue
 *
 * Set the value of the TimeValue.  The value must be in hh:mm:ss format.
 *
 * Parameters:
 *   svTimeValue - The NQValue object, wrapped in an SV
 *   svValue     - The value to set, in hh:mm:ss format
 *
 * Returns:
 *   undef
 */
SV *
_TimeValue_SetValue(
    SV * svTimeValue,
    SV * svValue)
{
    WRAPPER_PROLOG_SV("_TimeValue_SetValue");

    // Note: Both the higher level (Perl code) and lower level (C++ SDK code)
    //       validate the value parameter as being of the appropriate format,
    //       so we forego that validation here.

    // Note that the NQValue class doesn't provide methods for setting the
    // value of an NQTimeType variable, so we delete the old one, create a
    // new one, and point the SV at the new value.

    NQValue * timeValue = (NQValue *) SvIV(svTimeValue);
    delete timeValue;

    char * value  = SvPV_nolen(svValue);
    timeValue = NQValue::NewTimeValue(value);
    sv_setiv(svTimeValue, (IV) timeValue);

    WRAPPER_EPILOG_SV
}


/* _TimeValue_GetValue
 *
 * Get the value of the TimeValue as an array containing the three integers,
 * representing the hours, minutes, and seconds.
 *
 * Parameters:
 *   svTimeValue - The NQValue object, wrapped in an SV
 *
 * Returns:
 *   The time value, as an array containing three integers
 */
AV *
_TimeValue_GetValue(
    SV * svTimeValue)
{
    WRAPPER_PROLOG_AV("_TimeValue_GetValue");

    NQValue * timeValue = (NQValue *) SvIV(svTimeValue);

    // The underlying NQValue API doesn't provide any mechanism for us
    // to get the value as seconds since midnight, so we figure this
    // out for ourselves.

    int hours, minutes, seconds;
    STD_WSTRING timeStr = timeValue->AsString();
    sscanf(timeStr.c_str(), "%d:%d:%d", & hours, & minutes, & seconds);

    av_push(avResult, newSViv(hours));
    av_push(avResult, newSViv(minutes));
    av_push(avResult, newSViv(seconds));

    WRAPPER_EPILOG_AV
}


/* _TimeValue_AsString
 *
 * Get the value as a string, in hh:mm:ss notation.
 *
 * Parameters:
 *   svTimeValue - The NQValue object, wrapped in an SV
 *
 * Returns:
 *   A string in hh:mm:ss format
 */
SV *
_TimeValue_AsString(
    SV * svTimeValue)
{
    WRAPPER_PROLOG_SV("_TimeValue_AsString");

    NQValue * timeValue = (NQValue *) SvIV(svTimeValue);

    STD_WSTRING str = timeValue->AsString();
    svResult = newSVpv(str.c_str(), str.length());

    WRAPPER_EPILOG_SV
}


//------------------------------------------------------------------------------
//
// DateTimeValue Implementation
//
//------------------------------------------------------------------------------

/* _DateTimeValue_new
 *
 * Construct an SV containing a pointer to a new NQValue object,
 * and return a pointer to the SV.
 *
 * Parameters:
 *   None
 *
 * Returns:
 *   A new DateTimeValue object instance
 */
SV *
_DateTimeValue_new()
{
    WRAPPER_PROLOG_SV("_DateTimeValue_new");

    NQValue * dateTimeValue = NQValue::NewDatetimeValue((time_t) 0);
    svResult = newSViv((IV) dateTimeValue);

    WRAPPER_EPILOG_SV
}


/* _DateTimeValue_delete
 *
 * Destruct the DateTimeValue object pointed to by the SV.
 *
 * Parameters:
 *   svDateTimeValue - The NQValue object, wrapped in an SV
 *
 * Returns:
 *   undef
 */
SV *
_DateTimeValue_delete(
    SV * svDateTimeValue)
{
    WRAPPER_PROLOG_SV("_DateTimeValue_delete");

    NQValue * dateTimeValue = (NQValue *) SvIV(svDateTimeValue);

    delete dateTimeValue;

    WRAPPER_EPILOG_SV
}


/* _DateTimeValue_SetValue
 *
 * Set the value of the DateTimeValue.  The value must be either an integer
 * representing the number of seconds since midnight on January 1, 1970, or
 * a string with the format, "YYYY-MM-DD hh:mm:ss".
 *
 * Parameters:
 *   svTimeValue - The NQValue object, wrapped in an SV
 *   svValue     - The value to set
 *
 * Returns:
 *   undef
 */
SV *
_DateTimeValue_SetValue(
    SV * svDateTimeValue,
    SV * svValue)
{
    WRAPPER_PROLOG_SV("_DateTimeValue_SetValue");

    // Note: Both the higher level (Perl code) and lower level (C++ SDK code)
    //       validate the value parameter as being of the appropriate format,
    //       so we forego that validation here.

    // Note that the NQValue class doesn't provide methods for setting the
    // value of an DateTime variable, so we delete the old one, create a
    // new one, and point the SV at the new value.

    NQValue * dateTimeValue = (NQValue *) SvIV(svDateTimeValue);
    delete dateTimeValue;

    ulong  valueAsInteger = SvIV(svValue);
    char * valueAsString  = SvPV_nolen(svValue);

    if (strchr(valueAsString, ':') != NULL) {
        dateTimeValue = NQValue::NewDatetimeValue(valueAsString);
    }
    else {
        dateTimeValue = NQValue::NewDatetimeValue(valueAsInteger);
    }

    sv_setiv(svDateTimeValue, (IV) dateTimeValue);

    WRAPPER_EPILOG_SV
}


/* _DateTimeValue_GetValue
 *
 * Get the value of the TimeValue as an integer representing a count of
 * seconds since midnight, January 1, 1970.
 *
 * Parameters:
 *   svDateTimeValue - The NQValue object, wrapped in an SV
 *
 * Returns:
 *   The time value, as a count of seconds since midnight, January 1, 1970
 */
SV *
_DateTimeValue_GetValue(
    SV * svDateTimeValue)
{
    WRAPPER_PROLOG_SV("_DateTimeValue_GetValue");

    NQValue * dateTimeValue = (NQValue *) SvIV(svDateTimeValue);

    IV value = dateTimeValue->AsInteger();
    svResult = newSViv(value);

    WRAPPER_EPILOG_SV
}


/* _DateTimeValue_AsString
 *
 * Get the value as a string, in "YYYY-MM-DD hh:mm:ss" notation.
 *
 * Parameters:
 *   svDateTimeValue - The NQValue object, wrapped in an SV
 *
 * Returns:
 *   A string in "YYYY-MM-DD hh:mm:ss" format
 */
SV *
_DateTimeValue_AsString(
    SV * svDateTimeValue)
{
    WRAPPER_PROLOG_SV("_DateTimeValue_AsString");

    NQValue * dateTimeValue = (NQValue *) SvIV(svDateTimeValue);

    STD_WSTRING str = dateTimeValue->AsString();
    svResult = newSVpv(str.c_str(), str.length());

    WRAPPER_EPILOG_SV
}

//------------------------------------------------------------------------------
//
// Counter64Value Implementation
//
//------------------------------------------------------------------------------

/* _Counter64Value_new
 *
 * Construct an SV containing a pointer to a new NQValue object,
 * and return a pointer to the SV.
 *
 * Parameters:
 *   None
 *
 * Returns:
 *   A new Counter64Value object instance
 */
SV *
_Counter64Value_new()
{
    WRAPPER_PROLOG_SV("_Counter64Value_new");

    NQValue * counter64Value = NQValue::NewValue((unsigned long long) 0);
    svResult = newSViv((IV) counter64Value);

    WRAPPER_EPILOG_SV
}


/* _Counter64Value_delete
 *
 * Destruct the Counter64Value object pointed to by the SV.
 *
 * Parameters:
 *   svCounter64Value - The NQValue object, wrapped in an SV
 *
 * Returns:
 *   undef
 */
SV *
_Counter64Value_delete(
    SV * svCounter64Value)
{
    WRAPPER_PROLOG_SV("_Counter64Value_delete");

    NQValue * counter64Value = (NQValue *) SvIV(svCounter64Value);

    delete counter64Value;

    WRAPPER_EPILOG_SV
}


/* _Counter64Value_SetValue
 *
 * Set the value of the Counter64Value.  
 *
 * Parameters:
 *   svCounter64Value - The NQValue object, wrapped in an SV
 *   svHighOrderWord  - The high order word of the 64 bit unsigned integer
 *   svLowOrderWord   - The low order word of the 64 bit unsigned integer
 *
 * Returns:
 *   undef
 */
SV *
_Counter64Value_SetValue(
    SV * svCounter64Value,
    SV * svHighOrderWord,
    SV * svLowOrderWord)
{
    WRAPPER_PROLOG_SV("_Counter64Value_SetValue");

    NQValue * counter64Value = (NQValue *) SvIV(svCounter64Value);

    unsigned long highOrder = SvIV(svHighOrderWord);
    unsigned long lowOrder  = SvIV(svLowOrderWord);

    counter64Value->value.counter64Val = (((unsigned long long) highOrder) << 32) |
                                          lowOrder;

    WRAPPER_EPILOG_SV
}


/* _Counter64Value_SetValueFromString
 *
 * Set the value of the Counter64Value.  
 *
 * Parameters:
 *   svCounter64Value - The NQValue object, wrapped in an SV
 *   svStringValue    - The value as a string
 *
 * Returns:
 *   undef
 */
SV *
_Counter64Value_SetValueFromString(
    SV * svCounter64Value,
    SV * svStringValue)
{
    WRAPPER_PROLOG_SV("_Counter64Value_SetValueFromString");

    NQValue * counter64Value = (NQValue *) SvIV(svCounter64Value);
    char * stringValue = SvPV_nolen(svStringValue);
    unsigned long long value = 0;

    sscanf(stringValue, "%llu", &value);

    counter64Value->value.counter64Val = value;

    WRAPPER_EPILOG_SV
}


/* _Counter64Value_AsString
 *
 * Get the value as a string
 *
 * Parameters:
 *   svCounter64Value - The NQValue object, wrapped in an SV
 *
 * Returns:
 *   A string representing the 64 bit unsigned integer
 */
SV *
_Counter64Value_AsString(
    SV * svCounter64Value,
    SV * svLowOrderWord)
{
    WRAPPER_PROLOG_SV("_Counter64Value_AsString");

    NQValue * counter64Value = (NQValue *) SvIV(svCounter64Value);

    STD_WSTRING str = counter64Value->AsString();
    svResult = newSVpv(str.c_str(), str.length());

    WRAPPER_EPILOG_SV
}


/* _Counter64Value_AsDouble
 *
 * Get the value as a double
 *
 * Parameters:
 *   svCounter64Value - The NQValue object, wrapped in an SV
 *
 * Returns:
 *   A double representing the 64 bit unsigned integer
 */
SV *
_Counter64Value_AsDouble(
    SV * svCounter64Value,
    SV * svLowOrderWord)
{
    WRAPPER_PROLOG_SV("_Counter64Value_AsDouble");

    NQValue * counter64Value = (NQValue *) SvIV(svCounter64Value);

    svResult = newSVnv(counter64Value->AsDouble());

    WRAPPER_EPILOG_SV
}


/* _Counter64Value_GetHighOrderWord
 *
 * Get the high order word from a 64 bit unsigned integer
 *
 * Parameters:
 *   svCounter64Value - The NQValue object, wrapped in an SV
 *
 * Returns:
 *   An integer for the high order word
 */
SV *
_Counter64Value_GetHighOrderWord(
    SV * svCounter64Value)
{
    WRAPPER_PROLOG_SV("_Counter64Value_GetHighOrderWord");

    NQValue * counter64Value = (NQValue *) SvIV(svCounter64Value);

    unsigned long highOrder = (unsigned long) (0xFFFFFFFF & (counter64Value->value.counter64Val >> 32));

    svResult = newSViv((long) highOrder);

    WRAPPER_EPILOG_SV
}


/* _Counter64Value_GetLowOrderWord
 *
 * Get the low order word from a 64 bit unsigned integer
 *
 * Parameters:
 *   svCounter64Value - The NQValue object, wrapped in an SV
 *
 * Returns:
 *   An integer for the low order word
 */
SV *
_Counter64Value_GetLowOrderWord(
    SV * svCounter64Value)
{
    WRAPPER_PROLOG_SV("_Counter64Value_GetLowOrderWord");

    NQValue * counter64Value = (NQValue *) SvIV(svCounter64Value);

    unsigned long lowOrder = (unsigned long) (0xFFFFFFFF & counter64Value->value.counter64Val);

    svResult = newSViv((long) lowOrder);

    WRAPPER_EPILOG_SV
}


/* _Counter64Value_Equals
 *
 * Determine if two 64 bit unsigned integers are equal
 *
 * Parameters:
 *   svCounter64Value - The NQValue object, wrapped in an SV
 *   svOtherCounter64Value - The other NQValue object, wrapped in an SV
 *
 * Returns:
 *   1 if they are equal, otherwise 0
 */
SV *
_Counter64Value_Equals(
    SV * svCounter64Value,
    SV * svOtherCounter64Value)
{
    WRAPPER_PROLOG_SV("_Counter64Value_Equals");

    NQValue * thisOne = (NQValue *) SvIV(svCounter64Value);
    NQValue * thatOne = (NQValue *) SvIV(svOtherCounter64Value);

    bool equals = (thisOne->value.counter64Val == thatOne->value.counter64Val);

    svResult = newSViv((long) equals);

    WRAPPER_EPILOG_SV
}


/* _Counter64Value_LessThan
 *
 * Determine if one 64 bit unsigned integer is less than another
 *
 * Parameters:
 *   svCounter64Value - The NQValue object, wrapped in an SV
 *   svOtherCounter64Value - The other NQValue object, wrapped in an SV
 *
 * Returns:
 *   1 if it is less than, otherwise 0
 */
SV *
_Counter64Value_LessThan(
    SV * svCounter64Value,
    SV * svOtherCounter64Value)
{
    WRAPPER_PROLOG_SV("_Counter64Value_LessThan");

    NQValue * thisOne = (NQValue *) SvIV(svCounter64Value);
    NQValue * thatOne = (NQValue *) SvIV(svOtherCounter64Value);

    bool lessThan = (thisOne->value.counter64Val < thatOne->value.counter64Val);

    svResult = newSViv((long) lessThan);

    WRAPPER_EPILOG_SV
}


/* _Counter64Value_GreaterThan
 *
 * Determine if one 64 bit unsigned integer is greater than another
 *
 * Parameters:
 *   svCounter64Value - The NQValue object, wrapped in an SV
 *   svOtherCounter64Value - The other NQValue object, wrapped in an SV
 *
 * Returns:
 *   1 if it is greater than, otherwise 0
 */
SV *
_Counter64Value_GreaterThan(
    SV * svCounter64Value,
    SV * svOtherCounter64Value)
{
    WRAPPER_PROLOG_SV("_Counter64Value_GreaterThan");

    NQValue * thisOne = (NQValue *) SvIV(svCounter64Value);
    NQValue * thatOne = (NQValue *) SvIV(svOtherCounter64Value);

    bool greaterThan = (thisOne->value.counter64Val > thatOne->value.counter64Val);

    svResult = newSViv((long) greaterThan);

    WRAPPER_EPILOG_SV
}


/* _Counter64Value_Subtract
 *
 * Subtracts a 64 bit unsigned integer from this value
 *
 * Parameters:
 *   svCounter64Value - The NQValue object, wrapped in an SV
 *   svOtherCounter64Value - The other NQValue object, wrapped in an SV
 *
 * Returns:
 *   undef
 */
SV *
_Counter64Value_Subtract(
    SV * svCounter64Value,
    SV * svOtherCounter64Value)
{
    WRAPPER_PROLOG_SV("_Counter64Value_Subtract");

    NQValue * thisOne = (NQValue *) SvIV(svCounter64Value);
    NQValue * thatOne = (NQValue *) SvIV(svOtherCounter64Value);

    thisOne->value.counter64Val -= thatOne->value.counter64Val;

    WRAPPER_EPILOG_SV
}


/* _Counter64Value_Add
 *
 * Adds a 64 bit unsigned integer to this value
 *
 * Parameters:
 *   svCounter64Value - The NQValue object, wrapped in an SV
 *   svOtherCounter64Value - The other NQValue object, wrapped in an SV
 *
 * Returns:
 *   undef
 */
SV *
_Counter64Value_Add(
    SV * svCounter64Value,
    SV * svOtherCounter64Value)
{
    WRAPPER_PROLOG_SV("_Counter64Value_Add");

    NQValue * thisOne = (NQValue *) SvIV(svCounter64Value);
    NQValue * thatOne = (NQValue *) SvIV(svOtherCounter64Value);

    thisOne->value.counter64Val += thatOne->value.counter64Val;

    WRAPPER_EPILOG_SV
}


//------------------------------------------------------------------------------
//
// Helper Functions for Testing
//
//------------------------------------------------------------------------------

SV *
_Value_Test(
    SV * svValue)
{
    WRAPPER_PROLOG_SV("_Value_Test");

    static NQValue * nqValue = NULL;

    delete nqValue;
    nqValue = NULL;

    if (! IsUndef(svValue)) {
        nqValue = NewNQValueFromSV(svValue);
        svResult = NewSVFromNQValue(nqValue);
    }

    WRAPPER_EPILOG_SV
}

}
