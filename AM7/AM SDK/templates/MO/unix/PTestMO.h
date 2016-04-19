//------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//------------------------------------------------------------------------------

#ifndef XS
#include "../common/TestMO.h"
#endif

#ifdef __cplusplus
extern "C" {
#endif

    extern SV * 
    _TestMO_new(
        SV * svTestMode);

    extern SV * 
    _TestMO_delete(
        SV * svTestMO);

    extern SV *
    _TestMO_GetMOVersion(
        SV * svTestMO);

    
    // TODO - Insert Custom Methods Here
    

#ifdef __cplusplus
}
#endif

