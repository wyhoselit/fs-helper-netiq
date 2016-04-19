//------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//------------------------------------------------------------------------------

#ifdef __cplusplus
extern "C" {
#endif

    extern SV * 
    _OctetStringValue_new();

    extern SV * 
    _OctetStringValue_delete(
        SV * svOctetStringValue);

    extern SV * 
    _OctetStringValue_SetValue(
        SV * svOctetStringValue,
        SV * svValue);

    extern SV * 
    _OctetStringValue_GetValue(
        SV * svOctetStringValue);

    extern SV * 
    _OctetStringValue_AsString(
        SV * svOctetStringValue);

    extern SV * 
    _Value_Test(
        SV * svValue);

    extern SV * 
    _OIDValue_new();

    extern SV * 
    _OIDValue_delete(
        SV * svOIDValue);

    extern SV * 
    _OIDValue_SetValue(
        SV * svOIDValue,
        SV * svValue);

    extern SV * 
    _OIDValue_GetValue(
        SV * svOIDValue);

    extern SV * 
    _OIDValue_AsString(
        SV * svOIDValue);

    extern SV * 
    _IPAddressValue_new();

    extern SV * 
    _IPAddressValue_delete(
        SV * svIPAddressValue);

    extern SV * 
    _IPAddressValue_SetValue(
        SV * svIPAddressValue,
        SV * svValue);

    extern SV * 
    _IPAddressValue_GetValue(
        SV * svIPAddressValue);

    extern SV * 
    _IPAddressValue_AsString(
        SV * svIPAddressValue);

    extern SV * 
        _TimeValue_new();

    extern SV * 
    _TimeValue_delete(
        SV * svTimeValue);

    extern SV * 
    _TimeValue_SetValue(
        SV * svTimeValue,
        SV * svValue);

    extern AV * 
    _TimeValue_GetValue(
        SV * svTimeValue);

    extern SV * 
    _TimeValue_AsString(
        SV * svTimeValue);

    extern SV * 
    _DateTimeValue_new();

    extern SV * 
    _DateTimeValue_delete(
        SV * svDateTimeValue);

    extern SV * 
    _DateTimeValue_SetValue(
        SV * svDateTimeValue,
        SV * svValue);

    extern SV * 
    _DateTimeValue_GetValue(
        SV * svDateTimeValue);

    extern SV * 
    _DateTimeValue_AsString(
        SV * svDateTimeValue);

    extern SV * 
    _Counter64Value_new();

    extern SV * 
    _Counter64Value_delete(
        SV * svDateTimeValue);

    extern SV * 
    _Counter64Value_SetValue(
        SV * svCounter64Value,
        SV * svHighOrderWord,
        SV * svLowOrderWord);

    extern SV * 
    _Counter64Value_SetValueFromString(
        SV * svCounter64Value,
        SV * svValue);

    extern SV *
    _Counter64Value_GetHighOrderWord(
        SV * svCounter64Value);

    extern SV *
    _Counter64Value_GetLowOrderWord(
        SV * svCounter64Value);

    extern SV *
    _Counter64Value_AsString(
        SV * svCounter64Value);

    extern SV *
    _Counter64Value_AsDouble(
        SV * svCounter64Value);

    extern SV *
    _Counter64Value_Equals(
        SV * svCounter64Value,
        SV * svOtherCounter64Value);

    extern SV *
    _Counter64Value_LessThan(
        SV * svCounter64Value,
        SV * svOtherCounter64Value);

    extern SV *
    _Counter64Value_GreaterThan(
        SV * svCounter64Value,
        SV * svOtherCounter64Value);

    extern SV *
    _Counter64Value_Subtract(
        SV * svCounter64Value,
        SV * svOtherCounter64Value);

    extern SV *
    _Counter64Value_Add(
        SV * svCounter64Value,
        SV * svOtherCounter64Value);

#ifdef __cplusplus
}
#endif
