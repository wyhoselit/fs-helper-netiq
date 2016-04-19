// CNQCounter64Value.h : Declaration of the CNQCounter64Value

#ifndef __NQCOUNTER64VALUE_H_
#define __NQCOUNTER64VALUE_H_

#include "resource.h"       // main symbols

/////////////////////////////////////////////////////////////////////////////
// CNQCounter64Value
class ATL_NO_VTABLE CNQCounter64Value : 
	public CComObjectRootEx<CComMultiThreadModel>,
	public CComCoClass<CNQCounter64Value, &CLSID_NQCounter64Value>,
	public ISupportErrorInfo,
	public IDispatchImpl<INQCounter64Value, &IID_INQCounter64Value, &LIBID_NQMOSDKLib>
{
public:
	CNQCounter64Value()
	{
	}

DECLARE_REGISTRY_RESOURCEID(IDR_NQCOUNTER64VALUE)

DECLARE_PROTECT_FINAL_CONSTRUCT()

BEGIN_COM_MAP(CNQCounter64Value)
	COM_INTERFACE_ENTRY(INQCounter64Value)
	COM_INTERFACE_ENTRY(IDispatch)
	COM_INTERFACE_ENTRY(ISupportErrorInfo)
END_COM_MAP()

void InternalSetValue(unsigned __int64 value);

// ISupportsErrorInfo
	STDMETHOD(InterfaceSupportsErrorInfo)(REFIID riid);

// INQCounter64Value
public:
	STDMETHOD(Add)(/*[in]*/ INQCounter64Value * objCounter64Value);
	STDMETHOD(GreaterThan)(/*[in]*/ INQCounter64Value * objOther, /*[out, retval]*/ VARIANT * boolGreaterThan);
	STDMETHOD(LessThan)(/*[in]*/ INQCounter64Value * objOther, /*[out, retval]*/ VARIANT * boolLessThan);
	STDMETHOD(Equals)(/*[in]*/ INQCounter64Value * objOther, /*[out, retval]*/ VARIANT * boolEquals);
	STDMETHOD(Subtract)(/*[in]*/ INQCounter64Value * objCounter64Value);
	STDMETHOD(SetValue)(/*[in]*/ long longHighOrderWord, /*[in]*/ long longLowOrderWord);
	STDMETHOD(SetValueFromString)(/*[in]*/ BSTR strValue);
	STDMETHOD(AsDouble)(/*[out, retval]*/ VARIANT * dblValue);
	STDMETHOD(GetLowOrderWord)(/*[out, retval]*/ VARIANT * longLowOrderWord);
	STDMETHOD(GetHighOrderWord)(/*[out, retval]*/ VARIANT * longHighOrderWord);
	STDMETHOD(AsString)(/*[out, retval]*/ VARIANT * strValue);

private:
    unsigned __int64 m_value;
};

#endif //__NQCOUNTER64VALUE_H_
