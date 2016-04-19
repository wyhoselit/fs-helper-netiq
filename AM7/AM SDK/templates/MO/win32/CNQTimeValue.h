//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

// CNQTimeValue.h : Declaration of the CNQTimeValue

#ifndef __NQTIMEVALUE_H_
#define __NQTIMEVALUE_H_

#include "resource.h"       // main symbols

/////////////////////////////////////////////////////////////////////////////
// CNQTimeValue
class ATL_NO_VTABLE CNQTimeValue : 
	public CComObjectRootEx<CComMultiThreadModel>,
	public CComCoClass<CNQTimeValue, &CLSID_NQTimeValue>,
	public ISupportErrorInfo,
	public IDispatchImpl<INQTimeValue, &IID_INQTimeValue, &LIBID_NQMOSDKLib>
{
public:
	CNQTimeValue()
	{
        m_handle = NULL;
	}

DECLARE_REGISTRY_RESOURCEID(IDR_NQTIMEVALUE)

DECLARE_PROTECT_FINAL_CONSTRUCT()

BEGIN_COM_MAP(CNQTimeValue)
	COM_INTERFACE_ENTRY(INQTimeValue)
	COM_INTERFACE_ENTRY(IDispatch)
	COM_INTERFACE_ENTRY(ISupportErrorInfo)
END_COM_MAP()

void    FinalRelease();

// ISupportsErrorInfo
	STDMETHOD(InterfaceSupportsErrorInfo)(REFIID riid);

// INQTimeValue
public:
	STDMETHOD(GetHourMinSec)(/*[out]*/ VARIANT * longHour, /*[out]*/ VARIANT * longMin, /*[out]*/ VARIANT * longSec);
	STDMETHOD(AsString)(/*[out, retval]*/ VARIANT * strTime);
	STDMETHOD(SetValue)(/*[in]*/ int intHours, /*[in]*/ int intMinutes, /*[in]*/ int intSeconds);

private:
    void * m_handle;
};

#endif //__NQTIMEVALUE_H_
