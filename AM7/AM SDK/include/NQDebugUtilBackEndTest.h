//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef NQDebugUtilBackEndTest_H_INCLUDED
#define NQDebugUtilBackEndTest_H_INCLUDED

#include "NQPortableTypes.h"
#include "NQDebugUtilBackEnd.h"

//-------------------------------------------------------------------------------
//
//  This class contain functions that implement the back end for NQDebugUtilities
//  outside the AppManager environment.
//
//  Specifically, this means that:
//
//  - For asserts, the data for the assert is written to the assert file that
//    was set by a call to SetProperties.  In addition, if AM_SDK is defined,
//    the parameters for the event that would be sent if the application was
//    running in the AppManager environment are written to stdout.
//
//  - For tracing and logging, the data is written to the files indicated by
//    a call to SetProperties.
//
//-------------------------------------------------------------------------------

class NQDebugUtilBackEndTest : public NQDebugUtilBackEnd
{
public:
#if defined(AM_SDK)
    NQDebugUtilBackEndTest(NQAMEnvironment & amEnvironment);
#else
    NQDebugUtilBackEndTest();
#endif

    virtual ~NQDebugUtilBackEndTest();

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
        const _TCHAR * assertData);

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

    virtual
    void
    HandleLog(
        const char *         filename,
        int                  lineNumber,
        const STD_WSTRING  & logData);

private:
    NQDebugUtilBackEndTest & operator=(const NQDebugUtilBackEndTest &);

    //---------------------------------------------------------------------------
    //
    // The name of the assert / trace / log files are used to generate the name
    // of a named mutex that is used to serialize access to these files.  
    // However, on Windows, the name for a named mutex cannot be the name of a
    // file.  We will munge it slightly so that it does not look like a file
    // name to Windows.
    //
    // Instance variables:
    // - m_assertFileNameMunged
    //     The name of the mutex for the assert file.
    // - m_traceFileNameMunged
    //     The name of the mutex for the trace file.
    // - m_logFileName
    //     The name of the mutex for the log file.
    //
    //---------------------------------------------------------------------------

    STD_STRING  m_assertFileNameMunged;
    STD_STRING  m_traceFileNameMunged;
    STD_STRING  m_logFileNameMunged;
};

#endif /* NQDebugUtilBackEndTest_H_INCLUDED */
