//------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//------------------------------------------------------------------------------

#ifdef __cplusplus
extern "C" {
#endif
#include "EXTERN.h"
#include "perl.h"
#ifdef __cplusplus
}
#endif

#include "PException.h"

#if !defined(HPUX)
typedef unsigned int  uint;
#endif
typedef unsigned long ulong;


/* The following macros define the standard prolog and epilogs that should
 * be used in all top-level calls.  These macros set the Perl interpreter
 * context, and wrap the main code of each function in a try/catch, and
 * handle the conversion of C++ exceptions to Perl exceptions.  They also
 * ensure that all mortal SVs are freed before the function returns or an
 * exception is thrown.
 *
 * The _SV macros are for functions that return an SV *.  The prolog macro
 * declares the SV * to be returned as svResult, and initializes it to undef.
 *
 * The _AV macros are for functions that return an AV *.  The prolog macro
 * declares the AV * to be returned as avResult, and initializes it to an
 * empty array.
 *
 * The _HV macros are for functions that return an HV *.  The prolog macro
 * declares the HV * to be returned as hvResult, and initializes it to an
 * empty hash.
 */

#define WRAPPER_PROLOG_SV_NO_CALLSTACK(methodName)                          \
            SetPerlContext();                                               \
            PerlInterpreter * my_perl = (PerlInterpreter *) Perl_get_context();\
            SV * svResult = & PL_sv_undef;                                  \
            SAVETMPS;                                                       \
            try {

#define WRAPPER_PROLOG_SV(methodName)                                       \
            SetPerlContext();                                               \
            PerlInterpreter * my_perl = (PerlInterpreter *) Perl_get_context();\
            SV * svResult = & PL_sv_undef;                                  \
            SAVETMPS;                                                       \
            try {                                                           \
                NQCALLSTACK(methodName);

#define WRAPPER_PROLOG_AV(methodName)                                       \
            SetPerlContext();                                               \
            PerlInterpreter * my_perl = (PerlInterpreter *) Perl_get_context();\
            AV * avResult = newAV();                                        \
            SAVETMPS;                                                       \
            try {                                                           \
                NQCALLSTACK(methodName);

#define WRAPPER_PROLOG_HV(methodName)                                       \
            SetPerlContext();                                               \
            PerlInterpreter * my_perl = (PerlInterpreter *) Perl_get_context();\
            HV * hvResult = newHV();                                        \
            SAVETMPS;                                                       \
            try {                                                           \
                NQCALLSTACK(methodName);

#define EXCEPTION_CATCHER                                                   \
            }                                                               \
            catch (NQInsufficientMemory & exception) {                      \
                FREETMPS;                                                   \
                _Exception_Throw(_Exception_new(& exception,                \
                                       (char *) "InsufficientMemory"));     \
            }                                                               \
            catch (NQInvalidArgument & exception) {                         \
                FREETMPS;                                                   \
                _Exception_Throw(_Exception_new(& exception,                \
                                       (char *) "InvalidArgument"));        \
            }                                                               \
            catch (NQAssertionFailed & exception) {                         \
                FREETMPS;                                                   \
                _Exception_Throw(_Exception_new(& exception,                \
                                       (char *) "AssertionFailed"));        \
            }                                                               \
            catch (NQInternalError & exception) {                           \
                FREETMPS;                                                   \
                _Exception_Throw(_Exception_new(& exception,                \
                                       (char *) "InteralError"));           \
            }                                                               \
            catch (NQRuntimeError & exception) {                            \
                FREETMPS;                                                   \
                _Exception_Throw(_Exception_new(& exception,                \
                                       (char *) "RuntimeError"));           \
            }                                                               \
            catch (...) {                                                   \
                FREETMPS;                                                   \
                NQInternalError exception("Unknown exception");             \
                _Exception_Throw(_Exception_new(& exception,                \
                                       (char *) "InternalError"));          \
            }                                                               \
            FREETMPS;

#define WRAPPER_EPILOG_SV                                                   \
            EXCEPTION_CATCHER                                               \
            ReleasePerlContext();                                           \
            return svResult;

#define WRAPPER_EPILOG_AV                                                   \
            EXCEPTION_CATCHER                                               \
            ReleasePerlContext();                                           \
            return avResult;

#define WRAPPER_EPILOG_HV                                                   \
            EXCEPTION_CATCHER                                               \
            ReleasePerlContext();                                           \
            return hvResult;

