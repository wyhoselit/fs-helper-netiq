//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

// CNQTestMO.cpp : Implementation of CNQTestMO
#include "stdafx.h"
#include "NQMOSDK.h"
#include "CNQTestMO.h"
#include "NQComWrapper.h"

/////////////////////////////////////////////////////////////////////////////
// CNQTestMO

void
CNQTestMO::IssueError(
    const wchar_t * errorDescription,
    const IID &     iid)
{
    _bstr_t description = _T("<MO detected error>");

    if (NULL != errorDescription) {
        m_lastException = errorDescription;
    }
    else {
        m_lastException = _T("(no information available)");
    }

    IssueComError(description, iid);
}

STDMETHODIMP CNQTestMO::IssueComError(BSTR description, REFIID riid)
{
    Error(description, riid);

    return E_FAIL;
}

STDMETHODIMP CNQTestMO::GetMOVersion(VARIANT * strMOVersion)
{
    NQ_COMWRAPPER_PROLOG("CNQTestMO::GetMOVersion");

    //
    // Any custom methods that you implement should use code
    // that is similar to the code in this function so that 
    // any exceptions that occur are caught and handled properly.
    //

    if (IsInitialized()) {
        TestMO * mo = (TestMO *) GetHandle();

        if (NULL != strMOVersion) {
            const STD_WSTRING moVersion = mo->GetMOVersion();

            strMOVersion->vt = VT_BSTR;
            strMOVersion->bstrVal = SysAllocString(moVersion.c_str());
                
            if (NULL == strMOVersion->bstrVal) {
                VariantClear(strMOVersion);
                hr = E_OUTOFMEMORY;
            }
        }
        else {
            hr = E_INVALIDARG;
            NQ_COMWRAPPER_ISSUE_ERROR(L"strMOVersion cannot be NULL", IID_INQTestMO);
        }
    }
    else {
        hr = E_FAIL;
        NQ_COMWRAPPER_ISSUE_ERROR(L"GetMOVersion cannot be called before Initialize has been called.", IID_INQTestMO);
    }
    
    NQ_COMWRAPPER_MO_EPILOG("INQTestMO::GetMOVersion", IID_INQTestMO);
}

// TODO - Insert Custom Methods Here
