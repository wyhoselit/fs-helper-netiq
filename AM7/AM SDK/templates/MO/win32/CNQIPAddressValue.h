//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

// CNQIPAddressValue.h : Declaration of the CNQIPAddressValue

#ifndef __NQIPADDRESSVALUE_H_
#define __NQIPADDRESSVALUE_H_

#include "resource.h"       // main symbols

/////////////////////////////////////////////////////////////////////////////
// CNQIPAddressValue
class ATL_NO_VTABLE CNQIPAddressValue : 
	public CComObjectRootEx<CComMultiThreadModel>,
	public CComCoClass<CNQIPAddressValue, &CLSID_NQIPAddressValue>,
	public ISupportErrorInfo,
	public IDispatchImpl<INQIPAddressValue, &IID_INQIPAddressValue, &LIBID_NQMOSDKLib>
{
public:
	CNQIPAddressValue()
	{
        m_handle = NULL;
	}

DECLARE_REGISTRY_RESOURCEID(IDR_NQIPADDRESSVALUE)

DECLARE_PROTECT_FINAL_CONSTRUCT()

BEGIN_COM_MAP(CNQIPAddressValue)
	COM_INTERFACE_ENTRY(INQIPAddressValue)
	COM_INTERFACE_ENTRY(IDispatch)
	COM_INTERFACE_ENTRY(ISupportErrorInfo)
END_COM_MAP()

void    FinalRelease();

// ISupportsErrorInfo
	STDMETHOD(InterfaceSupportsErrorInfo)(REFIID riid);

// INQIPAddressValue
public:
	STDMETHOD(AsLong)(/*[out, retval]*/ VARIANT * longIPAddress);
	STDMETHOD(AsString)(/*[out, retval]*/ VARIANT * strIPAddress);
	STDMETHOD(SetValue)(/*[in]*/ VARIANT varIPAddress);

private:
    void * m_handle;
};

#endif //__NQIPADDRESSVALUE_H_
