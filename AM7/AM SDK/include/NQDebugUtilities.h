//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef NQDebugUtilities_H_INCLUDED
#define NQDebugUtilities_H_INCLUDED

#ifndef AM_SDK
#define AM_SDK
#endif

#include "NQPortableTypes.h"

#if ! defined(HPUX) && ! defined(LINUX)
#pragma warning(push, 3)
#endif

#include <string>

#if ! defined(HPUX) && ! defined(LINUX)
#pragma warning(pop)
#endif

#include <stdarg.h>

#if ! defined(WIN32)
#include <wchar.h>
#include <stdio.h>
#endif

#include <time.h>
#include "NQPortableTypes.h"
#include "NQExceptions.h"

//-------------------------------------------------------------------------------
//
// Class declarations
//
//-------------------------------------------------------------------------------

class NQDebugUtilBackEnd;
class NQAMEnvironment;

//-------------------------------------------------------------------------------
//
// This class encapsulates utilities for asserts, tracing, and logging.
// The actual work of handling an assert, tracing, or logging is handle by
// an NQDebugUtilBackEnd object.
//
// Several macros are defined to make these utilities easier to use.
//
// Asserts:
//
//   NQASSERT(expr)
//     Throws an NQAssertionFailed exception if "expr" does not evaluate to true.
//   NQASSERT_FALSE()
//     Always throws an NQAssertionFailed exception.
//   NQASSERT_WITHDATA(expr, SETDATAFUNC)
//     Throws an NQAssertionFailed exception if "expr" does not evaluate to true.
//     If "expr" does evaluate to true, this macro also builds a string with a
//     variable length argument list that will be logged along with the assert.
//
//   Example usage:
//
//     NQASSERT(NULL != ptr);
//
//     if (! bSomeCondition) {
//         NQASSERT_FALSE();
//     }
//
//     NQASSERT_WITHDATA(
//         NQ_STRING == value.type,
//         SetData(_T("The data type of %s is not a string - it is a %s"),
//                 parameterName,
//                 value.GetTypeAsString()));
//
// Tracing:
//
//   NQTRACE(object, level, SETDATAFUNC)
//     Writes the string built by the call to the SetData function to the trace
//     file if the current trace level is greater than or equal to "level".
//   NQTRACE_SECTION(object, sectionNumber, SETDATAFUNC)
//     Writes the string built by the call to the SetData function to the trace
//     file if tracing is enabled for the specified section number.
//
//   Examples:
//
//     NQTRACE(debugUtil, 3, SetData(_T("Here is some tracing data")));
//     NQTRACE_SECTION(debugUtil, 5, SetData(_T("Value = %d"), intValue));
//
// Logging:
//
//   No macros are provided for logging.  The example below shows how to
//   invoke the LogInfo function:
//
//     debugUtil.LogInfo(
//         __FILE__,
//         __LINE__,
//         _T("Return code = %u"),
//         returnCode);
//     
//-------------------------------------------------------------------------------

class NQDebugUtilities
{
public:
#if defined(AM_SDK)
    NQDebugUtilities(
        NQDebugUtilBackEnd & backEnd,
        NQAMEnvironment &    amEnvironment);
#else
    NQDebugUtilities(
        NQDebugUtilBackEnd & backEnd);
#endif

    virtual ~NQDebugUtilities();

    //---------------------------------------------------------------------------
    //
    // This function sets the name of the files that will be used for 
    // assert, tracing, and logging data.
    //
    // Parameters:
    // - assertFileName
    //     The name of the file to which assert data should be written.
    // - traceFileName
    //     The name of the file to which tracing data should be written.
    // - logFileName
    //     The name of the file to which logging data should be written.
    // - fromFile
    //     The name of the source code file from which the function was called.
    // - fromLine
    //     The line number within that file.
    //
    // Notes:
    //   For convenience, you may use the NQCALLEDFROM macro for these two
    //   parameters.  The macro expands to "__FILE__, __LINE__".
    //
    //   In the AppManager environment, these properties are ignored and
    //   this data is written to the trace files on Windows and log files
    //   on UNIX.
    //
    //---------------------------------------------------------------------------

    void
    SetProperties(
        const _TCHAR *  outputDirectory,
        const _TCHAR *  assertFileName,
        const _TCHAR *  traceFileName,
        const _TCHAR *  logFileName,
        const char *    fromFile,
        int             fromLine);

    //---------------------------------------------------------------------------
    //
    // This function captures the information associated with a runtime error.
    //
    // Parameters:
    // - runtimeError
    //     An NQRuntimeError object.
    //
    //---------------------------------------------------------------------------

    void
    CaptureRuntimeError(
        const NQRuntimeError & runtimeError) const;

    //---------------------------------------------------------------------------
    //
    // This function is called when an assert is thrown.  It will create an
    // event for the assert and log the assert data.
    //
    // Parameters:
    // - filename
    //     The name of the source code file from which the call to Assert
    //     was made.
    // - lineNumber
    //     The line within that file from which the call was made.
    // - expression
    //     The expression evaluated by the assert.
    //
    //---------------------------------------------------------------------------

    static
    void
    Assert(
        const char *    fileName,
        int             lineNumber,
        const char *    expression);

    //---------------------------------------------------------------------------
    //
    // This function is called when an assert is thrown.  It will create an
    // event for the assert and log the assert data.
    //
    // Parameters:
    // - filename
    //     The name of the source code file from which the call to Assert
    //     was made.
    // - lineNumber
    //     The line within that file from which the call was made.
    // - expression
    //     The expression evaluated by the assert.
    // - assertData
    //     Additional information to be logged with the assert.
    //
    //---------------------------------------------------------------------------

    static
    void
    Assert(
        const char *         fileName,
        int                  lineNumber,
        const char *         expression,
        const STD_WSTRING  & assertData);

    //---------------------------------------------------------------------------
    //
    // This function build a string from a variable length argument list.
    // The macros for NQASSERT_WITHDATA, NQTRACE, and NQTRACE_SECTION call this
    // function if an assertion fails or if tracing is enabled.
    //
    // Parameters:
    // - dataTemplate
    //     A format string for the variable length argument list.
    //
    //---------------------------------------------------------------------------

    static
    STD_WSTRING 
    SetData(
        const char * dataTemplate,
        ...);

#if defined(_UNICODE)
    //---------------------------------------------------------------------------
    //
    // This function build a string from a variable length argument list.
    // The macros for NQASSERT_WITHDATA, NQTRACE, and NQTRACE_SECTION call this
    // function if an assertion fails or if tracing is enabled.
    //
    // Parameters:
    // - dataTemplate
    //     A format string for the variable length argument list.
    //
    //---------------------------------------------------------------------------

    static
    STD_WSTRING 
    SetData(
        const _TCHAR *  dataTemplate,
        ...);
#endif

    //---------------------------------------------------------------------------
    //
    // This function writes tracing information to a log file.
    //
    // Parameters:
    // - filename
    //     The name of the source code file from which the call to NQTRACE or
    //     NQTRACE_SECTION was made.
    // - lineNumber
    //     The line within that file from which the call was made.
    // - traceData
    //     Data to be written to the log file.
    //
    //---------------------------------------------------------------------------

    void
    Trace(
        const char *         filename,
        int                  lineNumber,
        const STD_WSTRING  & traceData);

    //---------------------------------------------------------------------------
    //
    // This function writes logging information to a log file.
    //
    // Parameters:
    // - filename
    //     The name of the source code file from which the call to LogInfo
    //     was made.
    // - lineNumber
    //     The line within that file from which the call was made.
    // - logData
    //     Data to be written to the log file.
    //
    //---------------------------------------------------------------------------

    void
    LogInfo(
        const char *    filename,
        int             lineNumber,
        const _TCHAR *  logInfoTemplate,
        ...);

    //---------------------------------------------------------------------------
    //
    // Instance variables:
    // - m_traceLevel
    //     The current trace level.  If the level specified in the NQTRACE
    //     macro is less than or equal to this value, the trace data is written
    //     to the file.
    // - m_traceSections
    //     The section number(s) that are enabled for tracing.  If the section
    //     number specified in the NQTRACE_SECTION macro ANDed with this value
    //     is not zero, tracing for that section is enabled and the trace data
    //     is written to the file.
    //
    //---------------------------------------------------------------------------

    unsigned long m_traceLevel;
    unsigned long m_traceSections;

#if defined(_UNICODE)
    static
    STD_WSTRING 
    FormatArgumentListUnicode(
        const _TCHAR *  dataTemplate,
        va_list         arglist);
#endif // defined(_UNICODE)

    static
    STD_STRING
    FormatArgumentListAscii(
        const char * dataTemplate,
        va_list      arglist);

private:
    //
    // These three functions are intentionally declared private and
    // are not implemented.
    //
    NQDebugUtilities();
    NQDebugUtilities(const NQDebugUtilities &);
    NQDebugUtilities & operator=(const NQDebugUtilities &);

    //---------------------------------------------------------------------------
    //
    // Instance variables:
    // - m_outputDirectory
    //     The directory in which the assert, trace and log files reside.
    // - m_assertFileName
    //     The name of the file to which assert data should be written.
    // - m_traceFileName
    //     The name of the file to which tracing data should be written.
    // - m_logFileName
    //     The name of the file to which logging data should be written.
    // - m_backEnd
    //     A reference to an NQDebugUtilBackEnd object that will actually
    //     handle asserts, tracing, and logging.
    //
    // (if AM_SDK is defined):
    //
    // - m_amEnvironment
    //     A reference to the NQAMEnvironment object, which contain various
    //     settings of interest when running in the AppManager environment.
    //
    //
    //---------------------------------------------------------------------------

    STD_WSTRING          m_outputDirectory;
    STD_WSTRING          m_assertFileName;
    STD_WSTRING          m_traceFileName;
    STD_WSTRING          m_logFileName;
    NQDebugUtilBackEnd & m_backEnd;

#if defined(AM_SDK)
    NQAMEnvironment &    m_amEnvironment;
#endif
};


#define NQASSERT(_exp) \
( (_exp) ? ((void) 0) : \
NQDebugUtilities::Assert(__FILE__, __LINE__, (const char *)#_exp))

#define NQASSERT_FALSE() \
NQDebugUtilities::Assert(__FILE__, __LINE__, "")

#define NQASSERT_WITHDATA(_exp, SETDATAFUNC) \
( (_exp) ? ((void) 0) : \
NQDebugUtilities::Assert(__FILE__, __LINE__, (const char *)#_exp, NQDebugUtilities::SETDATAFUNC))

#define NQTRACE(OBJECT, LEVEL, SETDATAFUNC) \
( ((OBJECT).m_traceLevel < (LEVEL)) ? ((void) 0) : \
    (OBJECT).Trace(__FILE__, __LINE__, (OBJECT).SETDATAFUNC))

#define NQTRACE_SECTION(OBJECT, SECTION, SETDATAFUNC) \
( ((OBJECT).m_traceSections & (SECTION)) ? \
(OBJECT).Trace(__FILE__, __LINE__, (OBJECT).SETDATAFUNC) : \
    ((void) 0))

#endif /* NQDebugUtilities_H_INCLUDED */
