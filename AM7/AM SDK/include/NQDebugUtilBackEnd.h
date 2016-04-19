//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef NQDebugUtilBackEnd_H_INCLUDED
#define NQDebugUtilBackEnd_H_INCLUDED

#if defined(AM_SDK)
class NQAMEnvironment;
#endif

#include "NQPortableTypes.h"

//-------------------------------------------------------------------------------
//
// This class is an abstract base class for the back end of the NQDebugUtilities 
// object.  It defines functions that do the real work of handling asserts, 
// tracing, and logging.
//
//-------------------------------------------------------------------------------

class NQDebugUtilBackEnd
{
public:
    virtual ~NQDebugUtilBackEnd();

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

    virtual
    void
    SetProperties(
        const _TCHAR * assertFileName,
        const _TCHAR * traceFileName,
        const _TCHAR * logFileName,
        const char *   fromFile,
        int            fromLine);

    //---------------------------------------------------------------------------
    //
    // This function is called when an assert is thrown.  It will create an
    // event for the assert and log the assert data.
    //
    // Parameters:
    // - assertData
    //     Data to be included in the detailed event message and to be 
    //     written to the log file.
    //
    //---------------------------------------------------------------------------

    virtual
    void
    HandleAssert(
        const _TCHAR * assertData) = 0;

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

    virtual
    void
    HandleTrace(
        const char *         filename,
        int                  lineNumber,
        const STD_WSTRING  & traceData) = 0;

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

    virtual
    void
    HandleLog(
        const char *         filename,
        int                  lineNumber,
        const STD_WSTRING  & logData) = 0;

protected:
#if defined(AM_SDK)
    NQDebugUtilBackEnd(NQAMEnvironment & amEnvironment);
#else
    NQDebugUtilBackEnd();
#endif

    //---------------------------------------------------------------------------
    //
    // Instance variables:
    // - m_assertFileName
    //     The name of the file to which assert data should be written.
    // - m_traceFileName
    //     The name of the file to which tracing data should be written.
    // - m_logFileName
    //     The name of the file to which logging data should be written.
    //
    // (if AM_SDK is defined):
    //
    // - m_amEnvironment
    //     A reference to the NQAMEnvironment object, which contain various
    //     settings of interest when running in the AppManager environment.
    //
    //---------------------------------------------------------------------------

    STD_WSTRING   m_assertFileName;
    STD_WSTRING   m_traceFileName;
    STD_WSTRING   m_logFileName;

#if defined(AM_SDK)
    NQAMEnvironment & m_amEnvironment; // no ownership
#endif

private:
    //
    // These two functions are intentionally declared private and
    // are not implemented.
    //
    NQDebugUtilBackEnd(const NQDebugUtilBackEnd &);
    NQDebugUtilBackEnd & operator=(const NQDebugUtilBackEnd &);
};

#endif /* NQDebugUtilBackEnd_H_INCLUDED */
