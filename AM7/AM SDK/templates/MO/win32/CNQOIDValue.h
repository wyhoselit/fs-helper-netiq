//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

// CNQOIDValue.h : Declaration of the CNQOIDValue

#ifndef __NQOIDVALUE_H_
#define __NQOIDVALUE_H_

#include "resource.h"       // main symbols

/////////////////////////////////////////////////////////////////////////////
// CNQOIDValue
class ATL_NO_VTABLE CNQOIDValue : 
	public CComObjectRootEx<CComMultiThreadModel>,
	public CComCoClass<CNQOIDValue, &CLSID_NQOIDValue>,
	public ISupportErrorInfo,
	public IDispatchImpl<INQOIDValue, &IID_INQOIDValue, &LIBID_NQMOSDKLib>
{
public:
	CNQOIDValue()
	{
        m_handle = NULL;
	}

DECLARE_REGISTRY_RESOURCEID(IDR_NQOIDVALUE)

DECLARE_PROTECT_FINAL_CONSTRUCT()

BEGIN_COM_MAP(CNQOIDValue)
	COM_INTERFACE_ENTRY(INQOIDValue)
	COM_INTERFACE_ENTRY(IDispatch)
	COM_INTERFACE_ENTRY(ISupportErrorInfo)
END_COM_MAP()

void    FinalRelease();

// ISupportsErrorInfo
	STDMETHOD(InterfaceSupportsErrorInfo)(REFIID riid);

// INQOIDValue
public:
	STDMETHOD(GetOID)(/*[out, retval]*/ VARIANT * varOID);
	STDMETHOD(AsString)(/*[out, retval]*/ VARIANT * strOID);
	STDMETHOD(SetValue)(/*[in]*/ VARIANT varOID);

private:
    void * m_handle;
};

#endif //__NQOIDVALUE_H_
