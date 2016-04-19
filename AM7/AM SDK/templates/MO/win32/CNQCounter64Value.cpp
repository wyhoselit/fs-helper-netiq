//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

// CNQCounter64Value.cpp : Implementation of CNQCounter64Value
#include "stdafx.h"
#include "NQMOSDK.h"
#include "CNQCounter64Value.h"
#include "NQAMSDK.h"
#include "NQMutex.h"
#include "NQValueConverter.h"
#include "NQComWrapper.h"

#pragma warning(disable:4702)

/////////////////////////////////////////////////////////////////////////////
// CNQCounter64Value

STDMETHODIMP CNQCounter64Value::InterfaceSupportsErrorInfo(REFIID riid)
{
	static const IID* arr[] = 
	{
		&IID_INQCounter64Value
	};
	for (int i=0; i < sizeof(arr) / sizeof(arr[0]); i++)
	{
		if (InlineIsEqualGUID(*arr[i],riid))
			return S_OK;
	}
	return S_FALSE;
}

//-------------------------------------------------------------------------------
//
//  AsString
//
//-------------------------------------------------------------------------------

STDMETHODIMP
CNQCounter64Value::AsString(
    VARIANT * strValue)
{
    NQ_COMWRAPPER_PROLOG("CNQCounter64Value::AsString");

    if (NULL != strValue) {
        _TCHAR numberAsString[50];

        NQIntraProcessMutex lock("CNQCounter64Value");
            
        VariantClear(strValue);

        _ui64tow(m_value, numberAsString, 10);
            
        strValue->vt = VT_BSTR;
        strValue->bstrVal = SysAllocString(numberAsString);
            
        if (NULL == strValue->bstrVal) {
            VariantClear(strValue);
            NQINSUFFICIENT_MEMORY();
        }
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"strValue cannot be NULL", IID_INQCounter64Value);
    }

    NQ_COMWRAPPER_EPILOG("CNQCounter64Value::AsString", IID_INQCounter64Value);
}

//-------------------------------------------------------------------------------
//
//  GetHighOrderWord
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQCounter64Value::GetHighOrderWord(
    VARIANT * longHighOrderWord)
{
    NQ_COMWRAPPER_PROLOG("CNQCounter64Value::GetHighOrderWord");

    if (NULL != longHighOrderWord) {
        VariantClear(longHighOrderWord);

        longHighOrderWord->vt = VT_I4;
        longHighOrderWord->lVal = (unsigned long) (0xFFFFFFFF & (m_value >> 32));
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"longHighOrderWord cannot be NULL", IID_INQCounter64Value);
    }

    NQ_COMWRAPPER_EPILOG("CNQCounter64Value::GetHighOrderWord", IID_INQCounter64Value);
}

//-------------------------------------------------------------------------------
//
//  GetLowOrderWord
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQCounter64Value::GetLowOrderWord(
    VARIANT * longLowOrderWord)
{
    NQ_COMWRAPPER_PROLOG("CNQCounter64Value::GetLowOrderWord");

    if (NULL != longLowOrderWord) {
        VariantClear(longLowOrderWord);

        longLowOrderWord->vt = VT_I4;
        longLowOrderWord->lVal = (unsigned long) (0xFFFFFFFF & m_value);
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"longLowOrderWord cannot be NULL", IID_INQCounter64Value);
    }

    NQ_COMWRAPPER_EPILOG("CNQCounter64Value::GetLowOrderWord", IID_INQCounter64Value);
}

//-------------------------------------------------------------------------------
//
//  AsDouble
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQCounter64Value::AsDouble(
    VARIANT * doubleValue)
{
    NQ_COMWRAPPER_PROLOG("CNQCounter64Value::AsDouble");

    if (NULL != doubleValue) {
        VariantClear(doubleValue);

        unsigned long highOrder = (unsigned long) (0xFFFFFFFF & (m_value >> 32));
        unsigned long lowOrder = (unsigned long) (0xFFFFFFFF & m_value);
        double retval = (double) highOrder;
        retval *= 0x80000000;
        retval *= 2;
        retval += lowOrder;

        doubleValue->vt = VT_R8;
        doubleValue->dblVal = retval;
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"doubleValue cannot be NULL", IID_INQCounter64Value);
    }

    NQ_COMWRAPPER_EPILOG("CNQCounter64Value::AsDouble", IID_INQCounter64Value);
}

//-------------------------------------------------------------------------------
//
//  SetValueFromString
//
//-------------------------------------------------------------------------------

STDMETHODIMP CNQCounter64Value::SetValueFromString(BSTR strValue)
{
    NQ_COMWRAPPER_PROLOG("CNQCounter64Value::SetValueFromString");

    m_value = (NQCounter64) _atoi64(NQ_UNICODE_TO_ASCII(strValue));

    NQ_COMWRAPPER_EPILOG("CNQCounter64Value::SetValueFromString", IID_INQCounter64Value);
}

//-------------------------------------------------------------------------------
//
//  SetValue
//
//-------------------------------------------------------------------------------

STDMETHODIMP CNQCounter64Value::SetValue(long longHighOrderWord, long longLowOrderWord)
{
    NQ_COMWRAPPER_PROLOG("CNQCounter64Value::SetValue");

    m_value = (NQCounter64) (0xFFFFFFFF & (unsigned long) longHighOrderWord);
    m_value = m_value << 32;
    m_value += (unsigned long) longLowOrderWord;

    NQ_COMWRAPPER_EPILOG("CNQCounter64Value::SetValue", IID_INQCounter64Value);
}

//-------------------------------------------------------------------------------
//
//  Subtract
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQCounter64Value::Subtract(
    INQCounter64Value * objCounter64Value)
{
    NQ_COMWRAPPER_PROLOG("CNQCounter64Value::Subtract");

    if (NULL != objCounter64Value) {
        CComVariant asString;
        objCounter64Value->AsString(&asString);
            
        STD_WSTRING stringVal = asString.bstrVal;
        NQCounter64 counter64Val = (NQCounter64) _atoi64(NQ_UNICODE_TO_ASCII(stringVal));
        m_value -= counter64Val;
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"objCounter64Value cannot be NULL", IID_INQCounter64Value);
    }

    NQ_COMWRAPPER_EPILOG("CNQCounter64Value::Subtract", IID_INQCounter64Value);
}

//-------------------------------------------------------------------------------
//
//  Equals
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQCounter64Value::Equals(
    INQCounter64Value * objOther, 
    VARIANT           * boolEquals)
{
    NQ_COMWRAPPER_PROLOG("CNQCounter64Value::Equals");

    if ((NULL != objOther) && (NULL != boolEquals)) {
        CComVariant asString;
        objOther->AsString(&asString);
            
        STD_WSTRING stringVal = asString.bstrVal;
        NQCounter64 counter64Val = (NQCounter64) _atoi64(NQ_UNICODE_TO_ASCII(stringVal));

        boolEquals->vt = VT_BOOL;
        boolEquals->boolVal = NQ_BOOL_TO_VARIANT_BOOL(m_value == counter64Val);
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"objOther and boolEquals cannot be NULL", IID_INQCounter64Value);
    }

    NQ_COMWRAPPER_EPILOG("CNQCounter64Value::Equals", IID_INQCounter64Value);
}

//-------------------------------------------------------------------------------
//
//  LessThan
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQCounter64Value::LessThan(
    INQCounter64Value * objOther, 
    VARIANT           * boolLessThan)
{
    NQ_COMWRAPPER_PROLOG("CNQCounter64Value::LessThan");

    if ((NULL != objOther) && (NULL != boolLessThan)) {
        CComVariant asString;
        objOther->AsString(&asString);
            
        STD_WSTRING stringVal = asString.bstrVal;
        NQCounter64 counter64Val = (NQCounter64) _atoi64(NQ_UNICODE_TO_ASCII(stringVal));

        boolLessThan->vt = VT_BOOL;
        boolLessThan->boolVal = NQ_BOOL_TO_VARIANT_BOOL(m_value < counter64Val);
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"objOther and boolLessThan cannot be NULL", IID_INQCounter64Value);
    }

    NQ_COMWRAPPER_EPILOG("CNQCounter64Value::LessThan", IID_INQCounter64Value);
}

//-------------------------------------------------------------------------------
//
//  AsString
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQCounter64Value::GreaterThan(
    INQCounter64Value * objOther, 
    VARIANT           * boolGreaterThan)
{
    NQ_COMWRAPPER_PROLOG("CNQCounter64Value::GreaterThan");

    if ((NULL != objOther) && (NULL != boolGreaterThan)) {
        CComVariant asString;
        objOther->AsString(&asString);
            
        STD_WSTRING stringVal = asString.bstrVal;
        NQCounter64 counter64Val = (NQCounter64) _atoi64(NQ_UNICODE_TO_ASCII(stringVal));

        boolGreaterThan->vt = VT_BOOL;
        boolGreaterThan->boolVal = NQ_BOOL_TO_VARIANT_BOOL(m_value > counter64Val);
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"objOther and boolGreaterThan cannot be NULL", IID_INQCounter64Value);
    }

    NQ_COMWRAPPER_EPILOG("CNQCounter64Value::GreaterThan", IID_INQCounter64Value);
}

//-------------------------------------------------------------------------------
//
//  Add
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQCounter64Value::Add(
    INQCounter64Value *objCounter64Value)
{
    NQ_COMWRAPPER_PROLOG("CNQCounter64Value::Add");

    if (NULL != objCounter64Value) {
        CComVariant asString;
        objCounter64Value->AsString(&asString);
            
        STD_WSTRING stringVal = asString.bstrVal;
        NQCounter64 counter64Val = (NQCounter64) _atoi64(NQ_UNICODE_TO_ASCII(stringVal));
        m_value += counter64Val;
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"objCounter64Value cannot be NULL", IID_INQCounter64Value);
    }

    NQ_COMWRAPPER_EPILOG("CNQCounter64Value::Add", IID_INQCounter64Value);
}

//-------------------------------------------------------------------------------
//
//  InternalSetValue
//
//-------------------------------------------------------------------------------

void
CNQCounter64Value::InternalSetValue(
    unsigned __int64 value)
{
    m_value = value;
}

