//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

// CNQOIDValue.cpp : Implementation of CNQOIDValue
#include "stdafx.h"
#include "NQMOSDK.h"
#include "CNQOIDValue.h"
#include "NQAMSDK.h"
#include "NQMutex.h"
#include "NQComWrapper.h"

/////////////////////////////////////////////////////////////////////////////
// CNQOIDValue

STDMETHODIMP CNQOIDValue::InterfaceSupportsErrorInfo(REFIID riid)
{
	static const IID* arr[] = 
	{
		&IID_INQOIDValue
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
CNQOIDValue::SetValue(
    VARIANT varOID)
{
    NQ_COMWRAPPER_PROLOG("CNQOIDValue::SetValue");

    NQIntraProcessMutex lock("CNQOIDValue");

    if (NULL != m_handle) {
        delete ((NQValue *) m_handle);
    }

    if (VT_BSTR == varOID.vt) {
        m_handle = (void *) NQOIDValue::NewValue(varOID.bstrVal);
    }
    else if ((VT_UI1 | VT_ARRAY) == varOID.vt) {
        SAFEARRAY * psa = varOID.parray;
        const unsigned long * oidArray;

        SafeArrayAccessData(psa, (void **) &oidArray);

        unsigned int length = psa->rgsabound->cElements;
        m_handle = (void *) NQOIDValue::NewValue(oidArray, length);

        SafeArrayUnaccessData(psa);
    }
    else {
        NQASSERT_WITHDATA(
            false,
            SetData(_T("Unexpected type of VARIANT: %u\n"), varOID.vt));
    }
        
    if (NULL == m_handle) {
        NQINSUFFICIENT_MEMORY();
    }

    NQ_COMWRAPPER_EPILOG("CNQOIDValue::SetValue", IID_INQOIDValue);
}

//-------------------------------------------------------------------------------
//
//  AsString
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQOIDValue::AsString(
    VARIANT * strOID)
{
    NQ_COMWRAPPER_PROLOG("CNQOIDValue::AsString");

    if (NULL != m_handle) {
        if (NULL != strOID) {
            NQIntraProcessMutex lock("CNQOIDValue");

            VariantClear(strOID);
                
            strOID->vt = VT_BSTR;
            strOID->bstrVal = SysAllocString(((NQValue *) m_handle)->AsString().c_str());

            if (NULL == strOID->bstrVal) {
                VariantClear(strOID);
                NQINSUFFICIENT_MEMORY();
            }
        }
        else {
            hr = E_INVALIDARG;
            NQ_COMWRAPPER_ERROR(L"strOID cannot be NULL", IID_INQOIDValue);
        }
    }
    else {
        hr = E_FAIL;
        NQ_COMWRAPPER_ERROR(L"AsString cannot be called before SetValue has been called.", IID_INQOIDValue);
    }

    NQ_COMWRAPPER_EPILOG("CNQOIDValue::AsString", IID_INQOIDValue);
}

//-------------------------------------------------------------------------------
//
//  GetOID
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQOIDValue::GetOID(
    VARIANT * arrOID)
{
    NQ_COMWRAPPER_PROLOG("CNQOIDValue::GetOID");

    if (NULL != m_handle) {
        if (NULL != arrOID) {
            NQIntraProcessMutex lock("CNQOIDValue");
                
            VariantClear(arrOID);
                
            unsigned int length = ((NQOIDValue *) m_handle)->GetLength();
            const unsigned long * oid = ((NQOIDValue *) m_handle)->GetOID();
                
            SAFEARRAY * psa;
            SAFEARRAYBOUND bounds = { length, 0 };
                
            psa = SafeArrayCreate(VT_I4, 1, &bounds);
                
            long * oidArray;
            SafeArrayAccessData(psa, (void **) &oidArray);
                
            for (unsigned int ix = 0; ix < length; ix++) {
                oidArray[ix] = (long) oid[ix];
            }
                
            SafeArrayUnaccessData(psa);
                
            arrOID->vt = VT_ARRAY | VT_I4;
            arrOID->parray = psa;
        }
        else {
            hr = E_INVALIDARG;
            NQ_COMWRAPPER_ERROR(L"arrOID cannot be NULL", IID_INQOIDValue);
        }
    }
    else {
        hr = E_FAIL;
        NQ_COMWRAPPER_ERROR(L"GetOID cannot be called before SetValue has been called.", IID_INQOIDValue);
    }

    NQ_COMWRAPPER_EPILOG("CNQOIDValue::GetOID", IID_INQOIDValue);
}

//-------------------------------------------------------------------------------
//
//  FinalRelease
//
//-------------------------------------------------------------------------------

void 
CNQOIDValue::FinalRelease()
{
    if (NULL != m_handle) {
        try {
            delete ((NQOIDValue *) m_handle);
        }
        catch (...) {
        }
    }
}
