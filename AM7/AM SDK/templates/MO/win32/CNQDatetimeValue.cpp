//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

// CNQDatetimeValue.cpp : Implementation of CNQDatetimeValue
#include "stdafx.h"
#include "NQMOSDK.h"
#include "CNQDatetimeValue.h"
#include "NQAMSDK.h"
#include "NQMutex.h"
#include "NQComWrapper.h"

/////////////////////////////////////////////////////////////////////////////
// CNQDatetimeValue

STDMETHODIMP CNQDatetimeValue::InterfaceSupportsErrorInfo(REFIID riid)
{
	static const IID* arr[] = 
	{
		&IID_INQDatetimeValue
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
CNQDatetimeValue::SetValue(
    BSTR strDatetime)
{
    NQ_COMWRAPPER_PROLOG("CNQDatetimeValue::SetValue");

    NQIntraProcessMutex lock("CNQDatetimeValue");

    if (NULL != m_handle) {
        delete ((NQValue *) m_handle);
    }

    m_handle = (void *) NQValue::NewDatetimeValue(strDatetime);
        
    if (NULL == m_handle) {
        NQINSUFFICIENT_MEMORY();
    }

    NQ_COMWRAPPER_EPILOG("CNQDatetimeValue::SetValue", IID_INQDatetimeValue);
}

//-------------------------------------------------------------------------------
//
//  AsString
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQDatetimeValue::AsString(
    VARIANT *strDatetime)
{
    NQ_COMWRAPPER_PROLOG("CNQDatetimeValue::AsString");

    if (NULL != m_handle) {
        if (NULL != strDatetime) {
            NQIntraProcessMutex lock("CNQDatetimeValue");

            VariantClear(strDatetime);
                
            strDatetime->vt = VT_BSTR;
            strDatetime->bstrVal = SysAllocString(((NQValue *) m_handle)->AsString().c_str());

            if (NULL == strDatetime->bstrVal) {
                VariantClear(strDatetime);
                NQINSUFFICIENT_MEMORY();
            }
        }
        else {
            hr = E_INVALIDARG;
            NQ_COMWRAPPER_ERROR(L"strDatetime cannot be NULL", IID_INQDatetimeValue);
        }
    }
    else {
        hr = E_FAIL;
        NQ_COMWRAPPER_ERROR(L"AsString cannot be called before SetValue has been called.", IID_INQDatetimeValue);
    }

    NQ_COMWRAPPER_EPILOG("CNQDatetimeValue::AsString", IID_INQDatetimeValue);
}

//-------------------------------------------------------------------------------
//
//  GetSecondsSinceEpoch
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQDatetimeValue::GetSecondsSinceEpoch(
    VARIANT * longSeconds)
{
    NQ_COMWRAPPER_PROLOG("CNQDatetimeValue::GetSecondsSinceEpoch");

    if (NULL != m_handle) {
        if (NULL != longSeconds) {
            NQIntraProcessMutex lock("CNQDatetimeValue");

            VariantClear(longSeconds);
                
            longSeconds->vt = VT_R8;
            longSeconds->dblVal = (double)((unsigned long) ((NQValue *) m_handle)->value.datetimeVal);
        }
        else {
            hr = E_INVALIDARG;
            NQ_COMWRAPPER_ERROR(L"longSeconds cannot be NULL", IID_INQDatetimeValue);
        }
    }
    else {
        hr = E_FAIL;
        NQ_COMWRAPPER_ERROR(L"GetSecondsSinceEpoch cannot be called before SetValue has been called.", IID_INQDatetimeValue);
    }

    NQ_COMWRAPPER_EPILOG("CNQDatetimeValue::GetSecondsSinceEpoch", IID_INQDatetimeValue);
}

//-------------------------------------------------------------------------------
//
//  FinalRelease
//
//-------------------------------------------------------------------------------

void 
CNQDatetimeValue::FinalRelease()
{
    if (NULL != m_handle) {
        try {
            delete ((NQValue *) m_handle);
        }
        catch (...) {
        }
    }
}

