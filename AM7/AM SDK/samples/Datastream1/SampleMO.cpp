//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#include "SampleMO.h"
#include <stdlib.h>
#include <stdio.h>
#include <time.h>

//-------------------------------------------------------------------------------
//
//  Constants
//
//-------------------------------------------------------------------------------

//-------------------------------------------------------------------------------
//
//  Constructor
//
//-------------------------------------------------------------------------------
SampleMO::SampleMO() 
{
    NQCALLSTACK("SampleMO::SampleMO");

    // Seed the random number generator

    time_t currentTime;
    srand( (unsigned)time( &currentTime ) );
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
SampleMO::GetRandomNumber(
    NQTreeViewObjectResults & results,
    const char *              fromFile,
    int                       fromLine)
{
    NQCALLSTACKEX("SampleMO::GetRandomNumber", fromFile, fromLine);

    NQTRACE(
        GetAMEnvironment().GetDebugUtilities(),
        2,
        SetData(_T("==> SampleMO::GetRandomNumber")));

    int randomNumber = 1 + (rand() % 10);

    results.SetDatastreamProperties(
        _T("RandomNumber"),
        GetCurrentTreeViewObjectLeafName(NQCALLEDFROM).c_str(),
        NQValue::NewValue(randomNumber));

    NQTRACE(
        GetAMEnvironment().GetDebugUtilities(),
        2,
        SetData(_T("<== SampleMO::GetRandomNumber")));
}




