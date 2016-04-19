//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

// CNQExtWrapper.h : Declaration of the CNQExtWrapper

#ifndef __NQEXTWRAPPER_H_
#define __NQEXTWRAPPER_H_

#include "resource.h"       // main symbols

/////////////////////////////////////////////////////////////////////////////
// CNQExtWrapper
class ATL_NO_VTABLE CNQExtWrapper : 
	public CComObjectRootEx<CComMultiThreadModel>,
	public CComCoClass<CNQExtWrapper, &CLSID_NQExtWrapper>,
	public ISupportErrorInfo,
	public IDispatchImpl<INQExtWrapper, &IID_INQExtWrapper, &LIBID_NQMOSDKLib>
{
public:
	CNQExtWrapper()
	{
        m_handle = NULL;
	}

DECLARE_REGISTRY_RESOURCEID(IDR_NQEXTWRAPPER)

DECLARE_PROTECT_FINAL_CONSTRUCT()

BEGIN_COM_MAP(CNQExtWrapper)
	COM_INTERFACE_ENTRY(INQExtWrapper)
	COM_INTERFACE_ENTRY(IDispatch)
	COM_INTERFACE_ENTRY(ISupportErrorInfo)
END_COM_MAP()

void    FinalRelease();

// ISupportsErrorInfo
	STDMETHOD(InterfaceSupportsErrorInfo)(REFIID riid);

// INQExtWrapper
public:
	STDMETHOD(CreateEventEx)(/*[in]*/ BSTR strKBID, /*[in]*/ BSTR strMetadataXML, /*[in]*/ long longSeverity, /*[in]*/ BSTR strShortMessage, /*[in]*/ BSTR strActionName, /*[in]*/ BSTR strTreeViewObject, /*[in]*/ double dblValue, /*[in]*/ BSTR strEventDetails, /*[in]*/ BSTR strEventSource, /*[in]*/ long longEventID, /*[in]*/ VARIANT_BOOL boolAreDetailsInFile, /*[in, defaultvalue(-1)]*/ VARIANT_BOOL boolDeleteDetailsFile);
	STDMETHOD(CreateDataEx2)(/*[in]*/ BSTR strKBID, /*[in]*/ BSTR strMetadataXML, /*[in]*/ BSTR strDatastreamID, /*[in]*/ BSTR strLegend, /*[in]*/ BSTR strDynamicLegend, /*[in]*/ BSTR strTreeViewObject, /*[in]*/ double dblValue, /*[in]*/ BSTR strDataDetails, /*[in]*/ VARIANT_BOOL boolAreDetailsInFile, /*[in, defaultvalue("")]*/ BSTR strDynamicTableSchema, /*[in, defaultvalue(-1)]*/ long longLogLimitInDays, /*[in, defaultvalue(-1)]*/ VARIANT_BOOL boolDeleteDetailsFile);
	STDMETHOD(CreateDataEx)(/*[in]*/ BSTR strKBID, /*[in]*/ BSTR strMetadataXML, /*[in]*/ BSTR strDatastreamID, /*[in]*/ BSTR strLegend, /*[in]*/ BSTR strDynamicLegend, /*[in]*/ BSTR strTreeViewObject, /*[in]*/ double dblValue, /*[in]*/ BSTR strDataDetails, /*[in]*/ VARIANT_BOOL boolAreDetailsInFile);
	STDMETHOD(AbortScriptEx)(/*[in]*/ BSTR strKBID, /*[in]*/ BSTR strMetadataXML, /*[in]*/ BSTR strTreeViewObject, /*[in]*/ BSTR strAbortMessage, /*[in]*/ long longSeverity, /*[in]*/ VARIANT_BOOL boolRaiseError);
	STDMETHOD(GetAgentVersion)(/*[out, retval]*/ VARIANT * strAgentVersion);
    STDMETHOD(StartBackgroundProcess)(/*[in]*/ BSTR strExecutableName, /*[in]*/ BSTR strParameters, /*[in]*/ VARIANT_BOOL boolEncryptInLogFile, /*[in]*/ BSTR strWorkingDirectory, /*[in]*/ VARIANT arrEnvironmentVariables);
    STDMETHOD(PerformCommand)(/*[in]*/ BSTR strCommandAndArgs, /*[in]*/ VARIANT_BOOL boolIncludeStderr, /*[in]*/ VARIANT_BOOL boolWriteResultsToFile, /*[in]*/ VARIANT_BOOL boolEncryptInLogFile, /*[in]*/ BSTR strWorkingDirectory, /*[in]*/ VARIANT arrEnvironmentVariables, /*[out, retval]*/ VARIANT * strResults);
	STDMETHOD(CreateProxyEvent)(/*[in]*/ long longSeverity, /*[in]*/ BSTR strShortMessage, /*[in]*/ BSTR strActionName, /*[in]*/ BSTR strTreeViewObject, /*[in]*/ double dblValue, /*[in]*/ BSTR strEventDetails, /*[in]*/ BSTR strEventSource, /*[in]*/ long longEventID, /*[in]*/ VARIANT_BOOL boolAreDetailsInFile, /*[in]*/ VARIANT_BOOL boolDeleteDetailsFile);
	STDMETHOD(MCIsActionRunning)(/*[in]*/ BSTR strActionName, /*[out, retval]*/ VARIANT * boolActionRunning);
	STDMETHOD(IsActionAllowed)(/*[in]*/ long longActionType, /*[in]*/ long longHoursBetweenActions, /*[out]*/ VARIANT * strErrorMessage, /*[out, retval]*/ VARIANT * boolActionAllowed);
	STDMETHOD(IsMCAction)(/*[out, retval]*/ VARIANT * boolAction);
	STDMETHOD(DictionaryRemoveValue)(/*[in]*/ BSTR strName, /*[out, retval]*/ VARIANT * longReturnValue);
	STDMETHOD(DictionaryRetrieveByPattern)(/*[in]*/ BSTR strPattern, /*[out, retval]*/ VARIANT * arrValues);
	STDMETHOD(DictionaryRetrieveAllValues)(/*[out, retval]*/ VARIANT * arrValues);
	STDMETHOD(DictionaryRetrieveValue)(/*[in]*/ BSTR strName, /*[out, retval]*/ VARIANT * strValue);
	STDMETHOD(DictionaryInsertValue)(/*[in]*/ BSTR strName, /*[in]*/ BSTR strValue, /*[out, retval]*/ VARIANT * longReturnValue);
	STDMETHOD(MSLongActions)(/*[in]*/ long longSeverity, /*[in]*/ BSTR strShortMessage, /*[in]*/ BSTR strActionName, /*[in]*/ BSTR strTreeViewObjectName, /*[in]*/ BSTR strDetailedMessageFile, /*[in]*/ VARIANT_BOOL boolDeleteDetailedMessageFile, /*[in]*/ double dblValue);
	STDMETHOD(MSActions)(/*[in]*/ long longSeverity, /*[in]*/ BSTR strShortMessage, /*[in]*/ BSTR strActionName, /*[in]*/ BSTR strTreeViewObjectName, /*[in]*/ BSTR strDetailedMessage, /*[in]*/ double dblValue);
	STDMETHOD(MCVersion)(/*[in]*/ BSTR strWhichDll, /*[in]*/ VARIANT_BOOL boolFullpath, /*[out, retval]*/ VARIANT * strVersion);
	STDMETHOD(NQSleep)(/*[in]*/ long longMillisecondsToSleep, /*[in]*/ VARIANT_BOOL boolNoAbort, /*[out, retval]*/ VARIANT * longReturnValue);
	STDMETHOD(MCGetMOID)(/*[in]*/ BSTR strProgramID, /*[in]*/ BSTR strVersion, /*[out, retval]*/ VARIANT * strMOID);
	STDMETHOD(MCExitCS)();
	STDMETHOD(MCEnterCS)();
	STDMETHOD(MCAbort)(/*[in]*/ BSTR strTreeViewObject, /*[in]*/ BSTR strAbortMessage, /*[in]*/ long longSeverity, /*[in]*/ VARIANT_BOOL boolRaiseEvent, /*[in]*/ VARIANT_BOOL boolRaiseError);
	STDMETHOD(LongDynaDataLog)(/*[in]*/ BSTR strDatastreamID, /*[in]*/ BSTR strLegend, /*[in]*/ double dblValue, /*[in]*/ BSTR strDataDetailsFileName, /*[in]*/ VARIANT_BOOL boolDeleteDetailsFile, /*[in]*/ BSTR strTreeViewObject);
	STDMETHOD(LongDataLog)(/*[in]*/ BSTR strDatastreamID, /*[in]*/ double dblValue, /*[in]*/ BSTR strDataDetailsFileName, /*[in]*/ VARIANT_BOOL boolDeleteDetailsFile);
	STDMETHOD(DynaDataLog)(/*[in]*/ BSTR strDatastreamID, /*[in]*/ BSTR strLegend, /*[in]*/ double dblValue, /*[in]*/ BSTR strDataDetails, /*[in]*/ BSTR strTreeViewObject);
	STDMETHOD(DynaCollectData)(/*[in]*/ BSTR strDatastreamID, /*[in]*/ BSTR strLegend, /*[in]*/ BSTR strDynamicLegend, /*[in]*/ BSTR strTreeViewObject, /*[in]*/ double dblValue, /*[in]*/ BSTR strDataDetails, /*[in]*/ VARIANT_BOOL boolAreDetailsInFile, /*[in]*/ BSTR strDynamicTableSchema, /*[in]*/ long longLogLimitInDays, /*[in]*/ double dblLowWatermark, /*[in]*/ double dblHighWatermark, /*[in]*/ VARIANT_BOOL boolDeleteDetailsFile, /*[in]*/ VARIANT_BOOL boolLogOnHeaderCreate);
	STDMETHOD(DataLog)(/*[in]*/ BSTR strDatastreamID, /*[in]*/ double dblValue, /*[in]*/ BSTR strDataDetails);
	STDMETHOD(DataHeader)(/*[in]*/ BSTR strLegend, /*[in]*/ BSTR strDatastreamID, /*[in]*/ BSTR strTreeViewObject);
	STDMETHOD(Trace)(/*[in]*/ BSTR strTraceData);
	STDMETHOD(GetIterationCount)(/*[out, retval]*/ VARIANT * longIterationCount);
	STDMETHOD(ImportHugeData)(/*[in]*/ BSTR strImportKey, /*[out, retval]*/ VARIANT * varImportValue);
	STDMETHOD(ImportData)(/*[in]*/ BSTR strImportKey, /*[out, retval]*/ VARIANT * strImportValue);
	STDMETHOD(GetTempFileName)(/*[in]*/ BSTR strTempFilePath, /*[in]*/ BSTR strFileNamePrefix, /*[in]*/ long longUniqueID, /*[out, retval]*/ VARIANT * strTempFileName);
	STDMETHOD(GetSecurityContext)(/*[in]*/ BSTR strLabel, /*[in]*/ BSTR strSublabel, /*[out]*/ VARIANT * strValue1, /*[out]*/ VARIANT * strValue2, /*[out]*/ VARIANT * strValue3);
	STDMETHOD(GetScriptInterval)(/*[out, retval]*/ VARIANT * longScriptInterval);
	STDMETHOD(GetMachineName)(/*[out, retval]*/ VARIANT * strMachineName);
	STDMETHOD(GetJobID)(/*[out, retval]*/ VARIANT * longJobID);
	STDMETHOD(ExportHugeData)(/*[in]*/ BSTR strExportKey, /*[in]*/ VARIANT varExportValue);
	STDMETHOD(ExportData)(/*[in]*/ BSTR strExportKey, /*[in]*/ BSTR strExportValue);
	STDMETHOD(CreateEvent)(/*[in]*/ long longSeverity, /*[in]*/ BSTR strShortMessage, /*[in]*/ BSTR strActionName, /*[in]*/ BSTR strTreeViewObject, /*[in]*/ double dblValue, /*[in]*/ BSTR strEventDetails, /*[in]*/ BSTR strEventSource, /*[in]*/ long longEventID, /*[in]*/ VARIANT_BOOL boolAreDetailsInFile, /*[in]*/ VARIANT_BOOL boolDeleteDetailsFile);
	STDMETHOD(CreateData2)(/*[in]*/ BSTR strDatastreamID, /*[in]*/ BSTR strLegend, /*[in]*/ BSTR strDynamicLegend, /*[in]*/ BSTR strTreeViewObject, /*[in]*/ double dblValue, /*[in]*/ BSTR strDataDetails, /*[in]*/ VARIANT_BOOL boolAreDetailsInFile, /*[in]*/ BSTR strDynamicTableSchema, /*[in]*/ long longLogLimitInDays, /*[in]*/ VARIANT_BOOL boolDeleteDetailsFile);
	STDMETHOD(CreateData)(/*[in]*/ BSTR strDatastreamID, /*[in]*/ BSTR strLegend, /*[in]*/ BSTR strDynamicLegend, /*[in]*/ BSTR strTreeViewObject, /*[in]*/ double dblValue, /*[in]*/ BSTR strDataDetails, /*[in]*/ VARIANT_BOOL boolAreDetailsInFile);
	STDMETHOD(AbortScript)(/*[in]*/ BSTR strTreeViewObject, /*[in]*/ BSTR strAbortMessage, /*[in]*/ long longSeverity, /*[in]*/ VARIANT_BOOL boolRaiseError);

    void 
    SetHandle(void * handle);

private:
    void * m_handle;
};

#endif //__NQEXTWRAPPER_H_
