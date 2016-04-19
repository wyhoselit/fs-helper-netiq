//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

// CNQIPAddressValue.cpp : Implementation of CNQIPAddressValue
#include "stdafx.h"
#include "NQMOSDK.h"
#include "CNQIPAddressValue.h"
#include "NQAMSDK.h"
#include "NQMutex.h"
#include "NQComWrapper.h"

/////////////////////////////////////////////////////////////////////////////
// CNQIPAddressValue

STDMETHODIMP CNQIPAddressValue::InterfaceSupportsErrorInfo(REFIID riid)
{
	static const IID* arr[] = 
	{
		&IID_INQIPAddressValue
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
CNQIPAddressValue::SetValue(
    VARIANT varValue)
{
    NQ_COMWRAPPER_PROLOG("CNQIPAddressValue::SetValue");

    NQIntraProcessMutex lock("CNQIPAddressValue");

    if (NULL != m_handle) {
        delete ((NQValue *) m_handle);
    }

    if (VT_BSTR == varValue.vt) {
        m_handle = (void *) NQIPAddressValue::NewValue(varValue.bstrVal);
    }
    else if (VT_I4 == varValue.vt) {
        m_handle = (void *) NQIPAddressValue::NewValue((unsigned long) varValue.lVal);
    }
    else {
        NQASSERT_WITHDATA(
            false,
            SetData(_T("Unexpected type of VARIANT: %u\n"), varValue.vt));
    }
        
    if (NULL == m_handle) {
        NQINSUFFICIENT_MEMORY();
    }

    NQ_COMWRAPPER_EPILOG("CNQIPAddressValue::SetValue", IID_INQIPAddressValue);
}

//-------------------------------------------------------------------------------
//
//  AsString
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQIPAddressValue::AsString(
    VARIANT * strIPAddress)
{
    NQ_COMWRAPPER_PROLOG("CNQIPAddressValue::AsString");

    if (NULL != m_handle) {
        if (NULL != strIPAddress) {
            NQIntraProcessMutex lock("CNQIPAddressValue");

            VariantClear(strIPAddress);
                
            strIPAddress->vt = VT_BSTR;
            strIPAddress->bstrVal = SysAllocString(((NQValue *) m_handle)->AsString().c_str());

            if (NULL == strIPAddress->bstrVal) {
                VariantClear(strIPAddress);
                NQINSUFFICIENT_MEMORY();
            }
        }
        else {
            hr = E_INVALIDARG;
            NQ_COMWRAPPER_ERROR(L"strIPAddress cannot be NULL", IID_INQIPAddressValue);
        }
    }
    else {
        hr = E_FAIL;
        NQ_COMWRAPPER_ERROR(L"AsString cannot be called before SetValue has been called.", IID_INQIPAddressValue);
    }

    NQ_COMWRAPPER_EPILOG("CNQIPAddressValue::AsString", IID_INQIPAddressValue);
}

//-------------------------------------------------------------------------------
//
//  AsLong
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQIPAddressValue::AsLong(
    VARIANT * longIPAddress)
{
    NQ_COMWRAPPER_PROLOG("CNQIPAddressValue::AsLong");

    if (NULL != m_handle) {
        if (NULL != longIPAddress) {
            NQIntraProcessMutex lock("CNQIPAddressValue");

            VariantClear(longIPAddress);
                
            longIPAddress->vt = VT_R8;
            longIPAddress->dblVal = (double)((NQIPAddressValue *) m_handle)->GetIPAddressAsUnsigned();
        }
        else {
            hr = E_INVALIDARG;
            NQ_COMWRAPPER_ERROR(L"longIPAddress cannot be NULL", IID_INQIPAddressValue);
        }
    }
    else {
        hr = E_FAIL;
        NQ_COMWRAPPER_ERROR(L"AsLong cannot be called before SetValue has been called.", IID_INQIPAddressValue);
    }

    NQ_COMWRAPPER_EPILOG("CNQIPAddressValue::AsLong", IID_INQIPAddressValue);
}

//-------------------------------------------------------------------------------
//
//  FinalRelease
//
//-------------------------------------------------------------------------------

void 
CNQIPAddressValue::FinalRelease()
{
    if (NULL != m_handle) {
        try {
            delete ((NQIPAddressValue *) m_handle);
        }
        catch (...) {
        }
    }
}
