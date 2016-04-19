//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

// CNQTimeValue.cpp : Implementation of CNQTimeValue
#include "stdafx.h"
#include "NQMOSDK.h"
#include "CNQTimeValue.h"
#include "NQAMSDK.h"
#include "NQMutex.h"
#include "NQComWrapper.h"

/////////////////////////////////////////////////////////////////////////////
// CNQTimeValue

STDMETHODIMP CNQTimeValue::InterfaceSupportsErrorInfo(REFIID riid)
{
	static const IID* arr[] = 
	{
		&IID_INQTimeValue
	};
	for (int i=0; i < sizeof(arr) / sizeof(arr[0]); i++)
	{
		if (IsEqualGUID(*arr[i],riid))
			return S_OK;
	}
	return S_FALSE;
}

//-------------------------------------------------------------------------------
//
//  SetValue
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQTimeValue::SetValue(
    int intHours, 
    int intMinutes, 
    int intSeconds)
{
    NQ_COMWRAPPER_PROLOG("CNQTimeValue::SetValue");

    NQIntraProcessMutex lock("CNQTimeValue");

    if (NULL != m_handle) {
        delete ((NQValue *) m_handle);
    }

    NQTimeType timeData;

    timeData.hours   = (unsigned char) intHours;
    timeData.minutes = (unsigned char) intMinutes;
    timeData.seconds = (unsigned char) intSeconds;

    m_handle = NQValue::NewTimeValue(&timeData);
        
    if (NULL == m_handle) {
        NQINSUFFICIENT_MEMORY();
    }

    NQ_COMWRAPPER_EPILOG("CNQTimeValue::SetValue", IID_INQTimeValue);
}

//-------------------------------------------------------------------------------
//
//  GetHourMinSec
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQTimeValue::GetHourMinSec(
    VARIANT * longHour, 
    VARIANT * longMin, 
    VARIANT * longSec)
{
    NQ_COMWRAPPER_PROLOG("CNQTimeValue::GetHourMinSec");

    if (NULL != m_handle) {
        if ((NULL != longHour) &&
            (NULL != longMin) &&
            (NULL != longSec)) {
            NQIntraProcessMutex lock("CNQTimeValue");

            VariantClear(longHour);
            VariantClear(longMin);
            VariantClear(longSec);

            longHour->vt = VT_I4;
            longHour->lVal = (long) ((NQValue *) m_handle)->value.timeVal.hours;

            longMin->vt = VT_I4;
            longMin->lVal = (long) ((NQValue *) m_handle)->value.timeVal.minutes;

            longSec->vt = VT_I4;
            longSec->lVal = (long) ((NQValue *) m_handle)->value.timeVal.seconds;
        }
        else {
            hr = E_INVALIDARG;
            NQ_COMWRAPPER_ERROR(L"longHour, longMin, and longSec cannot be NULL", IID_INQTimeValue);
        }
    }
    else {
        hr = E_FAIL;
        NQ_COMWRAPPER_ERROR(L"GetHourMinSec cannot be called before SetValue has been called.", IID_INQTimeValue);
    }

    NQ_COMWRAPPER_EPILOG("CNQTimeValue::GetHourMinSec", IID_INQTimeValue);
}

//-------------------------------------------------------------------------------
//
//  AsString
//
//-------------------------------------------------------------------------------

STDMETHODIMP
CNQTimeValue::AsString(
    VARIANT * strTime)
{
    NQ_COMWRAPPER_PROLOG("CNQTimeValue::AsString");

    if (NULL != m_handle) {
        if (NULL != strTime) {
            NQIntraProcessMutex lock("CNQTimeValue");

            VariantClear(strTime);

            strTime->vt = VT_BSTR;
            strTime->bstrVal = SysAllocString(((NQValue *) m_handle)->AsString().c_str());

            if (NULL == strTime->bstrVal) {
                VariantClear(strTime);
                NQINSUFFICIENT_MEMORY();
            }
        }
        else {
            hr = E_INVALIDARG;
            NQ_COMWRAPPER_ERROR(L"strTime cannot be NULL", IID_INQTimeValue);
        }
    }
    else {
        hr = E_FAIL;
        NQ_COMWRAPPER_ERROR(L"AsString cannot be called before SetValue has been called.", IID_INQTimeValue);
    }

    NQ_COMWRAPPER_EPILOG("CNQTimeValue::AsString", IID_INQTimeValue);
}
                
//-------------------------------------------------------------------------------
//
//  FinalRelease
//
//-------------------------------------------------------------------------------

void 
CNQTimeValue::FinalRelease()
{
    if (NULL != m_handle) {
        try {
            delete ((NQValue *) m_handle);
        }
        catch (...) {
        }
    }
}

