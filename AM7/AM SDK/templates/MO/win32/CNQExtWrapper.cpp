//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

// CNQExtWrapper.cpp : Implementation of CNQExtWrapper
#include "stdafx.h"
#include "NQMOSDK.h"
#include "CNQExtWrapper.h"
#include "NQAMSDK.h"
#include "NQValueConverter.h"
#include "NQComWrapper.h"
#include <memory>

/////////////////////////////////////////////////////////////////////////////
// CNQExtWrapper

STDMETHODIMP CNQExtWrapper::InterfaceSupportsErrorInfo(REFIID riid)
{
	static const IID* arr[] = 
	{
		&IID_INQExtWrapper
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
//  AbortScript
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::AbortScript(
    BSTR         strTreeViewObject, 
    BSTR         strAbortMessage, 
    long         longSeverity, 
    VARIANT_BOOL boolRaiseError)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::AbortScript");

    ((NQExtWrapper *) m_handle)->AbortScript(
        strTreeViewObject,
        strAbortMessage,
        (unsigned long) longSeverity,
        NQ_VARIANT_BOOL_TO_BOOL(boolRaiseError),
        NQCALLEDFROM);

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::AbortScript", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  AbortScriptEx
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::AbortScriptEx(
    BSTR         strKBID,
    BSTR         strMetadataXML,
    BSTR         strTreeViewObject, 
    BSTR         strAbortMessage, 
    long         longSeverity, 
    VARIANT_BOOL boolRaiseError)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::AbortScriptEx");

    ((NQExtWrapper *) m_handle)->AbortScriptEx(
        strKBID,
        strMetadataXML,
        strTreeViewObject,
        strAbortMessage,
        (unsigned long) longSeverity,
        NQ_VARIANT_BOOL_TO_BOOL(boolRaiseError),
        NQCALLEDFROM);

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::AbortScriptEx", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  CreateData
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::CreateData(
    BSTR         strDatastreamID, 
    BSTR         strLegend, 
    BSTR         strDynamicLegend, 
    BSTR         strTreeViewObject, 
    double       dblValue, 
    BSTR         strDataDetails, 
    VARIANT_BOOL boolAreDetailsInFile)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::CreateData");

    ((NQExtWrapper *) m_handle)->CreateData(
        strDatastreamID,
        strLegend,
        strDynamicLegend,
        strTreeViewObject,
        dblValue,
        strDataDetails,
        NQ_VARIANT_BOOL_TO_BOOL(boolAreDetailsInFile),
        NQCALLEDFROM);

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::CreateData", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  CreateDataEx
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::CreateDataEx(
    BSTR         strKBID,
    BSTR         strMetadataXML,
    BSTR         strDatastreamID, 
    BSTR         strLegend, 
    BSTR         strDynamicLegend, 
    BSTR         strTreeViewObject, 
    double       dblValue, 
    BSTR         strDataDetails, 
    VARIANT_BOOL boolAreDetailsInFile)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::CreateDataEx");

    ((NQExtWrapper *) m_handle)->CreateDataEx(
        strKBID,
        strMetadataXML,
        strDatastreamID,
        strLegend,
        strDynamicLegend,
        strTreeViewObject,
        dblValue,
        strDataDetails,
        NQ_VARIANT_BOOL_TO_BOOL(boolAreDetailsInFile),
        NQCALLEDFROM);

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::CreateDataEx", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  CreateData2
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::CreateData2(
    BSTR         strDatastreamID, 
    BSTR         strLegend, 
    BSTR         strDynamicLegend, 
    BSTR         strTreeViewObject, 
    double       dblValue, 
    BSTR         strDataDetails, 
    VARIANT_BOOL boolAreDetailsInFile, 
    BSTR         strDynamicTableSchema, 
    long         longLogLimitInDays, 
    VARIANT_BOOL boolDeleteDetailsFile)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::CreateData2");

    ((NQExtWrapper *) m_handle)->CreateData(
        strDatastreamID,
        strLegend,
        strDynamicLegend,
        strTreeViewObject,
        dblValue,
        strDataDetails,
        NQ_VARIANT_BOOL_TO_BOOL(boolAreDetailsInFile),
        strDynamicTableSchema,
        longLogLimitInDays,
        NQ_VARIANT_BOOL_TO_BOOL(boolDeleteDetailsFile),
        NQCALLEDFROM);

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::CreateData2", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  CreateDataEx2
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::CreateDataEx2(
    BSTR         strKBID,
    BSTR         strMetadataXML,
    BSTR         strDatastreamID, 
    BSTR         strLegend, 
    BSTR         strDynamicLegend, 
    BSTR         strTreeViewObject, 
    double       dblValue, 
    BSTR         strDataDetails, 
    VARIANT_BOOL boolAreDetailsInFile, 
    BSTR         strDynamicTableSchema, 
    long         longLogLimitInDays, 
    VARIANT_BOOL boolDeleteDetailsFile)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::CreateDataEx2");

    ((NQExtWrapper *) m_handle)->CreateDataEx(
        strKBID,
        strMetadataXML,
        strDatastreamID,
        strLegend,
        strDynamicLegend,
        strTreeViewObject,
        dblValue,
        strDataDetails,
        NQ_VARIANT_BOOL_TO_BOOL(boolAreDetailsInFile),
        strDynamicTableSchema,
        longLogLimitInDays,
        NQ_VARIANT_BOOL_TO_BOOL(boolDeleteDetailsFile),
        NQCALLEDFROM);

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::CreateDataEx2", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  CreateEvent
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::CreateEvent(
    long         longSeverity, 
    BSTR         strShortMessage, 
    BSTR         strActionName, 
    BSTR         strTreeViewObject, 
    double       dblValue, 
    BSTR         strEventDetails, 
    BSTR         strEventSource, 
    long         longEventID, 
    VARIANT_BOOL boolAreDetailsInFile, 
    VARIANT_BOOL boolDeleteDetailsFile)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::CreateEvent");

    ((NQExtWrapper *) m_handle)->CreateEvent(
        longSeverity,
        strShortMessage,
        strActionName,
        strTreeViewObject,
        dblValue,
        strEventDetails,
        strEventSource,
        longEventID,
        NQ_VARIANT_BOOL_TO_BOOL(boolAreDetailsInFile),
        NQ_VARIANT_BOOL_TO_BOOL(boolDeleteDetailsFile),
        NQCALLEDFROM);

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::CreateEvent", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  CreateEventEx
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::CreateEventEx(
    BSTR         strKBID,
    BSTR         strMetadataXML,
    long         longSeverity, 
    BSTR         strShortMessage, 
    BSTR         strActionName, 
    BSTR         strTreeViewObject, 
    double       dblValue, 
    BSTR         strEventDetails, 
    BSTR         strEventSource, 
    long         longEventID, 
    VARIANT_BOOL boolAreDetailsInFile, 
    VARIANT_BOOL boolDeleteDetailsFile)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::CreateEventEx");

    ((NQExtWrapper *) m_handle)->CreateEventEx(
        strKBID,
        strMetadataXML,
        longSeverity,
        strShortMessage,
        strActionName,
        strTreeViewObject,
        dblValue,
        strEventDetails,
        strEventSource,
        longEventID,
        NQ_VARIANT_BOOL_TO_BOOL(boolAreDetailsInFile),
        NQ_VARIANT_BOOL_TO_BOOL(boolDeleteDetailsFile),
        NQCALLEDFROM);

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::CreateEventEx", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  ExportData
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::ExportData(
    BSTR strExportKey, 
    BSTR strExportValue)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::ExportData");

    ((NQExtWrapper *) m_handle)->ExportData(
        strExportKey,
        strExportValue,
        NQCALLEDFROM);

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::ExportData", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  ExportHugeData
//
//-------------------------------------------------------------------------------

STDMETHODIMP CNQExtWrapper::ExportHugeData(
    BSTR    strExportKey, 
    VARIANT varExportValue)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::ExportHugeData");

    NQValueConverter convertValue(&varExportValue);

    STD_AUTO_PTR<NQValue> valuePtr(convertValue.AsNQValue());

    ((NQExtWrapper *) m_handle)->ExportHugeData(
        strExportKey,
        valuePtr.get(),
        NQCALLEDFROM);

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::ExportHugeData", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  GetJobID
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::GetJobID(
    VARIANT * longJobID)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::GetJobID");

    if (NULL != longJobID) {
        VariantClear(longJobID);

        longJobID->vt = VT_I4;
        longJobID->lVal = (long) ((NQExtWrapper *) m_handle)->GetJobID(NQCALLEDFROM);
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"longJobID cannot be NULL", IID_INQExtWrapper);
    }

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::GetJobID", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  GetMachineName
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::GetMachineName(
    VARIANT * strMachineName)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::GetMachineName");

    if (NULL != strMachineName) {
        VariantClear(strMachineName);

        strMachineName->vt = VT_BSTR;
        std::wstring machName = ((NQExtWrapper *) m_handle)->GetMachineName(NQCALLEDFROM);

        strMachineName->bstrVal = SysAllocString(machName.c_str());

        if (NULL == strMachineName->bstrVal) {
            VariantClear(strMachineName);
            NQINSUFFICIENT_MEMORY();
        }
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"strMachineName cannot be NULL", IID_INQExtWrapper);
    }

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::GetMachineName", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  GetScriptInterval
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::GetScriptInterval(
    VARIANT * longScriptInterval)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::GetScriptInterval");

    if (NULL != longScriptInterval) {
        VariantClear(longScriptInterval);

        longScriptInterval->vt = VT_I4;
        longScriptInterval->lVal = (long) ((NQExtWrapper *) m_handle)->GetScriptInterval(NQCALLEDFROM);
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"longScriptInterval cannot be NULL", IID_INQExtWrapper);
    }

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::GetScriptInterval", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  GetSecurityContext
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::GetSecurityContext(
    BSTR      strLabel, 
    BSTR      strSublabel, 
    VARIANT * strValue1, 
    VARIANT * strValue2, 
    VARIANT * strValue3)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::GetSecurityContext");

    if ((NULL != strValue1) &&
        (NULL != strValue2) &&
        (NULL != strValue3)) {
        VariantClear(strValue1);
        VariantClear(strValue2);
        VariantClear(strValue3);

        std::wstring value1;
        std::wstring value2;
        std::wstring value3;

        ((NQExtWrapper *) m_handle)->GetSecurityContext(
            strLabel,
            strSublabel,
            value1,
            value2,
            value3,
            NQCALLEDFROM);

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
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"strValue1, strValue2, and strValue3 cannot be NULL", IID_INQExtWrapper);
    }

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::GetSecurityContext", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  GetTempFileName
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::GetTempFileName(
    BSTR      strTempFilePath, 
    BSTR      strFileNamePrefix, 
    long      longUniqueID, 
    VARIANT * strTempFileName)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::GetTempFileName");

    if (NULL != strTempFileName) {
        VariantClear(strTempFileName);

        std::wstring tempFileName = ((NQExtWrapper *) m_handle)->GetTempFileName(
            strTempFilePath,
            strFileNamePrefix,
            (unsigned long) longUniqueID,
            NQCALLEDFROM);

        strTempFileName->vt = VT_BSTR;
        strTempFileName->bstrVal = SysAllocString(tempFileName.c_str());

        if (NULL == strTempFileName->bstrVal) {
            VariantClear(strTempFileName);
            NQINSUFFICIENT_MEMORY();
        }
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"strTempFileName cannot be NULL", IID_INQExtWrapper);
    }

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::GetTempFileName", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  ImportData
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::ImportData(
    BSTR      strImportKey, 
    VARIANT * strImportValue)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::ImportData");

    if (NULL != strImportValue) {
        VariantClear(strImportValue);

        std::wstring importValue = ((NQExtWrapper *) m_handle)->ImportData(
            strImportKey,
            NQCALLEDFROM);

        strImportValue->vt = VT_BSTR;
        strImportValue->bstrVal = SysAllocString(importValue.c_str());

        if (NULL == strImportValue->bstrVal) {
            VariantClear(strImportValue);
            NQINSUFFICIENT_MEMORY();
        }
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"strImportValue cannot be NULL", IID_INQExtWrapper);
    }

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::ImportData", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  ImportHugeData
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::ImportHugeData(
    BSTR      strImportKey, 
    VARIANT * varImportValue)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::ImportHugeData");

    if (NULL != varImportValue) {
        VariantClear(varImportValue);

        STD_AUTO_PTR<NQValue> valuePtr(
            ((NQExtWrapper *) m_handle)->ImportHugeData(
                strImportKey,
                NQCALLEDFROM));

        NQValueConverter convertValue(valuePtr.get());

        convertValue.AsVARIANT(varImportValue);
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"varImportValue cannot be NULL", IID_INQExtWrapper);
    }

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::ImportHugeData", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  GetIterationCount
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::GetIterationCount(
    VARIANT * longIterationCount)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::GetIterationCount");

    if (NULL != longIterationCount) {
        VariantClear(longIterationCount);

        longIterationCount->vt = VT_I4;
        longIterationCount->lVal = (long) ((NQExtWrapper *) m_handle)->GetIterationCount(NQCALLEDFROM);
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"longIterationCount cannot be NULL", IID_INQExtWrapper);
    }

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::GetIterationCount", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  Trace
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::Trace(
    BSTR strTraceData)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::Trace");

    ((NQExtWrapper *) m_handle)->Trace(
        strTraceData,
        NQCALLEDFROM);

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::Trace", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  DataHeader
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::DataHeader(
    BSTR strLegend, 
    BSTR strDatastreamID, 
    BSTR strTreeViewObject)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::DataHeader");

    ((NQExtWrapper *) m_handle)->DataHeader(
        strLegend,
        strDatastreamID,
        strTreeViewObject,
        NQCALLEDFROM);

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::DataHeader", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  DataLog
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::DataLog(
    BSTR   strDatastreamID, 
    double dblValue, 
    BSTR   strDataDetails)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::DataLog");

    ((NQExtWrapper *) m_handle)->DataLog(
        strDatastreamID,
        dblValue,
        strDataDetails,
        NQCALLEDFROM);

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::DataLog", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  DynaCollectData
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::DynaCollectData(
    BSTR         strDatastreamID, 
    BSTR         strLegend, 
    BSTR         strDynamicLegend, 
    BSTR         strTreeViewObject, 
    double       dblValue, 
    BSTR         strDataDetails, 
    VARIANT_BOOL boolAreDetailsInFile, 
    BSTR         strDynamicTableSchema, 
    long         longLogLimitInDays, 
    double       dblLowWatermark, 
    double       dblHighWatermark, 
    VARIANT_BOOL boolDeleteDetailsFile, 
    VARIANT_BOOL boolLogOnHeaderCreate)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::DynaCollectData");

    ((NQExtWrapper *) m_handle)->DynaCollectData(
        strDatastreamID,
        strLegend,
        strDynamicLegend,
        strTreeViewObject,
        dblValue,
        strDataDetails,
        NQ_VARIANT_BOOL_TO_BOOL(boolAreDetailsInFile),
        strDynamicTableSchema,
        longLogLimitInDays,
        dblLowWatermark,
        dblHighWatermark,
        NQ_VARIANT_BOOL_TO_BOOL(boolDeleteDetailsFile),
        NQ_VARIANT_BOOL_TO_BOOL(boolLogOnHeaderCreate),
        NQCALLEDFROM);

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::DynaCollectData", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  DynaDataLog
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::DynaDataLog(
    BSTR   strDatastreamID, 
    BSTR   strLegend, 
    double dblValue, 
    BSTR   strDataDetails, 
    BSTR   strTreeViewObject)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::DynaDataLog");

    ((NQExtWrapper *) m_handle)->DynaDataLog(
        strDatastreamID,
        strLegend,
        dblValue,
        strDataDetails,
        strTreeViewObject,
        NQCALLEDFROM);

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::DynaDataLog", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  LongDataLog
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::LongDataLog(
    BSTR         strDatastreamID, 
    double       dblValue, 
    BSTR         strDataDetailsFileName, 
    VARIANT_BOOL boolDeleteDetailsFile)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::LongDataLog");

    ((NQExtWrapper *) m_handle)->LongDataLog(
        strDatastreamID,
        dblValue,
        strDataDetailsFileName,
        NQ_VARIANT_BOOL_TO_BOOL(boolDeleteDetailsFile),
        NQCALLEDFROM);

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::LongDataLog", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  LongDynaDataLog
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::LongDynaDataLog(
    BSTR         strDatastreamID, 
    BSTR         strLegend, 
    double       dblValue, 
    BSTR         strDataDetailsFileName, 
    VARIANT_BOOL boolDeleteDetailsFile, 
    BSTR         strTreeViewObject)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::LongDynaDataLog");

    ((NQExtWrapper *) m_handle)->LongDynaDataLog(
        strDatastreamID,
        strLegend,
        dblValue,
        strDataDetailsFileName,
        NQ_VARIANT_BOOL_TO_BOOL(boolDeleteDetailsFile),
        strTreeViewObject,
        NQCALLEDFROM);

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::LongDynaDataLog", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  MCAbort
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::MCAbort(
    BSTR         strTreeViewObject, 
    BSTR         strAbortMessage, 
    long         longSeverity, 
    VARIANT_BOOL boolRaiseEvent, 
    VARIANT_BOOL boolRaiseError)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::MCAbort");

    ((NQExtWrapper *) m_handle)->MCAbort(
        strTreeViewObject,
        strAbortMessage,
        longSeverity,
        NQ_VARIANT_BOOL_TO_BOOL(boolRaiseEvent),
        NQ_VARIANT_BOOL_TO_BOOL(boolRaiseError),
        NQCALLEDFROM);

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::MCAbort", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  MCEnterCS
//
//-------------------------------------------------------------------------------

STDMETHODIMP CNQExtWrapper::MCEnterCS()
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::MCEnterCS");

    ((NQExtWrapper *) m_handle)->MCEnterCS(NQCALLEDFROM);

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::MCEnterCS", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  MCExitCS
//
//-------------------------------------------------------------------------------

STDMETHODIMP CNQExtWrapper::MCExitCS()
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::MCExitCS");

    ((NQExtWrapper *) m_handle)->MCExitCS(NQCALLEDFROM);

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::MCExitCS", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  MCGetMOID
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::MCGetMOID(
    BSTR      strProgramID, 
    BSTR      strVersion, 
    VARIANT * strMOID)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::MCGetMOID");

    if (NULL != strMOID) {
        VariantClear(strMOID);

        std::wstring moid = ((NQExtWrapper *) m_handle)->MCGetMOID(
            strProgramID,
            strVersion,
            NQCALLEDFROM);

        strMOID->vt = VT_BSTR;
        strMOID->bstrVal = SysAllocString(moid.c_str());

        if (NULL == strMOID->bstrVal) {
            VariantClear(strMOID);
            NQINSUFFICIENT_MEMORY();
        }
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"strMOID cannot be NULL", IID_INQExtWrapper);
    }

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::MCGetMOID", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  NQSleep
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::NQSleep(
    long         longMillisecondsToSleep, 
    VARIANT_BOOL boolNoAbort, 
    VARIANT *    longReturnValue)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::NQSleep");

    if (NULL != longReturnValue) {
        VariantClear(longReturnValue);

        longReturnValue->vt = VT_I4;
        longReturnValue->lVal = (long) ((NQExtWrapper *) m_handle)->NQSleep(
            longMillisecondsToSleep,
            NQ_VARIANT_BOOL_TO_BOOL(boolNoAbort),
            NQCALLEDFROM);
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"longReturnValue cannot be NULL", IID_INQExtWrapper);
    }

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::NQSleep", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  MCVersion
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::MCVersion(
    BSTR         strWhichDll, 
    VARIANT_BOOL boolFullpath, 
    VARIANT *    strVersion)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::MCVersion");

    if (NULL != strVersion) {
        VariantClear(strVersion);

        std::wstring version = ((NQExtWrapper *) m_handle)->MCVersion(
            strWhichDll,
            NQ_VARIANT_BOOL_TO_BOOL(boolFullpath),
            NQCALLEDFROM);

        strVersion->vt = VT_BSTR;
        strVersion->bstrVal = SysAllocString(version.c_str());

        if (NULL == strVersion->bstrVal) {
            VariantClear(strVersion);
            NQINSUFFICIENT_MEMORY();
        }
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"strVersion cannot be NULL", IID_INQExtWrapper);
    }

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::MCVersion", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  MSActions
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::MSActions(
    long   longSeverity, 
    BSTR   strShortMessage, 
    BSTR   strActionName, 
    BSTR   strTreeViewObjectName, 
    BSTR   strDetailedMessage, 
    double dblValue)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::MSActions");

    ((NQExtWrapper *) m_handle)->MSActions(
        (unsigned long) longSeverity,
        strShortMessage,
        strActionName,
        strTreeViewObjectName,
        strDetailedMessage,
        dblValue,
        NQCALLEDFROM);

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::MSActions", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  MSLongActions
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::MSLongActions(
    long         longSeverity, 
    BSTR         strShortMessage, 
    BSTR         strActionName, 
    BSTR         strTreeViewObjectName, 
    BSTR         strDetailedMessageFile, 
    VARIANT_BOOL boolDeleteDetailedMessageFile, 
    double       dblValue)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::MSLongActions");

    ((NQExtWrapper *) m_handle)->MSLongActions(
        (unsigned long) longSeverity,
        strShortMessage,
        strActionName,
        strTreeViewObjectName,
        strDetailedMessageFile,
        NQ_VARIANT_BOOL_TO_BOOL(boolDeleteDetailedMessageFile),
        dblValue,
        NQCALLEDFROM);

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::MSLongActions", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  DictionaryInsertValue
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::DictionaryInsertValue(
    BSTR      strName, 
    BSTR      strValue, 
    VARIANT * longReturnValue)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::DictionaryInsertValue");

    if (NULL != longReturnValue) {
        VariantClear(longReturnValue);

        longReturnValue->vt = VT_I4;
        longReturnValue->lVal = (long) ((NQExtWrapper *) m_handle)->DictionaryInsertValue(
            strName,
            strValue,
            NQCALLEDFROM);
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"longReturnValue cannot be NULL", IID_INQExtWrapper);
    }

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::DictionaryInsertValue", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  DictionaryRetrieveValue
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::DictionaryRetrieveValue(
    BSTR      strName, 
    VARIANT * strValue)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::DictionaryRetrieveValue");

    if (NULL != strValue) {
        VariantClear(strValue);

        std::wstring value = ((NQExtWrapper *) m_handle)->DictionaryRetrieveValue(
            strName,
            NQCALLEDFROM);

        strValue->vt = VT_BSTR;
        strValue->bstrVal = SysAllocString(value.c_str());

        if (NULL == strValue->bstrVal) {
            VariantClear(strValue);
            NQINSUFFICIENT_MEMORY();
        }
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"strValue cannot be NULL", IID_INQExtWrapper);
    }

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::DictionaryRetrieveValue", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  DictionaryRetrieveAllValues
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::DictionaryRetrieveAllValues(
    VARIANT * arrValues)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::DictionaryRetrieveAllValues");

    if (NULL != arrValues) {
        VariantClear(arrValues);

        STD_AUTO_PTR<NQMapValue> keysAndValues(NQMapValue::NewValue());
        STD_AUTO_PTR<NQListValue> pairs(NQListValue::NewValue());

        ((NQExtWrapper *) m_handle)->DictionaryRetrieveAllValues(
            *(keysAndValues.get()),
            NQCALLEDFROM);

        NQStringList keys;
        keysAndValues.get()->GetKeys(keys, NQCALLEDFROM);

        unsigned int numKeys = keys.GetNumberOfElements();

        for (unsigned int ix = 0; ix < numKeys; ix++) {
            const std::wstring key = keys.GetElement(ix, NQCALLEDFROM);

            pairs.get()->AddElement(NQValue::NewValue(key.c_str()), NQCALLEDFROM);

            NQValue * value = keysAndValues.get()->GetElement(key.c_str(), NQCALLEDFROM);

            pairs.get()->AddElement(NQValue::NewValue(value->AsString()), NQCALLEDFROM);
        }

        NQValueConverter valueConverter(pairs.get());
        valueConverter.AsVARIANT(arrValues);
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"arrValues cannot be NULL", IID_INQExtWrapper);
    }

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::DictionaryRetrieveAllValues", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  DictionaryRetrieveByPattern
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::DictionaryRetrieveByPattern(
    BSTR      strPattern, 
    VARIANT * arrValues)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::DictionaryRetrieveByPattern");

    if (NULL != arrValues) {
        VariantClear(arrValues);

        STD_AUTO_PTR<NQMapValue> keysAndValues(NQMapValue::NewValue());
        STD_AUTO_PTR<NQListValue> pairs(NQListValue::NewValue());

        ((NQExtWrapper *) m_handle)->DictionaryRetrieveByPattern(
            *(keysAndValues.get()),
            strPattern,
            NQCALLEDFROM);

        NQStringList keys;
        keysAndValues.get()->GetKeys(keys, NQCALLEDFROM);

        unsigned int numKeys = keys.GetNumberOfElements();

        for (unsigned int ix = 0; ix < numKeys; ix++) {
            const std::wstring key = keys.GetElement(ix, NQCALLEDFROM);

            pairs.get()->AddElement(NQValue::NewValue(key.c_str()), NQCALLEDFROM);

            NQValue * value = keysAndValues.get()->GetElement(key.c_str(), NQCALLEDFROM);

            pairs.get()->AddElement(NQValue::NewValue(value->AsString()), NQCALLEDFROM);
        }

        NQValueConverter valueConverter(pairs.get());
        valueConverter.AsVARIANT(arrValues);
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"arrValues cannot be NULL", IID_INQExtWrapper);
    }

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::DictionaryRetrieveByPattern", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  DictionaryRemoveValue
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::DictionaryRemoveValue(
    BSTR      strName, 
    VARIANT * longReturnValue)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::DictionaryRemoveValue");

    if (NULL != longReturnValue) {
        VariantClear(longReturnValue);

        longReturnValue->vt = VT_I4;
        longReturnValue->lVal = (long) ((NQExtWrapper *) m_handle)->DictionaryRemoveValue(
            strName,
            NQCALLEDFROM);
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"longReturnValue cannot be NULL", IID_INQExtWrapper);
    }

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::DictionaryRemoveValue", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  IsMCAction
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::IsMCAction(
    VARIANT * boolAction)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::IsMCAction");

    if (NULL != boolAction) {
        VariantClear(boolAction);

        boolAction->vt = VT_BOOL;
        boolAction->boolVal = 
            NQ_BOOL_TO_VARIANT_BOOL(
                ((NQExtWrapper *) m_handle)->IsMCAction(NQCALLEDFROM));
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"boolAction cannot be NULL", IID_INQExtWrapper);
    }

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::IsMCAction", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  IsActionAllowed
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::IsActionAllowed(
    long      longActionType, 
    long      longHoursBetweenActions, 
    VARIANT * strErrorMessage, 
    VARIANT * boolActionAllowed)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::IsActionAllowed");

    if ((NULL != boolActionAllowed) &&
        (NULL != strErrorMessage)) {
        VariantClear(strErrorMessage);
        VariantClear(boolActionAllowed);

        std::wstring errorMessage;

        boolActionAllowed->vt = VT_BOOL;
        boolActionAllowed->boolVal = 
            NQ_BOOL_TO_VARIANT_BOOL(
                ((NQExtWrapper *) m_handle)->IsActionAllowed(
                    longActionType,
                    longHoursBetweenActions,
                    errorMessage,
                    NQCALLEDFROM));

        strErrorMessage->vt = VT_BSTR;
        strErrorMessage->bstrVal = SysAllocString(errorMessage.c_str());

        if (NULL == strErrorMessage->bstrVal) {
            VariantClear(strErrorMessage);
            NQINSUFFICIENT_MEMORY();
        }
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"strErrorMessage and boolActionRunning cannot be NULL", IID_INQExtWrapper);
    }

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::IsActionAllowed", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  MCIsActionRunning
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::MCIsActionRunning(
    BSTR      strActionName, 
    VARIANT * boolActionRunning)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::MCIsActionRunning");

    if (NULL != boolActionRunning) {
        VariantClear(boolActionRunning);

        boolActionRunning->vt = VT_BOOL;
        boolActionRunning->boolVal = 
            NQ_BOOL_TO_VARIANT_BOOL(
                ((NQExtWrapper *) m_handle)->MCIsActionRunning(
                    strActionName,
                    NQCALLEDFROM));
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"boolActionRunning cannot be NULL", IID_INQExtWrapper);
    }

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::MCIsActionRunning", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  CreateProxyEvent
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::CreateProxyEvent(
    long         longSeverity, 
    BSTR         strShortMessage, 
    BSTR         strActionName, 
    BSTR         strTreeViewObject, 
    double       dblValue, 
    BSTR         strEventDetails, 
    BSTR         strEventSource, 
    long         longEventID, 
    VARIANT_BOOL boolAreDetailsInFile, 
    VARIANT_BOOL boolDeleteDetailsFile)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::CreateProxyEvent");

    ((NQExtWrapper *) m_handle)->CreateProxyEvent(
        longSeverity,
        strShortMessage,
        strActionName,
        strTreeViewObject,
        dblValue,
        strEventDetails,
        strEventSource,
        longEventID,
        NQ_VARIANT_BOOL_TO_BOOL(boolAreDetailsInFile),
        NQ_VARIANT_BOOL_TO_BOOL(boolDeleteDetailsFile),
        NQCALLEDFROM);

     NQ_COMWRAPPER_EPILOG("CNQExtWrapper::CreateProxyEvent", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  SetHandle
//
//-------------------------------------------------------------------------------

void
CNQExtWrapper::SetHandle(
    void * handle)
{
    m_handle = handle;
}

//-------------------------------------------------------------------------------
//
//  PerformCommand
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::PerformCommand(
    BSTR         strCommandAndArgs, 
    VARIANT_BOOL boolIncludeStderr,
    VARIANT_BOOL boolWriteResultsToFile,
    VARIANT_BOOL boolEncryptInLogFile,
    BSTR         strWorkingDirectory, 
    VARIANT      arrEnvironmentVariables, 
    VARIANT *    strResults)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::PerformCommand");

    if (NULL != strResults) {
        STD_WSTRING results;

        const _TCHAR * pWorkingDirectory = NULL;
            
        if (_tcslen(strWorkingDirectory) > 0) {
            pWorkingDirectory = strWorkingDirectory;
        }
            
        NQStringList environmentVariables;
        NQStringList * pEnvironmentVariables = &environmentVariables;
            
        if (VT_EMPTY == arrEnvironmentVariables.vt) {
            pEnvironmentVariables = NULL;
        }
        else {
            NQValueConverter convertValue(&arrEnvironmentVariables);
                
            STD_AUTO_PTR<NQValue> valuePtr(convertValue.AsNQValue());
                
            NQListValue * pEnvVars = valuePtr.get()->value.listVal;
            unsigned int numVars = pEnvVars->GetNumberOfElements(NQCALLEDFROM);
            for (unsigned int ix = 0; ix < numVars; ix++) {
                environmentVariables.AddElement(
                    pEnvVars->GetElement(ix, NQCALLEDFROM)->value.stringVal,
                    NQCALLEDFROM);
            }
        }
            
        results = ((NQExtWrapper *) m_handle)->PerformCommand(
            strCommandAndArgs,
            NQ_VARIANT_BOOL_TO_BOOL(boolIncludeStderr),
            NQ_VARIANT_BOOL_TO_BOOL(boolWriteResultsToFile),
            NQ_VARIANT_BOOL_TO_BOOL(boolEncryptInLogFile),
            pWorkingDirectory,
            pEnvironmentVariables,
            NQCALLEDFROM);
            
        strResults->vt = VT_BSTR;
        strResults->bstrVal = SysAllocString(results.c_str());
                
        if (NULL == strResults->bstrVal) {
            VariantClear(strResults);
            NQINSUFFICIENT_MEMORY();
        }
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"strResults cannot be NULL", IID_INQExtWrapper);
    }

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::PerformCommand", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  StartBackgroundProcess
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::StartBackgroundProcess(
    BSTR         strExecutable, 
    BSTR         strParameters,
    VARIANT_BOOL boolEncryptInLogFile,
    BSTR         strWorkingDirectory, 
    VARIANT      arrEnvironmentVariables) 
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::StartBackgroundProcess");

    const _TCHAR * pWorkingDirectory = NULL;

    if (_tcslen(strWorkingDirectory) > 0) {
        pWorkingDirectory = strWorkingDirectory;
    }

    NQStringList environmentVariables;
    NQStringList * pEnvironmentVariables = &environmentVariables;

    if (VT_EMPTY == arrEnvironmentVariables.vt) {
        pEnvironmentVariables = NULL;
    }
    else {
        NQValueConverter convertValue(&arrEnvironmentVariables);

        STD_AUTO_PTR<NQValue> valuePtr(convertValue.AsNQValue());

        NQListValue * pEnvVars = valuePtr.get()->value.listVal;
        unsigned int numVars = pEnvVars->GetNumberOfElements(NQCALLEDFROM);
        for (unsigned int ix = 0; ix < numVars; ix++) {
            environmentVariables.AddElement(
                pEnvVars->GetElement(ix, NQCALLEDFROM)->value.stringVal,
                NQCALLEDFROM);
        }
    }

    ((NQExtWrapper *) m_handle)->StartBackgroundProcess(
        strExecutable,
        strParameters,
        NQ_VARIANT_BOOL_TO_BOOL(boolEncryptInLogFile),
        pWorkingDirectory,
        pEnvironmentVariables,
        NQCALLEDFROM);

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::StartBackgroundProcess", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  GetAgentVersion
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQExtWrapper::GetAgentVersion(
    VARIANT * strAgentVersion)
{
    NQ_COMWRAPPER_PROLOG("CNQExtWrapper::GetAgentVersion");

    if (NULL != strAgentVersion) {
        VariantClear(strAgentVersion);

        strAgentVersion->vt = VT_BSTR;
        std::wstring agentVersion = ((NQExtWrapper *) m_handle)->GetAgentVersion(NQCALLEDFROM);

        strAgentVersion->bstrVal = SysAllocString(agentVersion.c_str());

        if (NULL == strAgentVersion->bstrVal) {
            VariantClear(strAgentVersion);
            NQINSUFFICIENT_MEMORY();
        }
    }
    else {
        hr = E_INVALIDARG;
        NQ_COMWRAPPER_ERROR(L"strAgentVersion cannot be NULL", IID_INQExtWrapper);
    }

    NQ_COMWRAPPER_EPILOG("CNQExtWrapper::GetAgentVersion", IID_INQExtWrapper);
}

//-------------------------------------------------------------------------------
//
//  FinalRelease
//
//-------------------------------------------------------------------------------

void 
CNQExtWrapper::FinalRelease()
{
}

