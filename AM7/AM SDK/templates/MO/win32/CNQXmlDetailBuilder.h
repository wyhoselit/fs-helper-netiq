//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

// CNQXmlDetailBuilder.h : Declaration of the CNQXmlDetailBuilder

#ifndef __NQXMLDETAILBUILDER_H_
#define __NQXMLDETAILBUILDER_H_

#include "resource.h"       // main symbols

/////////////////////////////////////////////////////////////////////////////
// CNQXmlDetailBuilder
class ATL_NO_VTABLE CNQXmlDetailBuilder : 
	public CComObjectRootEx<CComMultiThreadModel>,
	public CComCoClass<CNQXmlDetailBuilder, &CLSID_NQXmlDetailBuilder>,
	public ISupportErrorInfo,
	public IDispatchImpl<INQXmlDetailBuilder, &IID_INQXmlDetailBuilder, &LIBID_NQMOSDKLib>
{
public:
	CNQXmlDetailBuilder()
	{
        m_handle = NULL;
	}

DECLARE_REGISTRY_RESOURCEID(IDR_NQXMLDETAILBUILDER)

DECLARE_PROTECT_FINAL_CONSTRUCT() 

BEGIN_COM_MAP(CNQXmlDetailBuilder)
	COM_INTERFACE_ENTRY(INQXmlDetailBuilder)
	COM_INTERFACE_ENTRY(IDispatch)
	COM_INTERFACE_ENTRY(ISupportErrorInfo)
END_COM_MAP()

void    FinalRelease();

// ISupportsErrorInfo
	STDMETHOD(InterfaceSupportsErrorInfo)(REFIID riid);

// INQXmlDetailBuilder
public:
	STDMETHOD(GetXmlFileName)(/*[out, retval]*/ VARIANT * strTempFileName);
	STDMETHOD(AsXml)(/*[out, retval]*/ VARIANT * strXmlString);
	STDMETHOD(AddCell)(/*[in]*/ VARIANT varValue, /*[in]*/ BSTR strStyle);
	STDMETHOD(FinishColumn)();
	STDMETHOD(FinishRow)();
	STDMETHOD(StartColumn)();
	STDMETHOD(StartRow)();
	STDMETHOD(AddRowDefinition)(/*[in]*/ BSTR strRowName, /*[in]*/ int intRowType, /*[in]*/ int intMaxLength, /*[in]*/ VARIANT varMaxValue, /*[in]*/ VARIANT varMinValue, /*[in]*/ int intKey, /*[in]*/ int intNumberOfDecimalPlaces);
	STDMETHOD(AddColumnDefinition)(/*[in]*/ BSTR strColumnName, /*[in]*/ int intColumnType, /*[in]*/ int intMaxLength, /*[in]*/ VARIANT varMaxValue, /*[in]*/ VARIANT varMinValue, /*[in]*/ int intKey, /*[in]*/ int intNumberOfDecimalPlaces);
	STDMETHOD(FinishTable)();
	STDMETHOD(StartNewTable)(/*[in]*/ BSTR strTableName, /*[in]*/ BSTR strTableUUID, /*[in]*/ long longTableType, /*[in]*/ BSTR strDescription, /*[in]*/ BSTR strExtendedName);
	STDMETHOD(Initialize)(/*[in]*/ long longDetailTable, /*[in]*/ VARIANT_BOOL boolWriteXmlToFile);

private:
    void * m_handle;
};

#endif //__NQXMLDETAILBUILDER_H_
