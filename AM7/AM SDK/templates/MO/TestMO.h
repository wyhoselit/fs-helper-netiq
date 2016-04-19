//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef TestMO_H_INCLUDED
#define TestMO_H_INCLUDED

#include "NQAMSDK.h"

class TestMO : public NQBaseMO
{
public:
    TestMO();
    virtual ~TestMO();

    const STD_WSTRING
    GetMOVersion(
        const char * fromFile = NULL,
        int          fromLine = 0) const;

    // TODO - Insert Custom Methods Here

private:
    //
    // These two functions are intentionally declared private and
    // are not implemented.
    //
    TestMO(const TestMO &);
    TestMO & operator=(const TestMO &);
};

#endif

