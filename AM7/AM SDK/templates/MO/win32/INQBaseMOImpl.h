//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef __INQBaseMOImpl_H_
#define __INQBaseMOImpl_H_

#include "CNQAMEnvironment.h"
#include "CNQExtWrapper.h"
#include "NQMOSDK.h"
#include "NQAMSDK.h"
#include "NQMutex.h"
#include "NQValueConverter.h"
#include "NQComWrapper.h"

#pragma warning (push, 3)
#include <string>
#pragma warning (pop)


template <class T,const GUID* plibid = &CComModule::m_libid, class I = INQBaseMO>
class INQBaseMOImpl : 
public ISupportErrorInfo, 
public IDispatchImpl<I, &__uuidof(I), plibid>
{
public:
    INQBaseMOImpl()
    {
        m_handle              = NULL;
        m_bTestMode           = false;
        m_bInitialized        = false;
        m_bValidated          = false;
        m_bIsCurrentObjectSet = false;
        m_bNqextPointerSet    = false;
        m_amEnvironment       = NULL;
        m_nqextWrapper        = NULL;
        m_lastException       = _T("(none)");
    }

    ~INQBaseMOImpl()
    {
        if (NULL != m_handle) {
            try {
                delete ((NQBaseMO *) m_handle);
            }
            catch (...) {
            }
        }
        
        if (NULL != m_amEnvironment) {
            try {
                m_amEnvironment->Release();
            }
            catch (...) {
            }
            
            m_amEnvironment = NULL;
        }
        
        if (NULL != m_nqextWrapper) {
            try {
                m_nqextWrapper->Release();
            }
            catch (...) {
            }
            
            m_nqextWrapper = NULL;
        }
        
        try {
            NQCallStack::CleanupThread();
        }
        catch (...) {
        }
    }

// INQBaseMO
public:
    STDMETHOD(InterfaceSupportsErrorInfo)(REFIID riid)
    {
        static const IID* arr[] = 
        {
            &IID_INQBaseMO
        };
        for (int i=0; i < sizeof(arr) / sizeof(arr[0]); i++)
        {
            if (IsEqualGUID(*arr[i],riid))
                return S_OK;
        }
        return S_FALSE;
    }

	STDMETHOD(GetLastException)(/*[out, retval]*/ VARIANT * strLastException)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::GetLastException");
        
        if (NULL != strLastException) {
            VariantClear(strLastException);
                    
            strLastException->vt = VT_BSTR;
            strLastException->bstrVal = SysAllocString(m_lastException.c_str());
                    
            if (NULL == strLastException->bstrVal) {
                VariantClear(strLastException);
                hr = E_OUTOFMEMORY;
            }
        }
        else {
            hr = E_INVALIDARG;
            NQ_COMWRAPPER_ISSUE_ERROR(L"strLastException cannot be NULL", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::GetCurrentObjectTypeAsString", IID_INQBaseMO);
    }

    STDMETHOD(get_Handle)(/*[in]*/ long * pVal)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::get_Handle");

        if (NULL != pVal) {
            *pVal = (long) m_handle;
        }
        else {
            hr = E_INVALIDARG;
            NQ_COMWRAPPER_ISSUE_ERROR(L"pVal cannot be NULL", IID_INQBaseMO);
        }
 
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::get_Handle", IID_INQBaseMO);
    }

	STDMETHOD(SetPrincipalMO)(/*[in]*/ INQBaseMO * objPrincipalMO)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::SetPrincipalMO");
        
        if (NULL != objPrincipalMO) {
            long otherHandle = 0;
            objPrincipalMO->get_Handle(&otherHandle);
            ((NQBaseMO *) m_handle)->SetPrincipalMO((NQBaseMO *) otherHandle);
        }
        else {
            hr = E_INVALIDARG;
            NQ_COMWRAPPER_ISSUE_ERROR(L"objPrincipalMO cannot be NULL", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::SetPrincipalMO", IID_INQBaseMO);
    }

	STDMETHOD(CompareVersionStrings)(/*[in]*/ BSTR strVersionA, /*[in]*/ BSTR strVersionB, /*[in, defaultvalue(4)]*/ long longNumTokensToCompare, /*[out, retval]*/ VARIANT * intComparisonValue)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::CompareVersionStrings");
        
        if (NULL != intComparisonValue) {
            VariantClear(intComparisonValue);
                    
            int comparisonValue = 
                NQBaseMO::CompareVersionStrings(
                    strVersionA, 
                    strVersionB, 
                    longNumTokensToCompare, 
                    NQCALLEDFROM);

            intComparisonValue->vt = VT_I4;
            intComparisonValue->lVal = comparisonValue;
        }
        else {
            hr = E_INVALIDARG;
            NQ_COMWRAPPER_ISSUE_ERROR(L"intComparisonValue cannot be NULL", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::CompareVersionStrings", IID_INQBaseMO);
    }

	STDMETHOD(GetPlatformCode)(/*[out, retval]*/ VARIANT * intPlatformCode)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::GetPlatformCode");
        
        if (m_bInitialized) {
            if (NULL != intPlatformCode) {
                VariantClear(intPlatformCode);
                    
                intPlatformCode->vt = VT_I4;
                intPlatformCode->lVal = 
                    ((NQBaseMO *) m_handle)->GetPlatformCode(NQCALLEDFROM);
            }
            else {
                hr = E_INVALIDARG;
                NQ_COMWRAPPER_ISSUE_ERROR(L"intPlatformCode cannot be NULL", IID_INQBaseMO);
            }
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"GetPlatformCode cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::GetPlatformCode", IID_INQBaseMO);
    }

	STDMETHOD(ReleaseThreadLock)(/*[in]*/ BSTR strFunctionName)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::ReleaseThreadLock");
        
        if (m_bInitialized) {
            STD_STRING asciiFunctionName = NQ_UNICODE_TO_ASCII(strFunctionName);
                
            ((NQBaseMO *) m_handle)->ReleaseThreadLock(asciiFunctionName.c_str());
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"ReleaseThreadLock cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::ReleaseThreadLock", IID_INQBaseMO);
    }

	STDMETHOD(GetThreadLock)(/*[in]*/ BSTR strFunctionName)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::GetThreadLock");
        
        if (m_bInitialized) {
            STD_STRING asciiFunctionName = NQ_UNICODE_TO_ASCII(strFunctionName);
                
            ((NQBaseMO *) m_handle)->GetThreadLock(asciiFunctionName.c_str());
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"GetThreadLock cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::GetThreadLock", IID_INQBaseMO);
    }

	STDMETHOD(GetCurrentObjectTypeAsString)(/*[out, retval]*/ VARIANT * strObjectType)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::GetCurrentObjectTypeAsString");
        
        if (m_bInitialized) {
            if (NULL != strObjectType) {
                VariantClear(strObjectType);
                    
                STD_WSTRING objectType =
                    ((NQBaseMO *) m_handle)->GetCurrentObjectTypeAsString(NQCALLEDFROM);
                    
                strObjectType->vt = VT_BSTR;
                strObjectType->bstrVal = SysAllocString(objectType.c_str());
                    
                if (NULL == strObjectType->bstrVal) {
                    VariantClear(strObjectType);
                    hr = E_OUTOFMEMORY;
                }
            }
            else {
                hr = E_INVALIDARG;
                NQ_COMWRAPPER_ISSUE_ERROR(L"strObjectType cannot be NULL", IID_INQBaseMO);
            }
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"GetCurrentObjectTypeAsString cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::GetCurrentObjectTypeAsString", IID_INQBaseMO);
    }

	STDMETHOD(GetCurrentTreeViewObjectLeafName)(/*[out, retval]*/ VARIANT * strLeafName)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::GetCurrentTreeViewObjectLeafName");
        
        if (m_bInitialized) {
            if (NULL != strLeafName) {
                VariantClear(strLeafName);
                    
                STD_WSTRING leafName =
                    ((NQBaseMO *) m_handle)->GetCurrentTreeViewObjectLeafName(NQCALLEDFROM);
                    
                strLeafName->vt = VT_BSTR;
                strLeafName->bstrVal = SysAllocString(leafName.c_str());
                    
                if (NULL == strLeafName->bstrVal) {
                    VariantClear(strLeafName);
                    hr = E_OUTOFMEMORY;
                }
            }
            else {
                hr = E_INVALIDARG;
                NQ_COMWRAPPER_ISSUE_ERROR(L"strLeafName cannot be NULL", IID_INQBaseMO);
            }
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"GetCurrentTreeViewObjectLeafName cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::GetCurrentTreeViewObjectLeafName", IID_INQBaseMO);
    }

	STDMETHOD(SetNQExtPointer)(/*[in]*/ IDispatch * objNQExt)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::SetNQExtPointer");
        
        if (m_bInitialized) {
            NQAMEnvironment & amEnv = ((NQBaseMO *) m_handle)->GetAMEnvironment();
            amEnv.SetNQExtPointer((void *) objNQExt);
            m_bNqextPointerSet = true;
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"SetNQExtPointer cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::SetNQExtPointer", IID_INQBaseMO);
    }

	STDMETHOD(GetNQExtWrapper)(/*[out, retval]*/ INQExtWrapper ** objNQExtWrapper)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::GetNQExtWrapper");
        
        if (m_bNqextPointerSet) {
            NQIntraProcessMutex lock("INQBaseMOImpl::GetNQExtWrapper");
                
            if (NULL == m_nqextWrapper) {
                hr = CComObject<CNQExtWrapper>::CreateInstance(&m_nqextWrapper);
                    
                if (! FAILED(hr)) {
                    NQExtWrapper & nqextWrapper = ((NQBaseMO *) m_handle)->GetNQExt();
                    m_nqextWrapper->SetHandle((void *) &nqextWrapper);
                    
                    hr = m_nqextWrapper->QueryInterface(
                        IID_INQExtWrapper, 
                        reinterpret_cast<void **> (objNQExtWrapper));
                }
                else {
                    *objNQExtWrapper = NULL;
                }
            }
               
            if (! FAILED(hr)) {
                hr = m_nqextWrapper->QueryInterface(
                    IID_INQExtWrapper, 
                    reinterpret_cast<void **> (objNQExtWrapper));
            }
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"GetNQExtWrapper cannot be called before SetNQExtPointer has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::GetNQExtWrapper", IID_INQBaseMO);
    }

	STDMETHOD(GetAMEnvironment)(/*[out, retval]*/ INQAMEnvironment ** objAMEnvironment)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::GetAMEnvironment");
        
        if (m_bInitialized) {
            NQIntraProcessMutex lock("INQBaseMOImpl::GetAMEnvironment");
                
            if (NULL == m_amEnvironment) {
                hr = CComObject<CNQAMEnvironment>::CreateInstance(&m_amEnvironment);
                    
                if (! FAILED(hr)) {
                    NQAMEnvironment & amEnv = ((NQBaseMO *) m_handle)->GetAMEnvironment();
                    m_amEnvironment->SetHandle((void *) &amEnv);
                        
                    hr = m_amEnvironment->QueryInterface(
                        IID_INQAMEnvironment, 
                        reinterpret_cast<void **> (objAMEnvironment));
                }
                else {
                    *objAMEnvironment = NULL;
                }
            }
                
            if (! FAILED(hr)) {
                hr = m_amEnvironment->QueryInterface(
                    IID_INQAMEnvironment, 
                    reinterpret_cast<void **> (objAMEnvironment));
            }
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"GetAMEnvironment cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::GetAMEnvironment", IID_INQBaseMO);
    }

	STDMETHOD(LogInfo)(/*[in]*/ BSTR strLogData)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::LogInfo");
        
        if (m_bInitialized) {
            NQDebugUtilities & debugUtils = ((NQBaseMO *) m_handle)->GetAMEnvironment().GetDebugUtilities();
                
            STD_WSTRING logData(strLogData);
                
            if (NULL != wcschr(logData.c_str(), '%')) {
                logData = DoublePercentSigns(logData.c_str());
            }
                
            debugUtils.LogInfo(
                NQCALLEDFROM,
                logData.c_str());
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"LogInfo cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::LogInfo", IID_INQBaseMO);
    }

	STDMETHOD(SetTraceSections)(/*[in]*/ int intTraceSections)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::SetTraceSections");
        
        if (m_bInitialized) {
            NQDebugUtilities & debugUtils = ((NQBaseMO *) m_handle)->GetAMEnvironment().GetDebugUtilities();
            debugUtils.m_traceSections = (unsigned long) intTraceSections;
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"SetTraceSections cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::SetTraceSections", IID_INQBaseMO);
    }

	STDMETHOD(SetTraceLevel)(/*[in]*/ int intTraceLevel)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::SetTraceLevel");
        
        if (m_bInitialized) {
            NQDebugUtilities & debugUtils = ((NQBaseMO *) m_handle)->GetAMEnvironment().GetDebugUtilities();
            debugUtils.m_traceLevel = (unsigned long) intTraceLevel;
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"SetTraceLevel cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::SetTraceLevel", IID_INQBaseMO);
    }

	STDMETHOD(TraceSection)(/*[in]*/ int intTraceSectionNumber, /*[in]*/ BSTR strTraceData)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::TraceSection");
        
        if (m_bInitialized) {
            NQDebugUtilities & debugUtils = ((NQBaseMO *) m_handle)->GetAMEnvironment().GetDebugUtilities();
            if (0 != (intTraceSectionNumber & debugUtils.m_traceLevel)) {
                STD_WSTRING traceData(strTraceData);
                    
                if (NULL != wcschr(traceData.c_str(), '%')) {
                    traceData = DoublePercentSigns(traceData.c_str());
                }
                    
                NQTRACE_SECTION(
                    debugUtils,
                    (unsigned long) intTraceSectionNumber,
                    SetData(traceData.c_str()));
            }
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"TraceSection cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::TraceSection", IID_INQBaseMO);
    }

	STDMETHOD(Trace)(/*[in]*/ int intTraceVerbosityLevel, /*[in]*/ BSTR strTraceData)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::Trace");
        
        if (m_bInitialized) {
            NQDebugUtilities & debugUtils = ((NQBaseMO *) m_handle)->GetAMEnvironment().GetDebugUtilities();
            if (((unsigned long) intTraceVerbosityLevel) <= debugUtils.m_traceLevel) {
                STD_WSTRING traceData(strTraceData);
                    
                if (NULL != wcschr(traceData.c_str(), '%')) {
                    traceData = DoublePercentSigns(traceData.c_str());
                }
                    
                NQTRACE(
                    debugUtils,
                    (unsigned long) intTraceVerbosityLevel,
                    SetData(traceData.c_str()));
            }
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"Trace cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::Trace", IID_INQBaseMO);
    }

	STDMETHOD(Assert)(/*[in]*/ VARIANT_BOOL boolAssertCondition, /*[in]*/ BSTR strAssertData)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::Assert");
        
        if (m_bInitialized) {
            if (! boolAssertCondition) {
                STD_WSTRING assertData(strAssertData);
                    
                if (NULL != wcschr(assertData.c_str(), '%')) {
                    assertData = DoublePercentSigns(assertData.c_str());
                }
                    
                NQASSERT_WITHDATA(
                    false,
                    SetData(assertData.c_str()));
            }
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"Assert cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::Assert", IID_INQBaseMO);
    }

	STDMETHOD(GetCurrentObjectInstanceIndex)(/*[out, retval]*/ VARIANT * longObjectInstanceIndex)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::GetCurrentObjectInstanceIndex");
        
        if (m_bInitialized) {
            if (NULL != longObjectInstanceIndex) {
                VariantClear(longObjectInstanceIndex);
                    
                longObjectInstanceIndex->vt = VT_I4;
                longObjectInstanceIndex->lVal = (long)
                    ((NQBaseMO *) m_handle)->GetCurrentObjectInstanceIndex(NQCALLEDFROM);
            }
            else {
                hr = E_INVALIDARG;
                NQ_COMWRAPPER_ISSUE_ERROR(L"varPropertyValue cannot be NULL", IID_INQBaseMO);
            }
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"GetCurrentObjectInstanceIndex cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::GetCurrentObjectInstanceIndex", IID_INQBaseMO);
    }

	STDMETHOD(GetCurrentObjectTypeIndex)(/*[out, retval]*/ VARIANT * longObjectTypeIndex)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::GetCurrentObjectTypeIndex");
        
        if (m_bInitialized) {
            if (NULL != longObjectTypeIndex) {
                VariantClear(longObjectTypeIndex);
                    
                longObjectTypeIndex->vt = VT_I4;
                longObjectTypeIndex->lVal = (long)
                    ((NQBaseMO *) m_handle)->GetCurrentObjectTypeIndex(NQCALLEDFROM);
            }
            else {
                hr = E_INVALIDARG;
                NQ_COMWRAPPER_ISSUE_ERROR(L"varPropertyValue cannot be NULL", IID_INQBaseMO);
            }
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"GetCurrentObjectTypeIndex cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::GetCurrentObjectTypeIndex", IID_INQBaseMO);
    }

	STDMETHOD(GetCurrentTreeViewObjectName)(/*[out, retval]*/ VARIANT * strObjectName)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::GetCurrentTreeViewObjectName");
        
        if (m_bInitialized) {
            if (NULL != strObjectName) {
                VariantClear(strObjectName);
                    
                STD_WSTRING detail = 
                    ((NQBaseMO *) m_handle)->GetCurrentTreeViewObjectName(NQCALLEDFROM);
                    
                strObjectName->vt = VT_BSTR;
                strObjectName->bstrVal = SysAllocString(detail.c_str());
                    
                if (NULL == strObjectName->bstrVal) {
                    VariantClear(strObjectName);
                    NQINSUFFICIENT_MEMORY();
                }
            }
            else {
                hr = E_INVALIDARG;
                NQ_COMWRAPPER_ISSUE_ERROR(L"varPropertyValue cannot be NULL", IID_INQBaseMO);
            }
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"GetCurrentTreeViewObjectName cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::GetCurrentTreeViewObjectName", IID_INQBaseMO);
    }

	STDMETHOD(GetTreeViewObjectDetail)(/*[in]*/ long longObjectTypeIndex, /*[in]*/ long longObjectInstanceIndex, /*[in]*/ BSTR strDetailName, /*[out, retval]*/ VARIANT * strDetailValue)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::GetCurrentTreeViewObjectDetail");
        
        if (m_bInitialized) {
            if (NULL != strDetailValue) {
                VariantClear(strDetailValue);
                    
                STD_WSTRING detail = 
                    ((NQBaseMO *) m_handle)->GetTreeViewObjectDetail(
                    longObjectTypeIndex,
                    longObjectInstanceIndex,
                    strDetailName,
                    NQCALLEDFROM);
                    
                strDetailValue->vt = VT_BSTR;
                strDetailValue->bstrVal = SysAllocString(detail.c_str());
                    
                if (NULL == strDetailValue->bstrVal) {
                    VariantClear(strDetailValue);
                    NQINSUFFICIENT_MEMORY();
                }
            }
            else {
                hr = E_INVALIDARG;
                NQ_COMWRAPPER_ISSUE_ERROR(L"varPropertyValue cannot be NULL", IID_INQBaseMO);
            }
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"GetTreeViewObjectDetail cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::GetCurrentTreeViewObjectDetail", IID_INQBaseMO);
    }

	STDMETHOD(GetCurrentTreeViewObjectDetail)(/*[in]*/ BSTR strDetailName, /*[out, retval]*/ VARIANT * strDetailValue)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::GetCurrentTreeViewObjectDetail");
        
        if (m_bInitialized) {
            if (NULL != strDetailValue) {
                VariantClear(strDetailValue);
                    
                STD_WSTRING detail = 
                    ((NQBaseMO *) m_handle)->GetCurrentTreeViewObjectDetail(strDetailName, NQCALLEDFROM);
                    
                strDetailValue->vt = VT_BSTR;
                strDetailValue->bstrVal = SysAllocString(detail.c_str());
                    
                if (NULL == strDetailValue->bstrVal) {
                    VariantClear(strDetailValue);
                    NQINSUFFICIENT_MEMORY();
                }
            }
            else {
                hr = E_INVALIDARG;
                NQ_COMWRAPPER_ISSUE_ERROR(L"varPropertyValue cannot be NULL", IID_INQBaseMO);
            }
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"GetCurrentTreeViewObjectDetail cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::GetCurrentTreeViewObjectDetail", IID_INQBaseMO);
    }

	STDMETHOD(CheckIfThresholdsCrossed)(/*[in]*/ INQTreeViewObjectResults * objResults)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::CheckIfThresholdsCrossed");
        
        if (m_bInitialized) {
            long resultsHandle = 0;
            objResults->get_Handle(&resultsHandle);
                
            NQASSERT(0 != resultsHandle);
                
            NQTreeViewObjectResults * results = (NQTreeViewObjectResults *) resultsHandle;
                
            ((NQBaseMO *) m_handle)->CheckIfThresholdsCrossed(*results, NQCALLEDFROM);
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"CheckIfThresholdsCrossed cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::CheckIfThresholdsCrossed", IID_INQBaseMO);
    }

	STDMETHOD(CalculateDeltaBetweenIterations)(/*[in]*/ INQTreeViewObjectResults * objResults)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::CalculateDeltaBetweenIterations");
        
        if (m_bInitialized) {
            long resultsHandle = 0;
            objResults->get_Handle(&resultsHandle);
                
            NQASSERT(0 != resultsHandle);
                
            NQTreeViewObjectResults * results = (NQTreeViewObjectResults *) resultsHandle;
              
            ((NQBaseMO *) m_handle)->CalculateDeltaBetweenIterations(*results, NQCALLEDFROM);
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"CalculateDeltaBetweenIterations cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::CalculateDeltaBetweenIterations", IID_INQBaseMO);
    }

	STDMETHOD(ValidateResults)(/*[in]*/ INQTreeViewObjectResults * objResults)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::ValidateResults");
        
        if (m_bInitialized) {
            long resultsHandle = 0;
            objResults->get_Handle(&resultsHandle);
                    
            NQASSERT(0 != resultsHandle);
                    
            NQTreeViewObjectResults * results = (NQTreeViewObjectResults *) resultsHandle;
                   
            ((NQBaseMO *) m_handle)->ValidateResults(*results, NQCALLEDFROM);
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"ValidateResults cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::ValidateResults", IID_INQBaseMO);
    }

	STDMETHOD(MoveToNextTreeViewObject)(/*[out, retval]*/ VARIANT * boolMoreTreeViewObjects)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::MoveToNextTreeViewObject");
        
        if (m_bInitialized) {
            if (NULL != boolMoreTreeViewObjects) {
                bool bMoreTreeViewObjects = 
                    ((NQBaseMO *) m_handle)->MoveToNextTreeViewObject(NQCALLEDFROM);
                    
                m_bIsCurrentObjectSet = bMoreTreeViewObjects;
                boolMoreTreeViewObjects->vt = VT_BOOL;
                boolMoreTreeViewObjects->boolVal = NQ_BOOL_TO_VARIANT_BOOL(bMoreTreeViewObjects);
            }
            else {
                hr = E_INVALIDARG;
                NQ_COMWRAPPER_ISSUE_ERROR(L"boolAnyTreeViewObjects cannot be NULL", IID_INQBaseMO);
            }
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"MoveToNextTreeViewObject cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::MoveToNextTreeViewObject", IID_INQBaseMO);
    }

	STDMETHOD(MoveToFirstTreeViewObject)(/*[out, retval]*/ VARIANT * boolAnyTreeViewObjects)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::MoveToFirstTreeViewObject");
        
        if (m_bInitialized) {
            if (NULL != boolAnyTreeViewObjects) {
                bool bAnyTreeViewObjects = 
                    ((NQBaseMO *) m_handle)->MoveToFirstTreeViewObject(NQCALLEDFROM);
                    
                m_bIsCurrentObjectSet = bAnyTreeViewObjects;
                boolAnyTreeViewObjects->vt = VT_BOOL;
                boolAnyTreeViewObjects->boolVal = NQ_BOOL_TO_VARIANT_BOOL(bAnyTreeViewObjects);
            }
            else {
                hr = E_INVALIDARG;
                NQ_COMWRAPPER_ISSUE_ERROR(L"boolAnyTreeViewObjects cannot be NULL", IID_INQBaseMO);
            }
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"MoveToFirstTreeViewObject cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::MoveToFirstTreeViewObject", IID_INQBaseMO);
    }

	STDMETHOD(Validate)(/*[out, retval]*/ VARIANT * strErrorMessage)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::Validate");
        
        if (! m_bInitialized) {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"Validate cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        else {
            if (NULL != strErrorMessage) {
                STD_WSTRING errorMessage =
                    ((NQBaseMO *) m_handle)->Validate(NQCALLEDFROM);
                    
                strErrorMessage->vt = VT_BSTR;
                strErrorMessage->bstrVal = SysAllocString(errorMessage.c_str());
                    
                if (NULL == strErrorMessage->bstrVal) {
                    VariantClear(strErrorMessage);
                    NQINSUFFICIENT_MEMORY();
                }
                    
                m_bValidated = true;
            }
            else {
                hr = E_INVALIDARG;
                NQ_COMWRAPPER_ISSUE_ERROR(L"strErrorMessage cannot be NULL", IID_INQBaseMO);
            }
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::Validate", IID_INQBaseMO);
    }

	STDMETHOD(GetMessageTemplate)(/*[in]*/ BSTR strMessageID, /*[out, retval]*/ VARIANT * strMessageTemplate)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::GetMessageTemplate");
        
        if (m_bInitialized) {
            if (NULL != strMessageTemplate) {
                VariantClear(strMessageTemplate);
                    
                const STD_WSTRING msgTemplate = 
                    ((NQBaseMO *) m_handle)->GetMessageTemplate(
                    strMessageID,
                    NQCALLEDFROM);
                    
                strMessageTemplate->vt = VT_BSTR;
                strMessageTemplate->bstrVal = SysAllocString(msgTemplate.c_str());
                    
                if (NULL == strMessageTemplate->bstrVal) {
                    VariantClear(strMessageTemplate);
                    NQINSUFFICIENT_MEMORY();
                }
            }
            else {
                hr = E_INVALIDARG;
                NQ_COMWRAPPER_ISSUE_ERROR(L"strMessageTemplate cannot be NULL", IID_INQBaseMO);
            }
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"GetMessageTemplate cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::GetMessageTemplate", IID_INQBaseMO);
    }

	STDMETHOD(GetKsParameterProperty)(/*[in]*/ BSTR strKsParameterName, /*[in]*/ BSTR strPropertyName, /*[out, retval]*/ VARIANT * varPropertyValue)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::GetKsParameterProperty");
        
        if (m_bInitialized) {
            if (NULL != varPropertyValue) {
                VariantClear(varPropertyValue);
                    
                const NQValue & propertyValue = 
                    ((NQBaseMO *) m_handle)->GetKsParameterProperty(
                    strKsParameterName,
                    strPropertyName, 
                    NQCALLEDFROM);
                    
                NQValueConverter convertValue(&propertyValue);
                    
                convertValue.AsVARIANT(varPropertyValue);
            }
            else {
                hr = E_INVALIDARG;
                NQ_COMWRAPPER_ISSUE_ERROR(L"varPropertyValue cannot be NULL", IID_INQBaseMO);
            }
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"GetKsParameterProperty cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::GetKsParameterProperty", IID_INQBaseMO);
    }

	STDMETHOD(GetEventFlagsProperty)(/*[in]*/ BSTR strEventCode, /*[in]*/ BSTR strPropertyName, /*[out, retval]*/ VARIANT * varPropertyValue)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::GetEventFlagsProperty");
        
        if (m_bInitialized) {
            if (NULL != varPropertyValue) {
                VariantClear(varPropertyValue);
                    
                const NQValue & propertyValue = 
                    ((NQBaseMO *) m_handle)->GetEventFlagsProperty(
                        strEventCode,
                        strPropertyName, 
                        NQCALLEDFROM);
                    
                NQValueConverter convertValue(&propertyValue);
                    
                convertValue.AsVARIANT(varPropertyValue);
            }
            else {
                hr = E_INVALIDARG;
                NQ_COMWRAPPER_ISSUE_ERROR(L"varPropertyValue cannot be NULL", IID_INQBaseMO);
            }
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"GetEventFlagsProperty cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::GetEventFlagsProperty", IID_INQBaseMO);
    }

	STDMETHOD(GetThresholdProperty)(/*[in]*/ BSTR strDatastreamName, /*[in]*/ int intThresholdIndex, /*[in]*/ BSTR strPropertyName, /*[out, retval]*/ VARIANT * varPropertyValue)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::GetThresholdProperty");
        
        if (m_bInitialized) {
            if (NULL != varPropertyValue) {
                VariantClear(varPropertyValue);
                    
                const NQValue & propertyValue = 
                    ((NQBaseMO *) m_handle)->GetThresholdProperty(
                    strDatastreamName,
                    (unsigned int) intThresholdIndex,
                    strPropertyName, 
                    NQCALLEDFROM);
                    
                NQValueConverter convertValue(&propertyValue);
                    
                convertValue.AsVARIANT(varPropertyValue);
            }
            else {
                hr = E_INVALIDARG;
                NQ_COMWRAPPER_ISSUE_ERROR(L"varPropertyValue cannot be NULL", IID_INQBaseMO);
            }
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"GetThresholdProperty cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::GetThresholdProperty", IID_INQBaseMO);
    }

	STDMETHOD(GetDatastreamProperty)(/*[in]*/ BSTR strDatastreamName, /*[in]*/ BSTR strPropertyName, /*[out, retval]*/ VARIANT * varPropertyValue)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::GetDatastreamProperty");
        
        if (m_bInitialized) {
            if (NULL != varPropertyValue) {
                VariantClear(varPropertyValue);
                    
                const NQValue & propertyValue = 
                    ((NQBaseMO *) m_handle)->GetDatastreamProperty(
                    strDatastreamName,
                    strPropertyName, 
                    NQCALLEDFROM);
                    
                NQValueConverter convertValue(&propertyValue);
                    
                convertValue.AsVARIANT(varPropertyValue);
            }
            else {
                hr = E_INVALIDARG;
                NQ_COMWRAPPER_ISSUE_ERROR(L"varPropertyValue cannot be NULL", IID_INQBaseMO);
            }
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"GetDatastreamProperty cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::GetDatastreamProperty", IID_INQBaseMO);
    }

	STDMETHOD(GetProperty)(/*[in]*/ BSTR strPropertyName, /*[out, retval]*/ VARIANT * varPropertyValue)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::GetProperty");
        
        if (m_bInitialized) {
            if (NULL != varPropertyValue) {
                VariantClear(varPropertyValue);
                    
                const NQValue & propertyValue = 
                    ((NQBaseMO *) m_handle)->GetProperty(strPropertyName, NQCALLEDFROM);
                    
                NQValueConverter convertValue(&propertyValue);
                    
                convertValue.AsVARIANT(varPropertyValue);
            }
            else {
                hr = E_INVALIDARG;
                NQ_COMWRAPPER_ISSUE_ERROR(L"varPropertyValue cannot be NULL", IID_INQBaseMO);
            }
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"GetProperty cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::GetProperty", IID_INQBaseMO);
    }

	STDMETHOD(SetProperty)(/*[in]*/ BSTR strPropertyName, /*[in]*/ VARIANT varPropertyValue)
    {
        NQ_COMWRAPPER_PROLOG("INQBaseMOImpl::SetProperty");
        
        if (m_bInitialized) {
            NQValueConverter convertValue(&varPropertyValue);
                
            ((NQBaseMO *) m_handle)->SetProperty(strPropertyName, convertValue.AsNQValue(), NQCALLEDFROM);
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"SetProperty cannot be called before Initialize has been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::SetProperty", IID_INQBaseMO);
    }

	STDMETHOD(Initialize)(/*[in]*/ VARIANT_BOOL boolTestMode)
    {
        NQ_COMWRAPPER_PROLOG_NOCALLSTACK;

        if (! m_bInitialized) {
            NQIntraProcessMutex lock("INQBaseMOImpl::Initialize");
                
            NQCallStack::InitializeProcess();
            NQCallStack::InitializeThread();
        
            NQCALLSTACK("NQBaseMO::Initialize");

            m_handle = (void *) CreateObjectForHandle();
                
            if (NULL == m_handle) {
                NQINSUFFICIENT_MEMORY();
            }
                
            m_bTestMode = NQ_VARIANT_BOOL_TO_BOOL(boolTestMode);

            if (m_bTestMode) {
                ((NQBaseMO *) m_handle)->GetAMEnvironment().SetTestMode(true);
            }
                
            m_bInitialized = true;
        }
        else {
            hr = E_FAIL;
            NQ_COMWRAPPER_ISSUE_ERROR(L"Initialize has already been called.", IID_INQBaseMO);
        }
        
        NQ_COMWRAPPER_MO_EPILOG("INQBaseMOImpl::Initialize", IID_INQBaseMO);
    }

protected:
    virtual
    void *
    CreateObjectForHandle()
    {
        return (void *) new NQBaseMO();
    }

    void* GetHandle()
    {
        return m_handle;
    }

    virtual
    void
    IssueError(
        const wchar_t * errorDescription,
        const IID &     iid) = 0;

    bool
    IsInitialized() const {return m_bInitialized;};

    bool
    IsValidated() const {return m_bValidated;};

    bool
    IsCurrentObjectSet() const {return m_bIsCurrentObjectSet;};

    STD_WSTRING m_lastException;

private:
    std::wstring
    DoublePercentSigns(const wchar_t * format)
    {
        NQCALLSTACK("INQBaseMOImpl::DoublePercentSigns");

        std::wstring retval;
        
        std::wstring copy(format);
        
        wchar_t * pLastGoodPosition = (wchar_t *) copy.c_str();
        wchar_t * pPercent = wcschr(pLastGoodPosition, '%');
        
        while (NULL != pPercent) {
            *pPercent = '\0';
            retval += pLastGoodPosition;
            retval += L"%%";
            
            pLastGoodPosition = pPercent + 1;
            pPercent = wcschr(pLastGoodPosition, '%');
        }
        
        retval += pLastGoodPosition;
        
        return retval;
    }

    void * m_handle;
    bool   m_bTestMode;
    bool   m_bInitialized;
    bool   m_bValidated;
    bool   m_bIsCurrentObjectSet;
    bool   m_bNqextPointerSet;

    CComObject<CNQAMEnvironment> * m_amEnvironment;
    CComObject<CNQExtWrapper> *    m_nqextWrapper;
};

#endif //__INQBaseMOImpl_H_
