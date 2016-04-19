//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#include "SampleMO.h"

//-------------------------------------------------------------------------------
//
//  Constants
//
//-------------------------------------------------------------------------------
static const _TCHAR * EVENT_CODE_HELLO_WORLD = _T("EVENT_CODE_HELLO_WORLD");

//-------------------------------------------------------------------------------
//
//  Constructor
//
//-------------------------------------------------------------------------------
SampleMO::SampleMO() 
{
    NQCALLSTACK("SampleMO::SampleMO");
}


//-------------------------------------------------------------------------------
//
//  Destructor
//
//-------------------------------------------------------------------------------
SampleMO::~SampleMO()
{
    NQCALLSTACK("SampleMO::~SampleMO");
}


//-------------------------------------------------------------------------------
//
//  SampleMO::GetMOVersion
//
//-------------------------------------------------------------------------------
const STD_WSTRING
SampleMO::GetMOVersion(
    const char * fromFile,
    int          fromLine) const
{
    NQCALLSTACKEX("SampleMO::GetMOVersion", fromFile, fromLine);

    return _T("1.0.0.0");
}

// TODO - Insert Custom Methods Here

void 
SampleMO::HelloWorld(
    NQTreeViewObjectResults & results,
    const char *              fromFile,
    int                       fromLine)
{
    NQCALLSTACKEX("SampleMO::HelloWorld", fromFile, fromLine);

    NQTRACE(
        GetAMEnvironment().GetDebugUtilities(),
        2,
        SetData(_T("==> SampleMO::HelloWorld")));

    results.SetProperty(
        _T("_eventCode"),
        NQValue::NewValue(EVENT_CODE_HELLO_WORLD),
        NQCALLEDFROM);

    NQTRACE(
        GetAMEnvironment().GetDebugUtilities(),
        2,
        SetData(_T("<== SampleMO::HelloWorld")));
}




