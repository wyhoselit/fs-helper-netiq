//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#include "SampleMO.h"

#include <memory>
#include <stdio.h>
#include "NQPortableFunctions.h"
#include "NQPortableTypes.h"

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

    // Set the _eventCode property

    results.SetProperty(
        _T("_eventCode"),
        NQValue::NewValue(EVENT_CODE_HELLO_WORLD),
        NQCALLEDFROM);

    // Get the value of the UserName parameter

    const NQValue & userNameParameter = 
        GetKsParameterProperty(
            _T("UserName"),
            _T("_value"),
            NQCALLEDFROM);

    // Initialize a list value

    STD_AUTO_PTR<NQListValue> msgArgsPtr(NQListValue::NewValue());
        
    if (NULL == msgArgsPtr.get()) {
        NQINSUFFICIENT_MEMORY();
    }
        
    NQListValue * msgArgs = msgArgsPtr.get();

    // Add the name of the user to the list

    msgArgs->AddElement(
        NQValue::NewValue(userNameParameter.AsString()),
        NQCALLEDFROM);

    // Set the _eventMsgArguments property

    results.SetProperty(
        _T("_eventMsgArguments"),
        msgArgs,
        NQCALLEDFROM);

    // results object now owns msgArgs

    msgArgsPtr.release();

    NQTRACE(
        GetAMEnvironment().GetDebugUtilities(),
        2,
        SetData(_T("<== SampleMO::HelloWorld")));
}




