//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef nqassert_H_INCLUDED
#define nqassert_H_INCLUDED

#ifndef AM_SDK_CALL
#define AM_SDK_CALL
#endif

#if defined(__cplusplus)
extern "C" {
#endif

//-------------------------------------------------------------------------------
//
// This function is called from myassert.c when an assert fires.
//
//-------------------------------------------------------------------------------

void
nqassert(
    const char * fileName,
    int          lineNumber,
    const char * expression,
    char *       assertData,
    time_t       currentTime);

void
nqlog(
    const char * fileName,
    int          lineNumber,
    void *       debugUtilsHandle,
    char *       logData);

#if defined(__cplusplus)
}
#endif

#endif /* nqassert_H_INCLUDED */
