//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

// CNQOctetStringValue.h : Declaration of the CNQOctetStringValue

#ifndef __NQOCTETSTRINGVALUE_H_
#define __NQOCTETSTRINGVALUE_H_

#include "resource.h"       // main symbols

/////////////////////////////////////////////////////////////////////////////
// CNQOctetStringValue
class ATL_NO_VTABLE CNQOctetStringValue : 
	public CComObjectRootEx<CComMultiThreadModel>,
	public CComCoClass<CNQOctetStringValue, &CLSID_NQOctetStringValue>,
	public ISupportErrorInfo,
	public IDispatchImpl<INQOctetStringValue, &IID_INQOctetStringValue, &LIBID_NQMOSDKLib>
{
public:
	CNQOctetStringValue()
	{
        m_handle = NULL;
	}

DECLARE_REGISTRY_RESOURCEID(IDR_NQOCTETSTRINGVALUE)

DECLARE_PROTECT_FINAL_CONSTRUCT()

BEGIN_COM_MAP(CNQOctetStringValue)
	COM_INTERFACE_ENTRY(INQOctetStringValue)
	COM_INTERFACE_ENTRY(IDispatch)
	COM_INTERFACE_ENTRY(ISupportErrorInfo)
END_COM_MAP()

void    FinalRelease();

// ISupportsErrorInfo
	STDMETHOD(InterfaceSupportsErrorInfo)(REFIID riid);

// INQOctetStringValue
public:
	STDMETHOD(GetOctets)(/*[out, retval]*/ VARIANT * varOctets);
	STDMETHOD(AsString)(/*[out, retval]*/ VARIANT * strOctets);
	STDMETHOD(SetValue)(/*[in]*/ VARIANT varOctets);

private:
    void * m_handle;
};

#endif //__NQOCTETSTRINGVALUE_H_
