//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef NQPortableFunctions_H_INCLUDED
#define NQPortableFunctions_H_INCLUDED

#include <stdarg.h>

#if ! defined(WIN32)
#include <wchar.h>
#include <stdio.h>
#endif

#include <ctype.h>
#include <time.h>
#include "NQPortableTypes.h"

#if ! defined(WIN32)
#include "NQFunctionAliases.h"
#endif

//-------------------------------------------------------------------------------
//
// The signature, and sometimes the behavior, of the functions defined here
// are different on Windows and various UNIX platforms.  The following
// functions provide a thin layer over those functions that provides a
// consistent interface, no matter the operating system, both in terms of
// signature and behavior.
//
//-------------------------------------------------------------------------------

#if defined(_UNICODE)

//-------------------------------------------------------------------------------
//
// The various STPRINT functions below all check to make sure that the formatted
// string will safely fit within the provided buffer and will not overflow the
// buffer.  If the formatted string is too large to fit in the buffer, these
// functions return -1.
//
//-------------------------------------------------------------------------------

#define STPRINTF            SWPRINTF
#define STPRINTF_ARGLIST    SWPRINTF_ARGLIST
#define VSTPRINTF           VSWPRINTF
#define VSTPRINTF_ARGLIST   VSWPRINTF_ARGLIST

int SWPRINTF(
    wchar_t *       target, 
    size_t          targetSize,
    const wchar_t * format,
    ...);

int SWPRINTF_ARGLIST(
    wchar_t *       target, 
    size_t          targetSize,
    const wchar_t * format,
    va_list         arglist);

int VSWPRINTF(
    wchar_t *       target,
    size_t          targetSize,
    const wchar_t * format,
    ...);

int VSWPRINTF_ARGLIST(
    wchar_t *       target,
    size_t          targetSize,
    const wchar_t * format,
    va_list         arglist);

int VWPRINTF(
    const wchar_t * format,
    va_list         arglist);

int VFWPRINTF(
    FILE *          stream,
    const wchar_t * format,
    va_list         arglist);

//-------------------------------------------------------------------------------
//
// Unicode equivalent of atoi and atol.
//
//-------------------------------------------------------------------------------

int WTOI(
    const wchar_t * string);

long WTOL(
    const wchar_t * string);

#else

//-------------------------------------------------------------------------------
//
// The various STPRINT functions below all check to make sure that the formatted
// string will safely fit within the provided buffer and will not overflow the
// buffer.  If the formatted string is too large to fit in the buffer, these
// functions return -1.
//
//-------------------------------------------------------------------------------

#define STPRINTF            SPRINTF
#define STPRINTF_ARGLIST    SPRINTF_ARGLIST
#define VSTPRINTF           VSNPRINTF
#define VSTPRINTF_ARGLIST   VSNPRINTF_ARGLIST

int SPRINTF(
    char *        target, 
    size_t        targetSize,
    const char *  format,
    ...);

int SPRINTF_ARGLIST(
    char *       target, 
    size_t       targetSize,
    const char * format,
    va_list      arglist);
#endif // defined(_UNICODE)

int VSNPRINTF(
    char *          target,
    size_t          targetSize,
    const char *    format,
    ...);

int VSNPRINTF_ARGLIST(
    char *          target,
    size_t          targetSize,
    const char *    format,
    va_list         arglist);

//-------------------------------------------------------------------------------
//
// This function returns the time as a formatted string.  It is thread-safe.
//
//-------------------------------------------------------------------------------

char * CTIME_R(
    const time_t *  clock,
    char *          target,
    int             targetSize);

//-------------------------------------------------------------------------------
//
// Safe, portable way of getting the current thread's id.
//
//-------------------------------------------------------------------------------

unsigned int NQCurrentThreadId();

//-------------------------------------------------------------------------------
//
// Portable sleep function - specified in seconds.
//
//-------------------------------------------------------------------------------

void NQSleep(unsigned int);

#endif /* NQPortableFunctions_H_INCLUDED */
