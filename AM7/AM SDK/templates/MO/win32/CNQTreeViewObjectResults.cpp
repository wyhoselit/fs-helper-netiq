//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

// CNQTreeViewObjectResults.cpp : Implementation of CNQTreeViewObjectResults
#include "stdafx.h"
#include "NQMOSDK.h"
#include "CNQTreeViewObjectResults.h"
#include "NQAMSDK.h"
#include "NQMutex.h"
#include "NQValueConverter.h"
#include "NQComWrapper.h"

//-------------------------------------------------------------------------------
//
//  GetInternalHandle
//
//-------------------------------------------------------------------------------

void *
CNQTreeViewObjectResults::GetInternalHandle()
{
    if (NULL == m_handle) {
        NQIntraProcessMutex lock("CNQTreeViewObjectResults::GetInternalHandle");

        m_handle = (void *) new NQTreeViewObjectResults();

        if (NULL == m_handle) {
            NQINSUFFICIENT_MEMORY();
        }

        m_bOwnsHandle = true;
    }

    return m_handle;
}

/////////////////////////////////////////////////////////////////////////////
// CNQTreeViewObjectResults

STDMETHODIMP CNQTreeViewObjectResults::InterfaceSupportsErrorInfo(REFIID riid)
{
	static const IID* arr[] = 
	{
		&IID_INQTreeViewObjectResults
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
//  SetProperty
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQTreeViewObjectResults::SetProperty(
    BSTR    strPropertyName, 
    VARIANT varPropertyValue)
{
    NQ_COMWRAPPER_PROLOG("CNQTreeViewObjectResults::SetProperty");

    NQTreeViewObjectResults * results = (NQTreeViewObjectResults *) GetInternalHandle();

    NQValueConverter convertValue(&varPropertyValue);

    results->SetProperty(strPropertyName, convertValue.AsNQValue(), NQCALLEDFROM);

    NQ_COMWRAPPER_EPILOG("CNQTreeViewObjectResults::SetProperty", IID_INQTreeViewObjectResults);
}

//-------------------------------------------------------------------------------
//
//  GetProperty
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQTreeViewObjectResults::GetProperty(
    BSTR      strPropertyName, 
    VARIANT * varPropertyValue)
{
    NQ_COMWRAPPER_PROLOG("CNQTreeViewObjectResults::GetProperty");

    if (NULL != varPropertyValue) {
        VariantClear(varPropertyValue);
            
        NQTreeViewObjectResults * results = (NQTreeViewObjectResults *) GetInternalHandle();
            
        const NQValue & propertyValue = results->GetProperty(strPropertyName, NQCALLEDFROM);
            
        NQValueConverter convertValue(&propertyValue);
            
        convertValue.AsVARIANT(varPropertyValue);
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"varPropertyValue cannot be NULL", IID_INQTreeViewObjectResults);
    }

    NQ_COMWRAPPER_EPILOG("CNQTreeViewObjectResults::GetProperty", IID_INQTreeViewObjectResults);
}

//-------------------------------------------------------------------------------
//
//  GetNumberOfProperties
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQTreeViewObjectResults::GetNumberOfProperties(
    VARIANT * intNumberOfProperties)
{
    NQ_COMWRAPPER_PROLOG("CNQTreeViewObjectResults::GetNumberOfProperties");

    if (NULL != intNumberOfProperties) {
        VariantClear(intNumberOfProperties);
            
        NQTreeViewObjectResults * results = (NQTreeViewObjectResults *) GetInternalHandle();
            
        unsigned int numProperties = results->GetNumberOfProperties(NQCALLEDFROM);
            
        intNumberOfProperties->vt = VT_I4;
        intNumberOfProperties->lVal = (int) numProperties;
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"intNumberOfProperties cannot be NULL", IID_INQTreeViewObjectResults);
    }

    NQ_COMWRAPPER_EPILOG("CNQTreeViewObjectResults::GetNumberOfProperties", IID_INQTreeViewObjectResults);
}

//-------------------------------------------------------------------------------
//
//  GetPropertyName
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQTreeViewObjectResults::GetPropertyName(
    int       intIndex, 
    VARIANT * strPropertyName)
{
    NQ_COMWRAPPER_PROLOG("CNQTreeViewObjectResults::GetPropertyName");

    if (NULL != strPropertyName) {
        VariantClear(strPropertyName);
            
        NQTreeViewObjectResults * results = (NQTreeViewObjectResults *) GetInternalHandle();

        const STD_WSTRING propertyName = results->GetPropertyName((unsigned int) intIndex, NQCALLEDFROM);
            
        strPropertyName->vt = VT_BSTR;
        strPropertyName->bstrVal = SysAllocString(propertyName.c_str());

        if (NULL == strPropertyName->bstrVal) {
            VariantClear(strPropertyName);
            NQINSUFFICIENT_MEMORY();
        }
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"strPropertyName cannot be NULL", IID_INQTreeViewObjectResults);
    }

    NQ_COMWRAPPER_EPILOG("CNQTreeViewObjectResults::GetPropertyName", IID_INQTreeViewObjectResults);
}

//-------------------------------------------------------------------------------
//
//  SetDatastreamProperty
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQTreeViewObjectResults::SetDatastreamProperty(
    BSTR    strDatastreamName, 
    BSTR    strPropertyName, 
    VARIANT varPropertyValue)
{
    NQ_COMWRAPPER_PROLOG("CNQTreeViewObjectResults::SetDatastreamProperty");

    NQTreeViewObjectResults * results = (NQTreeViewObjectResults *) GetInternalHandle();

    NQValueConverter convertValue(&varPropertyValue);

    results->SetDatastreamProperty(strDatastreamName, strPropertyName, convertValue.AsNQValue(), NQCALLEDFROM);

    NQ_COMWRAPPER_EPILOG("CNQTreeViewObjectResults::SetDatastreamProperty", IID_INQTreeViewObjectResults);
}

//-------------------------------------------------------------------------------
//
//  GetDatastreamProperty
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQTreeViewObjectResults::GetDatastreamProperty(
    BSTR      strDatastreamName, 
    BSTR      strPropertyName, 
    VARIANT * varPropertyValue)
{
    NQ_COMWRAPPER_PROLOG("CNQTreeViewObjectResults::GetDatastreamProperty");

    if (NULL != varPropertyValue) {
        VariantClear(varPropertyValue);
            
        NQTreeViewObjectResults * results = (NQTreeViewObjectResults *) GetInternalHandle();
            
        const NQValue & propertyValue = results->GetDatastreamProperty(strDatastreamName, strPropertyName, NQCALLEDFROM);
            
        NQValueConverter convertValue(&propertyValue);
            
        convertValue.AsVARIANT(varPropertyValue);
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"varPropertyValue cannot be NULL", IID_INQTreeViewObjectResults);
    }

    NQ_COMWRAPPER_EPILOG("CNQTreeViewObjectResults::GetDatastreamProperty", IID_INQTreeViewObjectResults);
}

//-------------------------------------------------------------------------------
//
//  SetDatastreamToUndefined
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQTreeViewObjectResults::SetDatastreamToUndefined(
    BSTR strDatastreamName)
{
    NQ_COMWRAPPER_PROLOG("CNQTreeViewObjectResults::SetDatastreamToUndefined");

    NQTreeViewObjectResults * results = (NQTreeViewObjectResults *) GetInternalHandle();

    results->SetDatastreamToUndefined(strDatastreamName, NQCALLEDFROM);

    NQ_COMWRAPPER_EPILOG("CNQTreeViewObjectResults::SetDatastreamToUndefined", IID_INQTreeViewObjectResults);
}

//-------------------------------------------------------------------------------
//
//  GetNumberOfDatastreams
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQTreeViewObjectResults::GetNumberOfDatastreams(
    VARIANT * intNumberOfDatastreams)
{
    NQ_COMWRAPPER_PROLOG("CNQTreeViewObjectResults::GetNumberOfDatastreams");

    if (NULL != intNumberOfDatastreams) {
        VariantClear(intNumberOfDatastreams);
            
        NQTreeViewObjectResults * results = (NQTreeViewObjectResults *) GetInternalHandle();
            
        unsigned int numDatastreams = results->GetNumberOfDatastreams(NQCALLEDFROM);
            
        intNumberOfDatastreams->vt = VT_I4;
        intNumberOfDatastreams->lVal = (int) numDatastreams;
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"intNumberOfDatastreams cannot be NULL", IID_INQTreeViewObjectResults);
    }

    NQ_COMWRAPPER_EPILOG("CNQTreeViewObjectResults::GetNumberOfDatastreams", IID_INQTreeViewObjectResults);
}

//-------------------------------------------------------------------------------
//
//  GetDatastreamName
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQTreeViewObjectResults::GetDatastreamName(
    int       intIndex, 
    VARIANT * strDatastreamName)
{
    NQ_COMWRAPPER_PROLOG("CNQTreeViewObjectResults::GetDatastreamName");

    if (NULL != strDatastreamName) {
        VariantClear(strDatastreamName);
            
        NQTreeViewObjectResults * results = (NQTreeViewObjectResults *) GetInternalHandle();

        const STD_WSTRING datastreamName = results->GetDatastreamName((unsigned int) intIndex, NQCALLEDFROM);
            
        strDatastreamName->vt = VT_BSTR;
        strDatastreamName->bstrVal = SysAllocString(datastreamName.c_str());

        if (NULL == strDatastreamName->bstrVal) {
            VariantClear(strDatastreamName);
            NQINSUFFICIENT_MEMORY();
        }
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"strDatastreamName cannot be NULL", IID_INQTreeViewObjectResults);
    }

    NQ_COMWRAPPER_EPILOG("CNQTreeViewObjectResults::GetPropertyName", IID_INQTreeViewObjectResults);
}

//-------------------------------------------------------------------------------
//
//  GetNumberOfDatastreamProperties
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQTreeViewObjectResults::GetNumberOfDatastreamProperties(
    BSTR      strDatastreamName, 
    VARIANT * intNumberOfProperties)
{
    NQ_COMWRAPPER_PROLOG("CNQTreeViewObjectResults::GetNumberOfDatastreamProperties");

    if (NULL != intNumberOfProperties) {
        VariantClear(intNumberOfProperties);
            
        NQTreeViewObjectResults * results = (NQTreeViewObjectResults *) GetInternalHandle();
            
        unsigned int numProperties = results->GetNumberOfDatastreamProperties(strDatastreamName, NQCALLEDFROM);
            
        intNumberOfProperties->vt = VT_I4;
        intNumberOfProperties->lVal = (int) numProperties;
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"intNumberOfDatastreamProperties cannot be NULL", IID_INQTreeViewObjectResults);
    }

    NQ_COMWRAPPER_EPILOG("CNQTreeViewObjectResults::GetNumberOfDatastreamProperties", IID_INQTreeViewObjectResults);
}

//-------------------------------------------------------------------------------
//
//  GetDatastreamPropertyName
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQTreeViewObjectResults::GetDatastreamPropertyName(
    BSTR      strDatastreamName, 
    int       intPropertyIndex, 
    VARIANT * strPropertyName)
{
    NQ_COMWRAPPER_PROLOG("CNQTreeViewObjectResults::GetDatastreamPropertyName");

    if (NULL != strPropertyName) {
        VariantClear(strPropertyName);
            
        NQTreeViewObjectResults * results = (NQTreeViewObjectResults *) GetInternalHandle();

        const STD_WSTRING propertyName = 
            results->GetDatastreamPropertyName(
                strDatastreamName, 
                (unsigned int) intPropertyIndex, 
                NQCALLEDFROM);
            
        strPropertyName->vt = VT_BSTR;
        strPropertyName->bstrVal = SysAllocString(propertyName.c_str());

        if (NULL == strPropertyName->bstrVal) {
            VariantClear(strPropertyName);
            NQINSUFFICIENT_MEMORY();
        }
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"strPropertyName cannot be NULL", IID_INQTreeViewObjectResults);
    }
 
    NQ_COMWRAPPER_EPILOG("CNQTreeViewObjectResults::GetDatastreamPropertyName", IID_INQTreeViewObjectResults);
}

//-------------------------------------------------------------------------------
//
//  AddDynamicObjectResults
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQTreeViewObjectResults::AddDynamicObjectResults(
    BSTR        strDynamicObjectName, 
    IDispatch * objDynamicObjectResults)
{
    NQ_COMWRAPPER_PROLOG("CNQTreeViewObjectResults::AddDynamicObjectResults");

    if (NULL != objDynamicObjectResults) {
        INQTreeViewObjectResults * pDynamicObjectResults = NULL;

        objDynamicObjectResults->QueryInterface(
            IID_INQTreeViewObjectResults,
            reinterpret_cast<void **> (&pDynamicObjectResults));

        long handle = 0;
        pDynamicObjectResults->get_Handle(&handle);

        NQTreeViewObjectResults * dynamicObjectResults = 
            (NQTreeViewObjectResults *) handle;

        NQTreeViewObjectResults * results = (NQTreeViewObjectResults *) GetInternalHandle();
            
        results->AddDynamicObjectResults(
            strDynamicObjectName,
            dynamicObjectResults);

        pDynamicObjectResults->SetOwnsHandle(NQ_BOOL_TO_VARIANT_BOOL(false));

        pDynamicObjectResults->Release();
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"objDynamicResults cannot be NULL", IID_INQTreeViewObjectResults);
    }
 
    NQ_COMWRAPPER_EPILOG("CNQTreeViewObjectResults::AddDynamicObjectResults", IID_INQTreeViewObjectResults);
}

//-------------------------------------------------------------------------------
//
//  GetNumberOfDynamicObjectResults
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQTreeViewObjectResults::GetNumberOfDynamicObjectResults(
    VARIANT * intNumberOfDynamicObjectResults)
{
    NQ_COMWRAPPER_PROLOG("CNQTreeViewObjectResults::GetNumberOfDynamicObjectResults");

    if (NULL != intNumberOfDynamicObjectResults) {
        VariantClear(intNumberOfDynamicObjectResults);
            
        NQTreeViewObjectResults * results = (NQTreeViewObjectResults *) GetInternalHandle();
            
        unsigned int numDynamicObjects = results->GetNumberOfDynamicObjectResults(NQCALLEDFROM);

        intNumberOfDynamicObjectResults->vt = VT_I4;
        intNumberOfDynamicObjectResults->lVal = (long) numDynamicObjects;
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"intNumberOfDynamicObjectResults cannot be NULL", IID_INQTreeViewObjectResults);
    }
 
    NQ_COMWRAPPER_EPILOG("CNQTreeViewObjectResults::GetProperty", IID_INQTreeViewObjectResults);
}

//-------------------------------------------------------------------------------
//
//  GetDynamicObjectResults
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQTreeViewObjectResults::GetDynamicObjectResults(
    int                         intPos, 
    INQTreeViewObjectResults ** objDynamicObjectResults)
{
    NQ_COMWRAPPER_PROLOG("CNQTreeViewObjectResults::GetDynamicObjectResults");

    if (NULL != objDynamicObjectResults) {
        NQTreeViewObjectResults * results = (NQTreeViewObjectResults *) GetInternalHandle();

        NQTreeViewObjectResults & dynamicObjectResults =
            results->GetDynamicObjectResults((unsigned int) intPos, NQCALLEDFROM);

        CComObject<CNQTreeViewObjectResults> * pDynamicObject;

        hr = CComObject<CNQTreeViewObjectResults>::CreateInstance(&pDynamicObject);

        if (! FAILED(hr)) {
            pDynamicObject->put_Handle((long) &dynamicObjectResults);
            pDynamicObject->SetOwnsHandle(NQ_BOOL_TO_VARIANT_BOOL(false));

            hr = pDynamicObject->QueryInterface(
                IID_INQTreeViewObjectResults,
                reinterpret_cast<void **> (objDynamicObjectResults));

            if (FAILED(hr)) {
                delete pDynamicObject;
            }
        }
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"objDynamicResults cannot be NULL", IID_INQTreeViewObjectResults);
    }
 
    NQ_COMWRAPPER_EPILOG("CNQTreeViewObjectResults::GetDynamicObjectResults", IID_INQTreeViewObjectResults);
}

//-------------------------------------------------------------------------------
//
//  get_Handle
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQTreeViewObjectResults::get_Handle(
    long * pVal)
{
    NQ_COMWRAPPER_PROLOG("CNQTreeViewObjectResults::get_Handle");

    if (NULL != pVal) {
        *pVal = (long) GetInternalHandle();
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"pVal cannot be NULL", IID_INQTreeViewObjectResults);
    }
 
    NQ_COMWRAPPER_EPILOG("CNQTreeViewObjectResults::get_Handle", IID_INQTreeViewObjectResults);
}

//-------------------------------------------------------------------------------
//
//  put_Handle
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQTreeViewObjectResults::put_Handle(
    long newVal)
{
    NQ_COMWRAPPER_PROLOG("CNQTreeViewObjectResults::put_Handle");

    NQIntraProcessMutex lock("CNQTreeViewObjectResults::GetInternalHandle");

    if (NULL == m_handle) {
        m_handle = (void *) newVal;
    }
    else {
        hr = E_FAIL;
        NQ_COMWRAPPER_ERROR(L"Handle has already been set", IID_INQTreeViewObjectResults);
    }
 
    NQ_COMWRAPPER_EPILOG("CNQTreeViewObjectResults::get_Handle", IID_INQTreeViewObjectResults);
}

//-------------------------------------------------------------------------------
//
//  SetEventProperties
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQTreeViewObjectResults::SetEventProperties(
    BSTR    strEventCode, 
    VARIANT varEventMsgArguments)
{
    NQ_COMWRAPPER_PROLOG("CNQTreeViewObjectResults::SetEventProperties");

    if (VT_ERROR == varEventMsgArguments.vt) {
        VariantClear(&varEventMsgArguments);
    }

    NQTreeViewObjectResults * results = (NQTreeViewObjectResults *) GetInternalHandle();

    NQValueConverter convertMsgArgs(&varEventMsgArguments);

    results->SetEventProperties(
        strEventCode,
        (NQListValue *) convertMsgArgs.AsNQValue(),
        NQCALLEDFROM);
 
    NQ_COMWRAPPER_EPILOG("CNQTreeViewObjectResults::SetEventProperties", IID_INQTreeViewObjectResults);
}

//-------------------------------------------------------------------------------
//
//  GetEventProperties
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQTreeViewObjectResults::GetEventProperties(
    VARIANT * strEventCode, 
    VARIANT * varEventMsgArguments)
{
    NQ_COMWRAPPER_PROLOG("CNQTreeViewObjectResults::GetEventProperties");

    if ((NULL != strEventCode) && 
        (NULL != varEventMsgArguments)) {
        VariantClear(strEventCode);
        VariantClear(varEventMsgArguments);

        const _TCHAR * eventCode = NULL;
        NQListValue * eventMsgArguments = NULL;

        NQTreeViewObjectResults * results = (NQTreeViewObjectResults *) GetInternalHandle();
            
        results->GetEventProperties(
            eventCode,
            eventMsgArguments,
            NQCALLEDFROM);

        if (NULL != eventMsgArguments) {
            NQValueConverter convertMsgArgs(eventMsgArguments);
            convertMsgArgs.AsVARIANT(varEventMsgArguments);
        }

        strEventCode->vt = VT_BSTR;
        strEventCode->bstrVal = SysAllocString(eventCode);

        if (NULL == strEventCode->bstrVal) {
            VariantClear(strEventCode);
            NQINSUFFICIENT_MEMORY();
        }
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"strEventCode and varEventMsgArguments cannot be NULL", IID_INQTreeViewObjectResults);
    }
 
    NQ_COMWRAPPER_EPILOG("CNQTreeViewObjectResults::GetEventProperties", IID_INQTreeViewObjectResults);
}

//-------------------------------------------------------------------------------
//
//  SetDatastreamProperties
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQTreeViewObjectResults::SetDatastreamProperties(
    BSTR         strDatastreamName, 
    BSTR         strLegendInstance, 
    VARIANT      varValue, 
    VARIANT_BOOL boolBaselineEstablished, 
    BSTR         strEventCode, 
    VARIANT      varEventMsgArguments)
{
    NQ_COMWRAPPER_PROLOG("CNQTreeViewObjectResults::SetDatastreamProperties");

    if (VT_ERROR == varEventMsgArguments.vt) {
        VariantClear(&varEventMsgArguments);
    }

    NQTreeViewObjectResults * results = (NQTreeViewObjectResults *) GetInternalHandle();

    NQValueConverter convertValue(&varValue);
    NQValueConverter convertMsgArgs(&varEventMsgArguments);

    results->SetDatastreamProperties(
        strDatastreamName,
        strLegendInstance,
        convertValue.AsNQValue(),
        NQ_VARIANT_BOOL_TO_BOOL(boolBaselineEstablished),
        strEventCode,
        (NQListValue *) convertMsgArgs.AsNQValue(),
        NQCALLEDFROM);
 
    NQ_COMWRAPPER_EPILOG("CNQTreeViewObjectResults::SetDatastreamProperties", IID_INQTreeViewObjectResults);
}

//-------------------------------------------------------------------------------
//
//  SetOwnsHandle
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQTreeViewObjectResults::SetOwnsHandle(
    VARIANT_BOOL boolOwnsHandle)
{
    m_bOwnsHandle = NQ_VARIANT_BOOL_TO_BOOL(boolOwnsHandle);
    
	return S_OK;
}

//-------------------------------------------------------------------------------
//
//  FinalRelease
//
//-------------------------------------------------------------------------------

void CNQTreeViewObjectResults::FinalRelease()
{
    if ((NULL != m_handle) && (m_bOwnsHandle)) {
        try {
            delete ((NQTreeViewObjectResults *) m_handle);
        }
        catch (...) {
        }
    }
}

