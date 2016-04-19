//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef NQDebugUtilBackEndAM_H_INCLUDED
#define NQDebugUtilBackEndAM_H_INCLUDED

#include "NQDebugUtilBackEnd.h"
#include "NQAMEnvironment.h"

//-------------------------------------------------------------------------------
//
//  Class declarations
//
//-------------------------------------------------------------------------------

class NQExtWrapperAM;

//-------------------------------------------------------------------------------
//
//  This class contain functions that implement the back end for NQDebugUtilities
//  in the AppManager environment.
//
//  Specifically, this means that:
//
//  - For asserts, an event will be created and the text for the assertion
//    will be written to the trace file on Windows or the log file on UNIX.
//
//  - For tracing and logging, the NQExt::QTrace function (on Windows) or
//    NQExt::WriteLog (on UNIX) will be used to write the tracing or logging
//    information to a file.
//
//-------------------------------------------------------------------------------

class NQDebugUtilBackEndAM : public NQDebugUtilBackEnd
{
public:
    NQDebugUtilBackEndAM(
        NQAMEnvironment & amEnvironment);
    virtual ~NQDebugUtilBackEndAM();

    //---------------------------------------------------------------------------
    //
    // This function sets a pointer to the NQExtWrapper, which will be used
    // for creating events and writing tracing / logging data to files.
    //
    // Parameters:
    // - nqextWrapper
    //     A pointer to an NQExtWrapperAM object.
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

    void
    SetNqextWrapper(
        NQExtWrapperAM * nqextWrapper,
        const char *     fromFile = NULL,
        int              fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function is called when an assert is thrown.  It will log the
    // assert data.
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
    NQDebugUtilBackEndAM & operator=(const NQDebugUtilBackEndAM &);

    //---------------------------------------------------------------------------
    //
    // Instance variables:
    // - m_nqextWrapper
    //     A pointer to the NQExtWrapper object that should be used for
    //     creating events and logging data.  This object does not assume
    //     ownership of the NQExtWrapper object.
    //
    //---------------------------------------------------------------------------

    NQExtWrapperAM *  m_nqextWrapper;
};

#endif /* NQDebugUtilBackEndAM_H_INCLUDED */
