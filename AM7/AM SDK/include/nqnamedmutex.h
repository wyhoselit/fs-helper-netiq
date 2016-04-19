//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef nqnamedmutex_H_INCLUDED
#define nqnamedmutex_H_INCLUDED

#ifndef AM_SDK_CALL
#define AM_SDK_CALL
#endif

#if defined(__cplusplus)
extern "C" {
#endif

//-------------------------------------------------------------------------------
//
// These functions are called from nqcalltree.c.  They get and release an 
// intra-process named mutex.
//
//-------------------------------------------------------------------------------

void * 
nqget_named_mutex(
    const char * name);

void
nqrelease_named_mutex(
    void * mutex_handle);

#if defined(__cplusplus)
}
#endif

#endif /* nqnamedmutex_H_INCLUDED */
