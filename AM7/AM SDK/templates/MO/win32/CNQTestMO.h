//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

// CNQTestMO.h : Declaration of the CNQTestMO

#ifndef __NQTESTMO_H_
#define __NQTESTMO_H_

#include "resource.h"       // main symbols
#include "INQBaseMOImpl.h"
#include "..\common\TestMO.h"

/////////////////////////////////////////////////////////////////////////////
// CNQTestMO
class ATL_NO_VTABLE CNQTestMO : 
	public CComObjectRootEx<CComMultiThreadModel>,
	public CComCoClass<CNQTestMO, &CLSID_NQTestMO>,
	public INQBaseMOImpl<INQTestMO, &LIBID_NQMOSDKLib, INQTestMO>
{
public:
	CNQTestMO()
	{
	}

DECLARE_REGISTRY_RESOURCEID(IDR_NQTESTMO)

DECLARE_PROTECT_FINAL_CONSTRUCT()

BEGIN_COM_MAP(CNQTestMO)
	COM_INTERFACE_ENTRY(INQTestMO)
	COM_INTERFACE_ENTRY(IDispatch)
	COM_INTERFACE_ENTRY(ISupportErrorInfo)
	COM_INTERFACE_ENTRY(INQBaseMO)
END_COM_MAP()

// INQTestMO
public:
	STDMETHOD(GetMOVersion)(/*[out, retval]*/ VARIANT * strMOVersion);
    // TODO - Insert Custom Methods Here

protected:
    virtual
    void *
    CreateObjectForHandle()
    {
        return (void *) new TestMO();
    }

    virtual
    void
    IssueError(
        const wchar_t * errorDescription,
        const IID &     iid);

    STDMETHOD(IssueComError)(BSTR description, REFIID riid);

};

#endif //__NQTESTMO_H_
