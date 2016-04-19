//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

// CNQAMEnvironment.h : Declaration of the CNQAMEnvironment

#ifndef __NQAMENVIRONMENT_H_
#define __NQAMENVIRONMENT_H_

#include "resource.h"       // main symbols

/////////////////////////////////////////////////////////////////////////////
// CNQAMEnvironment
class ATL_NO_VTABLE CNQAMEnvironment : 
	public CComObjectRootEx<CComMultiThreadModel>,
	public CComCoClass<CNQAMEnvironment, &CLSID_NQAMEnvironment>,
	public ISupportErrorInfo,
	public IDispatchImpl<INQAMEnvironment, &IID_INQAMEnvironment, &LIBID_NQMOSDKLib>
{
public:
	CNQAMEnvironment()
	{
        m_handle = NULL;
	}

DECLARE_REGISTRY_RESOURCEID(IDR_NQAMENVIRONMENT)

DECLARE_PROTECT_FINAL_CONSTRUCT()

BEGIN_COM_MAP(CNQAMEnvironment)
	COM_INTERFACE_ENTRY(INQAMEnvironment)
	COM_INTERFACE_ENTRY(IDispatch)
	COM_INTERFACE_ENTRY(ISupportErrorInfo)
END_COM_MAP()

void    FinalRelease();

// ISupportsErrorInfo
	STDMETHOD(InterfaceSupportsErrorInfo)(REFIID riid);

// INQAMEnvironment
public:
	STDMETHOD(get_AgentVersion)(/*[out, retval]*/ BSTR *pVal);
	STDMETHOD(put_AgentVersion)(/*[in]*/ BSTR newVal);
	STDMETHOD(SetLogFile)(/*[in]*/ BSTR strLogFileName);
	STDMETHOD(GetMCIsActionRunning)(/*[in]*/ BSTR strActionName, /*[out, retval]*/ VARIANT * boolRunning);
	STDMETHOD(SetMCIsActionRunning)(/*[in]*/ BSTR strActionName, /*[in]*/ VARIANT_BOOL boolRunning);
	STDMETHOD(GetIsActionAllowed)(/*[in]*/ long longActionType, /*[in]*/ long longHoursBetweenActions, /*[out, retval]*/ VARIANT * boolAllowed);
	STDMETHOD(SetIsActionAllowed)(/*[in]*/ long longActionType, /*[in]*/ long longHoursBetweenActions, /*[in]*/ VARIANT_BOOL boolAllowed);
	STDMETHOD(GetIsMCAction)(/*[out, retval]*/ VARIANT * boolMCAction);
	STDMETHOD(SetIsMCAction)(/*[in]*/ VARIANT_BOOL boolMCAction);
	STDMETHOD(GetMCVersion)(/*[in]*/ BSTR strWhichDll, /*[in]*/ VARIANT_BOOL boolFullpath, /*[out]*/ VARIANT * strVersion);
	STDMETHOD(SetMCVersion)(/*[in]*/ BSTR strWhichDll, /*[in]*/ VARIANT_BOOL boolFullpath, /*[in]*/ BSTR strVersion);
	STDMETHOD(GetMOID)(/*[in]*/ BSTR strProgramID, /*[in]*/ BSTR strVersion, /*[out]*/ VARIANT * strMOID);
	STDMETHOD(SetMOID)(/*[in]*/ BSTR strProgramID, /*[in]*/ BSTR strVersion, /*[in]*/ BSTR strMOID);
	STDMETHOD(GetSecurityContext)(/*[in]*/ BSTR strLabel, /*[in]*/ BSTR strSublabel, /*[out]*/ VARIANT * strValue1, /*[out]*/ VARIANT * strValue2, /*[out]*/ VARIANT * strValue3, /*[out]*/ VARIANT * boolEncrypted);
	STDMETHOD(SetSecurityContext)(/*[in]*/ BSTR strLabel, /*[in]*/ BSTR strSublabel, /*[in]*/ BSTR strValue1, /*[in]*/ BSTR strValue2, /*[in]*/ BSTR strValue3, /*[in]*/ VARIANT_BOOL boolEncryptValues);
	STDMETHOD(get_IterationCount)(/*[out, retval]*/ long *pVal);
	STDMETHOD(put_IterationCount)(/*[in]*/ long newVal);
	STDMETHOD(get_ScriptInterval)(/*[out, retval]*/ long *pVal);
	STDMETHOD(put_ScriptInterval)(/*[in]*/ long newVal);
	STDMETHOD(get_MachineName)(/*[out, retval]*/ BSTR *pVal);
	STDMETHOD(put_MachineName)(/*[in]*/ BSTR newVal);
	STDMETHOD(get_JobID)(/*[out, retval]*/ long *pVal);
	STDMETHOD(put_JobID)(/*[in]*/ long newVal);

    void
    SetHandle(void * handle);

private:
    void *        m_handle;
};

#endif //__NQAMENVIRONMENT_H_
