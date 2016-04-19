//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

// CNQOctetStringValue.cpp : Implementation of CNQOctetStringValue
#include "stdafx.h"
#include "NQMOSDK.h"
#include "CNQOctetStringValue.h"
#include "NQAMSDK.h"
#include "NQMutex.h"
#include "NQComWrapper.h"

/////////////////////////////////////////////////////////////////////////////
// CNQOctetStringValue

STDMETHODIMP CNQOctetStringValue::InterfaceSupportsErrorInfo(REFIID riid)
{
	static const IID* arr[] = 
	{
		&IID_INQOctetStringValue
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
CNQOctetStringValue::SetValue(
    VARIANT varOctetString)
{
    NQ_COMWRAPPER_PROLOG("CNQOctetStringValue::SetValue");

    NQIntraProcessMutex lock("CNQOctetStringValue");

    if (NULL != m_handle) {
        delete ((NQValue *) m_handle);
    }

    if (VT_BSTR == varOctetString.vt) {
        std::wstring xml = L"<OCTETSTRING>";
        xml += varOctetString.bstrVal;
        xml += L"</OCTETSTRING>";
        m_handle = (void *) NQValue::FromXml(xml.c_str(), NULL, NQCALLEDFROM);
    }
    else if ((VT_UI1 | VT_ARRAY) == varOctetString.vt) {
        SAFEARRAY * psa = varOctetString.parray;
        const unsigned char * byteArray;

        SafeArrayAccessData(psa, (void **) &byteArray);

        unsigned int length = psa->rgsabound->cElements;
        m_handle = (void *) NQOctetStringValue::NewValue(byteArray, length);

        SafeArrayUnaccessData(psa);
    }
    else {
        NQASSERT_WITHDATA(
            false,
            SetData(_T("Unexpected type of VARIANT: %u\n"), varOctetString.vt));
    }
        
    if (NULL == m_handle) {
        NQINSUFFICIENT_MEMORY();
    }

    NQ_COMWRAPPER_EPILOG("CNQOctetStringValue::SetValue", IID_INQOctetStringValue);
}

//-------------------------------------------------------------------------------
//
//  AsString
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQOctetStringValue::AsString(
    VARIANT * strOctetString)
{
    NQ_COMWRAPPER_PROLOG("CNQOctetStringValue::AsString");

    if (NULL != m_handle) {
        if (NULL != strOctetString) {
            NQIntraProcessMutex lock("CNQOctetStringValue");

            VariantClear(strOctetString);
                
            strOctetString->vt = VT_BSTR;
            strOctetString->bstrVal = SysAllocString(((NQValue *) m_handle)->AsString().c_str());

            if (NULL == strOctetString->bstrVal) {
                VariantClear(strOctetString);
                NQINSUFFICIENT_MEMORY();
            }
        }
        else {
            hr = E_INVALIDARG;
            NQ_COMWRAPPER_ERROR(L"strOctetString cannot be NULL", IID_INQOctetStringValue);
        }
    }
    else {
        hr = E_FAIL;
        NQ_COMWRAPPER_ERROR(L"AsString cannot be called before SetValue has been called.", IID_INQOctetStringValue);
    }

    NQ_COMWRAPPER_EPILOG("CNQOctetStringValue::AsString", IID_INQOctetStringValue);
}

//-------------------------------------------------------------------------------
//
//  GetOctets
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQOctetStringValue::GetOctets(
    VARIANT * arrOctets)
{
    NQ_COMWRAPPER_PROLOG("CNQOctetStringValue::GetOctets");

    if (NULL != m_handle) {
        if (NULL != arrOctets) {
            NQIntraProcessMutex lock("CNQOctetStringValue");
                
            VariantClear(arrOctets);
                
            unsigned int length = ((NQOctetStringValue *) m_handle)->GetLength();
            const unsigned char * octets = ((NQOctetStringValue *) m_handle)->GetOctets();
                
            SAFEARRAY * psa;
            SAFEARRAYBOUND bounds = { length, 0 };
                
            psa = SafeArrayCreate(VT_UI1, 1, &bounds);
                
            unsigned char * octetArray;
            SafeArrayAccessData(psa, (void **) &octetArray);
                
            for (unsigned int ix = 0; ix < length; ix++) {
                octetArray[ix] = octets[ix];
            }
                
            SafeArrayUnaccessData(psa);
                
            arrOctets->vt = VT_ARRAY | VT_UI1;
            arrOctets->parray = psa;
        }
        else {
            hr = E_INVALIDARG;
            NQ_COMWRAPPER_ERROR(L"arrOctets cannot be NULL", IID_INQOctetStringValue);
        }
    }
    else {
        hr = E_FAIL;
        NQ_COMWRAPPER_ERROR(L"GetOctets cannot be called before SetValue has been called.", IID_INQOctetStringValue);
    }

    NQ_COMWRAPPER_EPILOG("CNQOctetStringValue::GetOctets", IID_INQOctetStringValue);
}

//-------------------------------------------------------------------------------
//
//  FinalRelease
//
//-------------------------------------------------------------------------------

void 
CNQOctetStringValue::FinalRelease()
{
    if (NULL != m_handle) {
        try {
            delete ((NQOctetStringValue *) m_handle);
        }
        catch (...) {
        }
    }
}
