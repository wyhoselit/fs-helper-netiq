//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

// CNQAMEnvironment.cpp : Implementation of CNQAMEnvironment
#include "stdafx.h"
#include "NQMOSDK.h"
#include "CNQAMEnvironment.h"
#include "NQAMSDK.h"
#include "NQValueConverter.h"
#include "NQComWrapper.h"
#include <string>

/////////////////////////////////////////////////////////////////////////////
// CNQAMEnvironment

STDMETHODIMP CNQAMEnvironment::InterfaceSupportsErrorInfo(REFIID riid)
{
	static const IID* arr[] = 
	{
		&IID_INQAMEnvironment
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
//  get_JobID
//
//-------------------------------------------------------------------------------

STDMETHODIMP CNQAMEnvironment::get_JobID(long *pVal)
{
    HRESULT hr = S_OK;

    if (NULL != pVal) {
	    *pVal = (long) ((NQAMEnvironment *) m_handle)->GetJobID();
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"pVal cannot be NULL", IID_INQAMEnvironment);
    }

	return hr;
}

//-------------------------------------------------------------------------------
//
//  put_JobID
//
//-------------------------------------------------------------------------------

STDMETHODIMP CNQAMEnvironment::put_JobID(long newVal)
{
	((NQAMEnvironment *) m_handle)->SetJobID((unsigned long) newVal);

	return S_OK;
}

//-------------------------------------------------------------------------------
//
//  get_MachName
//
//-------------------------------------------------------------------------------

STDMETHODIMP CNQAMEnvironment::get_MachineName(BSTR *pVal)
{
    HRESULT hr = S_OK;

    if (NULL != pVal) {
        if (NULL != *pVal) {
            SysFreeString(*pVal);
            *pVal = NULL;
        }
        
        *pVal = SysAllocString(
            ((NQAMEnvironment *) m_handle)->GetMachineName().c_str());
        
        if (NULL == *pVal) {
            hr = E_OUTOFMEMORY;
        }
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"pVal cannot be NULL", IID_INQAMEnvironment);
    }

	return hr;
}

//-------------------------------------------------------------------------------
//
//  put_MachName
//
//-------------------------------------------------------------------------------

STDMETHODIMP CNQAMEnvironment::put_MachineName(BSTR newVal)
{
	((NQAMEnvironment *) m_handle)->SetMachineName(newVal);

	return S_OK;
}

//-------------------------------------------------------------------------------
//
//  get_ScriptInterval
//
//-------------------------------------------------------------------------------

STDMETHODIMP CNQAMEnvironment::get_ScriptInterval(long *pVal)
{
    HRESULT hr = S_OK;

    if (NULL != pVal) {
        *pVal = (long) ((NQAMEnvironment *) m_handle)->GetScriptInterval();
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"pVal cannot be NULL", IID_INQAMEnvironment);
    }

	return hr;
}

//-------------------------------------------------------------------------------
//
//  put_ScriptInterval
//
//-------------------------------------------------------------------------------

STDMETHODIMP CNQAMEnvironment::put_ScriptInterval(long newVal)
{
	((NQAMEnvironment *) m_handle)->SetScriptInterval(newVal);

	return S_OK;
}

//-------------------------------------------------------------------------------
//
//  get_IterationCount
//
//-------------------------------------------------------------------------------

STDMETHODIMP CNQAMEnvironment::get_IterationCount(long *pVal)
{
    HRESULT hr = S_OK;

    if (NULL != pVal) {
        *pVal = (long) ((NQAMEnvironment *) m_handle)->GetIterationCount();
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"pVal cannot be NULL", IID_INQAMEnvironment);
    }

	return hr;
}

//-------------------------------------------------------------------------------
//
//  put_IterationCount
//
//-------------------------------------------------------------------------------

STDMETHODIMP CNQAMEnvironment::put_IterationCount(long newVal)
{
	((NQAMEnvironment *) m_handle)->SetIterationCount(newVal);

	return S_OK;
}

//-------------------------------------------------------------------------------
//
//  SetSecurityContext
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQAMEnvironment::SetSecurityContext(
    BSTR         strLabel, 
    BSTR         strSublabel, 
    BSTR         strValue1, 
    BSTR         strValue2, 
    BSTR         strValue3, 
    VARIANT_BOOL boolEncryptValues)
{
    HRESULT hr = S_OK;

    ((NQAMEnvironment *) m_handle)->SetSecurityContext(
        strLabel,
        strSublabel,
        strValue1,
        strValue2,
        strValue3,
        NQ_VARIANT_BOOL_TO_BOOL(boolEncryptValues));

	return hr;
}

//-------------------------------------------------------------------------------
//
//  GetSecurityContext
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQAMEnvironment::GetSecurityContext(
    BSTR strLabel, 
    BSTR strSublabel, 
    VARIANT * strValue1, 
    VARIANT * strValue2, 
    VARIANT * strValue3, 
    VARIANT * boolEncrypted)
{
    NQ_COMWRAPPER_PROLOG("CNQAMEnvironment::GetSecurityContext");

    if ((NULL != strValue1) &&
        (NULL != strValue2) &&
        (NULL != strValue3) &&
        (NULL != boolEncrypted)) {
        VariantClear(strValue1);
        VariantClear(strValue2);
        VariantClear(strValue3);
        VariantClear(boolEncrypted);
            
        std::wstring value1;
        std::wstring value2;
        std::wstring value3;
        bool         bEncrypted;

        ((NQAMEnvironment *) m_handle)->GetSecurityContext(
            strLabel,
            strSublabel,
            value1,
            value2,
            value3,
            bEncrypted);

        strValue1->vt = VT_BSTR;
        strValue1->bstrVal = SysAllocString(value1.c_str());

        if (NULL == strValue1->bstrVal) {
            VariantClear(strValue1);
            NQINSUFFICIENT_MEMORY();
        }

        strValue2->vt = VT_BSTR;
        strValue2->bstrVal = SysAllocString(value2.c_str());
        if (NULL == strValue2->bstrVal) {
            VariantClear(strValue2);
            NQINSUFFICIENT_MEMORY();
        }

        strValue3->vt = VT_BSTR;
        strValue3->bstrVal = SysAllocString(value3.c_str());

        if (NULL == strValue3->bstrVal) {
            VariantClear(strValue3);
            NQINSUFFICIENT_MEMORY();
        }

        boolEncrypted->vt = VT_BOOL;
        boolEncrypted->boolVal = NQ_BOOL_TO_VARIANT_BOOL(bEncrypted);
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"strValue1, strValue2, strValue3, and boolEncrypted cannot be NULL", IID_INQAMEnvironment);
    }

    NQ_COMWRAPPER_EPILOG("CNQAMEnvironment::GetSecurityContext", IID_INQAMEnvironment);
}

//-------------------------------------------------------------------------------
//
//  SetMOID
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQAMEnvironment::SetMOID(
    BSTR strProgramID, 
    BSTR strVersion, 
    BSTR strMOID)
{
    ((NQAMEnvironment *) m_handle)->SetMOID(strProgramID, strVersion, strMOID);

	return S_OK;
}

//-------------------------------------------------------------------------------
//
//  GetMOID
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQAMEnvironment::GetMOID(
    BSTR      strProgramID, 
    BSTR      strVersion, 
    VARIANT * strMOID)
{
    NQ_COMWRAPPER_PROLOG("CNQAMEnvironment::GetMOID");

    if (NULL != strMOID) {
        VariantClear(strMOID);
            
        std::wstring moid =
            ((NQAMEnvironment *) m_handle)->GetMOID(strProgramID, strVersion);

        strMOID->vt = VT_BSTR;
        strMOID->bstrVal = SysAllocString(moid.c_str());

        if (NULL == strMOID->bstrVal) {
            VariantClear(strMOID);
            NQINSUFFICIENT_MEMORY();
        }
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"strMOID cannot be NULL", IID_INQAMEnvironment);
    }

    NQ_COMWRAPPER_EPILOG("CNQAMEnvironment::GetMOID", IID_INQAMEnvironment);
}

//-------------------------------------------------------------------------------
//
//  SetMCVersion
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQAMEnvironment::SetMCVersion(
    BSTR         strWhichDll, 
    VARIANT_BOOL boolFullpath, 
    BSTR         strVersion)
{
    ((NQAMEnvironment *)m_handle)->SetMCVersion(
        strWhichDll,
        NQ_VARIANT_BOOL_TO_BOOL(boolFullpath),
        strVersion);

	return S_OK;
}

//-------------------------------------------------------------------------------
//
//  GetMCVersion
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQAMEnvironment::GetMCVersion(
    BSTR         strWhichDll, 
    VARIANT_BOOL boolFullpath, 
    VARIANT *    strVersion)
{
    NQ_COMWRAPPER_PROLOG("CNQAMEnvironment::GetMCVersion");

    if (NULL != strVersion) {
        VariantClear(strVersion);
            
        std::wstring version =
            ((NQAMEnvironment *) m_handle)->GetMCVersion(
                strWhichDll,
                NQ_VARIANT_BOOL_TO_BOOL(boolFullpath));

        strVersion->vt = VT_BSTR;
        strVersion->bstrVal = SysAllocString(version.c_str());

        if (NULL == strVersion->bstrVal) {
            VariantClear(strVersion);
            NQINSUFFICIENT_MEMORY();
        }
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"strVersion cannot be NULL", IID_INQAMEnvironment);
    }

    NQ_COMWRAPPER_EPILOG("CNQAMEnvironment::GetMCVersion", IID_INQAMEnvironment);
}

//-------------------------------------------------------------------------------
//
//  SetIsMCAction
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQAMEnvironment::SetIsMCAction(
    VARIANT_BOOL boolMCAction)
{
    ((NQAMEnvironment *) m_handle)->SetIsMCAction(
        NQ_VARIANT_BOOL_TO_BOOL(boolMCAction));

	return S_OK;
}

//-------------------------------------------------------------------------------
//
//  GetIsMCAction
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQAMEnvironment::GetIsMCAction(
    VARIANT * boolMCAction)
{
    NQ_COMWRAPPER_PROLOG("CNQAMEnvironment::GetIsMCAction");

    if (NULL != boolMCAction) {
        VariantClear(boolMCAction);
            
        boolMCAction->vt = VT_BOOL;
        boolMCAction->boolVal =
            NQ_BOOL_TO_VARIANT_BOOL(
                ((NQAMEnvironment *) m_handle)->GetIsMCAction());
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"boolMCAction cannot be NULL", IID_INQAMEnvironment);
    }

    NQ_COMWRAPPER_EPILOG("CNQAMEnvironment::GetIsMCAction", IID_INQAMEnvironment);
}

//-------------------------------------------------------------------------------
//
//  SetIsActionAllowed
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQAMEnvironment::SetIsActionAllowed(
    long         longActionType, 
    long         longHoursBetweenActions, 
    VARIANT_BOOL boolAllowed)
{
    ((NQAMEnvironment *) m_handle)->SetIsActionAllowed(
        longActionType,
        longHoursBetweenActions,
        NQ_VARIANT_BOOL_TO_BOOL(boolAllowed));

	return S_OK;
}

//-------------------------------------------------------------------------------
//
//  GetIsActionAllowed
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQAMEnvironment::GetIsActionAllowed(
    long      longActionType, 
    long      longHoursBetweenActions, 
    VARIANT * boolAllowed)
{
    NQ_COMWRAPPER_PROLOG("CNQAMEnvironment::GetIsActionAllowed");

    if (NULL != boolAllowed) {
        VariantClear(boolAllowed);
            
        boolAllowed->vt = VT_BOOL;
        boolAllowed->boolVal =
            NQ_BOOL_TO_VARIANT_BOOL(
                ((NQAMEnvironment *) m_handle)->GetIsActionAllowed(
                    longActionType,
                    longHoursBetweenActions));
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"boolAllowed cannot be NULL", IID_INQAMEnvironment);
    }

    NQ_COMWRAPPER_EPILOG("CNQAMEnvironment::GetIsActionAllowed", IID_INQAMEnvironment);
}

//-------------------------------------------------------------------------------
//
//  SetMCIsActionRunning
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQAMEnvironment::SetMCIsActionRunning(
    BSTR         strActionName, 
    VARIANT_BOOL boolRunning)
{
    ((NQAMEnvironment *) m_handle)->SetMCIsActionRunning(
        strActionName,
        NQ_VARIANT_BOOL_TO_BOOL(boolRunning));

	return S_OK;
}

//-------------------------------------------------------------------------------
//
//  GetMCIsActionRunning
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQAMEnvironment::GetMCIsActionRunning(
    BSTR      strActionName, 
    VARIANT * boolRunning)
{
    NQ_COMWRAPPER_PROLOG("CNQAMEnvironment::GetMCIsActionRunning");

    if (NULL != boolRunning) {
        VariantClear(boolRunning);
            
        boolRunning->vt = VT_BOOL;
        boolRunning->boolVal =
            NQ_BOOL_TO_VARIANT_BOOL(
                ((NQAMEnvironment *) m_handle)->GetMCIsActionRunning(strActionName));
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"boolRunning cannot be NULL", IID_INQAMEnvironment);
    }

    NQ_COMWRAPPER_EPILOG("CNQAMEnvironment::GetMCIsActionRunning", IID_INQAMEnvironment);
}

//-------------------------------------------------------------------------------
//
//  SetLogFile
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQAMEnvironment::SetLogFile(
    BSTR strLogFileName) 
{
    NQ_COMWRAPPER_PROLOG("CNQAMEnvironment::SetLogFile");

    const _TCHAR * outputDirectory = _T("");
    ((NQAMEnvironment *) m_handle)->SetProperties(
        outputDirectory,
        strLogFileName,
        strLogFileName,
        strLogFileName,
        NQCALLEDFROM);

    NQ_COMWRAPPER_EPILOG("CNQAMEnvironment::SetLogFile", IID_INQAMEnvironment);
}

//-------------------------------------------------------------------------------
//
//  SetHandle
//
//-------------------------------------------------------------------------------

void
CNQAMEnvironment::SetHandle(
    void * handle)
{
    m_handle = handle;
}

//-------------------------------------------------------------------------------
//
//  FinalRelease
//
//-------------------------------------------------------------------------------

void 
CNQAMEnvironment::FinalRelease()
{
}

//-------------------------------------------------------------------------------
//
//  get_AgentVersion
//
//-------------------------------------------------------------------------------

STDMETHODIMP CNQAMEnvironment::get_AgentVersion(BSTR *pVal)
{
    HRESULT hr = S_OK;

    if (NULL != pVal) {
        if (NULL != *pVal) {
            SysFreeString(*pVal);
            *pVal = NULL;
        }
        
        *pVal = SysAllocString(
            ((NQAMEnvironment *) m_handle)->GetAgentVersion().c_str());
        
        if (NULL == *pVal) {
            hr = E_OUTOFMEMORY;
        }
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"pVal cannot be NULL", IID_INQAMEnvironment);
    }

	return hr;
}

//-------------------------------------------------------------------------------
//
//  put_AgentVersion
//
//-------------------------------------------------------------------------------

STDMETHODIMP CNQAMEnvironment::put_AgentVersion(BSTR newVal)
{
	((NQAMEnvironment *) m_handle)->SetAgentVersion(newVal);

	return S_OK;
}

