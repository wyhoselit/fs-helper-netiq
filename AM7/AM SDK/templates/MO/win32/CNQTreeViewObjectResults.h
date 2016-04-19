//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

// CNQTreeViewObjectResults.h : Declaration of the CNQTreeViewObjectResults

#ifndef __NQTREEVIEWOBJECTRESULTS_H_
#define __NQTREEVIEWOBJECTRESULTS_H_

#include "resource.h"       // main symbols

/////////////////////////////////////////////////////////////////////////////
// CNQTreeViewObjectResults
class ATL_NO_VTABLE CNQTreeViewObjectResults : 
	public CComObjectRootEx<CComMultiThreadModel>,
	public CComCoClass<CNQTreeViewObjectResults, &CLSID_NQTreeViewObjectResults>,
	public ISupportErrorInfo,
	public IDispatchImpl<INQTreeViewObjectResults, &IID_INQTreeViewObjectResults, &LIBID_NQMOSDKLib>
{
public:
	CNQTreeViewObjectResults()
	{
        m_handle = NULL;
        m_bOwnsHandle = false;
	}

DECLARE_REGISTRY_RESOURCEID(IDR_NQTREEVIEWOBJECTRESULTS)

DECLARE_PROTECT_FINAL_CONSTRUCT()

BEGIN_COM_MAP(CNQTreeViewObjectResults)
	COM_INTERFACE_ENTRY(INQTreeViewObjectResults)
	COM_INTERFACE_ENTRY(IDispatch)
	COM_INTERFACE_ENTRY(ISupportErrorInfo)
END_COM_MAP()

void    FinalRelease();

// ISupportsErrorInfo
	STDMETHOD(InterfaceSupportsErrorInfo)(REFIID riid);

// INQTreeViewObjectResults
public:
	STDMETHOD(SetOwnsHandle)(/*[in]*/ VARIANT_BOOL boolOwnsHandle);
	STDMETHOD(SetDatastreamProperties)(/*[in]*/ BSTR strDatastreamName, /*[in]*/ BSTR strLegendInstance, /*[in]*/ VARIANT varValue, /*[in]*/ VARIANT_BOOL boolBaselineEstablished, /*[in]*/ BSTR strEventCode, /*[in]*/ VARIANT varEventMsgArguments);
	STDMETHOD(GetEventProperties)(/*[out]*/ VARIANT * strEventCode, /*[out]*/ VARIANT * varEventMsgArguments);
	STDMETHOD(SetEventProperties)(/*[in]*/ BSTR strEventCode, /*[in]*/ VARIANT varEventMsgArguments);
	STDMETHOD(get_Handle)(/*[out, retval]*/ long *pVal);
	STDMETHOD(put_Handle)(/*[in]*/ long newVal);
	STDMETHOD(GetDynamicObjectResults)(/*[in]*/ int intPos, /*[out, retval]*/ INQTreeViewObjectResults ** objDynamicObjectResults);
	STDMETHOD(GetNumberOfDynamicObjectResults)(/*[out, retval]*/ VARIANT * intNumberOfDynamicObjectResults);
	STDMETHOD(AddDynamicObjectResults)(/*[in]*/ BSTR strDynamicObjectName, /*[in]*/ IDispatch * objDynamicObjectResults);
	STDMETHOD(GetDatastreamPropertyName)(/*[in]*/ BSTR strDatastreamName, /*[in]*/ int intPropertyIndex, /*[out, retval]*/ VARIANT * strPropertyName);
	STDMETHOD(GetNumberOfDatastreamProperties)(/*[in]*/ BSTR strDatastreamName, /*[out, retval]*/ VARIANT * intNumberOfProperties);
	STDMETHOD(GetDatastreamName)(/*[in]*/ int intIndex, /*[out, retval]*/ VARIANT * strDatastreamName);
	STDMETHOD(GetNumberOfDatastreams)(/*[out, retval]*/ VARIANT * intNumberOfDatastreams);
	STDMETHOD(SetDatastreamToUndefined)(/*[in]*/ BSTR strDatastreamName);
	STDMETHOD(GetDatastreamProperty)(/*[in]*/ BSTR strDatastreamName, /*[in]*/ BSTR strPropertyName, /*[out, retval]*/ VARIANT * varPropertyValue);
	STDMETHOD(SetDatastreamProperty)(/*[in]*/ BSTR strDatastreamName, /*[in]*/ BSTR strPropertyName, /*[in]*/ VARIANT varPropertyValue);
	STDMETHOD(GetPropertyName)(/*[in]*/ int intIndex, /*[out, retval]*/ VARIANT * strPropertyName);
	STDMETHOD(GetNumberOfProperties)(/*[out, retval]*/ VARIANT * intNumberOfProperties);
	STDMETHOD(GetProperty)(/*[in]*/ BSTR strPropertyName, /*[out, retval]*/ VARIANT * varPropertyValue);
	STDMETHOD(SetProperty)(/*[in]*/ BSTR strPropertyName, /*[in]*/ VARIANT varPropertyValue);

private:
    void *
    GetInternalHandle();

    void * m_handle;
    bool   m_bOwnsHandle;
};

#endif //__NQTREEVIEWOBJECTRESULTS_H_
