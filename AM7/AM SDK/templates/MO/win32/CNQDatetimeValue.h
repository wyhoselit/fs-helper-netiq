//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

// CNQDatetimeValue.h : Declaration of the CNQDatetimeValue

#ifndef __NQDATETIMEVALUE_H_
#define __NQDATETIMEVALUE_H_

#include "resource.h"       // main symbols

/////////////////////////////////////////////////////////////////////////////
// CNQDatetimeValue
class ATL_NO_VTABLE CNQDatetimeValue : 
	public CComObjectRootEx<CComMultiThreadModel>,
	public CComCoClass<CNQDatetimeValue, &CLSID_NQDatetimeValue>,
	public ISupportErrorInfo,
	public IDispatchImpl<INQDatetimeValue, &IID_INQDatetimeValue, &LIBID_NQMOSDKLib>
{
public:
	CNQDatetimeValue()
	{
        m_handle = NULL;
	}

DECLARE_REGISTRY_RESOURCEID(IDR_NQDATETIMEVALUE)

DECLARE_PROTECT_FINAL_CONSTRUCT()

BEGIN_COM_MAP(CNQDatetimeValue)
	COM_INTERFACE_ENTRY(INQDatetimeValue)
	COM_INTERFACE_ENTRY(IDispatch)
	COM_INTERFACE_ENTRY(ISupportErrorInfo)
END_COM_MAP()

void    FinalRelease();

// ISupportsErrorInfo
	STDMETHOD(InterfaceSupportsErrorInfo)(REFIID riid);

// INQDatetimeValue
public:
	STDMETHOD(GetSecondsSinceEpoch)(/*[out, retval]*/ VARIANT * longSeconds);
	STDMETHOD(AsString)(/*[out, retval]*/ VARIANT * strDatetime);
	STDMETHOD(SetValue)(/*[in]*/ BSTR strDatetime);

private:
    void * m_handle;
};

#endif //__NQDATETIMEVALUE_H_
