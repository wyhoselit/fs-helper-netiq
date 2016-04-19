//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef NQExceptions_H_INCLUDED
#define NQExceptions_H_INCLUDED

#ifndef AM_SDK
#define AM_SDK
#endif

#if ! defined(HPUX)
#include <stdexcept>
#include <stddef.h>
#endif // ! defined(HPUX)

#include "NQPortableTypes.h"


#if defined(LINUX) || defined (SOLARIS)
#define NQ_THROW_CLAUSE  throw ()
#else
#define NQ_THROW_CLAUSE
#endif

//-------------------------------------------------------------------------------
//
// This file contains the following classes that are used for capturing
// information when run-time errors occur.  These exceptions are defined as
// subclasses of std::runtime_error.
//
// - NQRuntimeError
//     Superclass for all NetIQ run-time errors.
// - NQInsufficientMemory
//     An error that occurs when new or malloc fail to return the
//     requested memory.
// - NQInvalidArgument
//     An error that occurs because an argument or parameter has an invalid
//     value and normal processing cannot continue.
// - NQInternalError
//     An internal error that is detected.  On Windows, this includes exceptions
//     such as access violations and division by zero.
// - NQAssertionFailed
//     An error that occurs when an assertion fails.
// - NQFailedSystemCall
//     A system call has returned an unexpected error.
//
// To avoid memory leaks, the recommended way to use these classes is to
// declare an instance on the stack and then invoke the Raise method on that
// instance, as shown below:
//
//     NQAssertionFailed assertionFailed(assertionDetails);
//     assertionFailed.Raise();
//
// The NQINSUFFICIENT_MEMORY macro is provided as a convenient way to throw
// an NQInsufficientMemory exception when new or malloc fail to return the
// requested memory.  This allows you to simply type:
//
//     if (NULL == ptr) {
//         NQINSUFFICIENT_MEMORY();
//     }
//
// Compare this with the code needed if the macro is not used:
//
//     if (NULL == ptr) {
//         NQInsufficientMemory::Raise(__FILE__, __LINE__);
//     }
//
// NQInsufficientMemory is used rather than std:bad_alloc because it helps
// pin-point the location and context of the failed call to new or malloc, 
// whereas std::bad_alloc merely indicates that the call failed.
//
// Notes:
//   On HP-UX, the std::string class causes problems if exceptions are thrown.
//   Hence, NQRuntimeError cannot be derived from std::runtime_error, which
//   requires an std::string in its constructor.
//
//-------------------------------------------------------------------------------


//-------------------------------------------------------------------------------
//
// NQRuntimeError
//
//-------------------------------------------------------------------------------

#if ! defined(HPUX)
class NQRuntimeError : public STD_RUNTIME_ERROR
#else
class NQRuntimeError
#endif // ! defined(HPUX)
{
public:
    //---------------------------------------------------------------------------
    //
    // Constructor
    //
    // Parameters:
    // - typeError
    //     A string that describes the type of error that occurred.
    // - errorDetails
    //     A string that provides an explanation of the error that occurred.
    // - captureCallStack
    //     Indicates whether the current callstack should be captured and
    //     preserved as part of the information associated with the exception.
    //
    //---------------------------------------------------------------------------

    NQRuntimeError(
        const STD_STRING  &  typeOfError,
        const STD_WSTRING  & errorDetails,
        bool                 captureCallStack = true);

    virtual ~NQRuntimeError() NQ_THROW_CLAUSE;

    //---------------------------------------------------------------------------
    //
    // This function throws the exception.
    //
    //---------------------------------------------------------------------------

    virtual void Raise() = 0;

    //---------------------------------------------------------------------------
    //
    // This function returns all of the information about the exception
    // in a string.
    //
    //---------------------------------------------------------------------------

    virtual const STD_WSTRING  AsString() const;

    //---------------------------------------------------------------------------
    //
    // This function returns the callstack that was captured at the time that the
    // exception occurred.
    //
    //---------------------------------------------------------------------------

    const STD_WSTRING  & GetCallStack() const;

    //---------------------------------------------------------------------------
    //
    // This function returns the time that the exception occurred.
    //
    //---------------------------------------------------------------------------

    time_t GetTimeOfOccurrence() const;

    //---------------------------------------------------------------------------
    //
    // This function returns the explanation of the error that occurred.
    //
    //---------------------------------------------------------------------------

    const STD_WSTRING  & GetErrorDetails() const;

private:
    //---------------------------------------------------------------------------
    //
    // Instance variables:
    // - m_errorDetails
    //     An explanation of the error that occurred.
    // - m_callStack
    //     The callstack at the time that the error occurred.
    // - m_timeOfOccurrence
    //     The time that the error occurred.
    //
    //---------------------------------------------------------------------------

    STD_WSTRING   m_errorDetails;
    STD_WSTRING   m_callStack;
    time_t        m_timeOfOccurrence;
};

//-------------------------------------------------------------------------------
//
// NQInsufficientMemory
//
//-------------------------------------------------------------------------------

class NQInsufficientMemory : public NQRuntimeError
{
public:
    //---------------------------------------------------------------------------
    //
    // Constructor
    //
    // Parameters:
    // - filename
    //     The name of the source file in which the call to new or malloc
    //     was made.
    // - lineNumber
    //     The line number within that file where the exception was thrown.
    //     (The failed call to new or malloc should be just a few lines before
    //     this line.)
    //
    //---------------------------------------------------------------------------

    NQInsufficientMemory(
        const char * filename,
        int          lineNumber);

    virtual ~NQInsufficientMemory()  NQ_THROW_CLAUSE;

    //---------------------------------------------------------------------------
    //
    // This function throws the exception.
    //
    //---------------------------------------------------------------------------

    virtual void Raise();

    //---------------------------------------------------------------------------
    //
    // This function returns all of the information about the exception
    // in a string.
    //
    //---------------------------------------------------------------------------

    virtual const STD_WSTRING  AsString() const;

    //---------------------------------------------------------------------------
    //
    // This function creates an instance of NQInsufficientMemory on the stack
    // and throws the exception.
    //
    // This function reduces the amount of code generated by the expansion of
    // the NQINSUFFICIENT_MEMORY macro.  It saves the overhead of constructing
    // an NQInsufficientMemory object on the stack in each place that the macro
    // is invoked.
    //
    //---------------------------------------------------------------------------

    static void Raise(
        const char * filename,
        int          lineNumber);

private:
    //---------------------------------------------------------------------------
    //
    // Instance variables:
    // - m_filename
    //     The name of the source file in which the error was detected.
    // - m_lineNumber 
    //     The line number within that file where the exception was thrown.
    //
    //---------------------------------------------------------------------------
    const char * m_filename;
    int          m_lineNumber;
};

//-------------------------------------------------------------------------------
//
// NQINSUFFICIENT_MEMORY macro
//
//-------------------------------------------------------------------------------

#define NQINSUFFICIENT_MEMORY() \
NQInsufficientMemory::Raise(__FILE__, __LINE__)

//-------------------------------------------------------------------------------
//
// NQInvalidArgument
//
//-------------------------------------------------------------------------------

class NQInvalidArgument : public NQRuntimeError
{
public:
    //---------------------------------------------------------------------------
    //
    // Constructor
    //
    // Parameters:
    // - errorDetails
    //     A string that provides an explanation of the error that occurred.
    //
    //---------------------------------------------------------------------------

    NQInvalidArgument(
        const STD_WSTRING  & errorDetails);

    virtual ~NQInvalidArgument() NQ_THROW_CLAUSE;

    //---------------------------------------------------------------------------
    //
    // This function throws the exception.
    //
    //---------------------------------------------------------------------------

    virtual void Raise();

    //---------------------------------------------------------------------------
    //
    // This function returns all of the information about the exception
    // in a string.
    //
    //---------------------------------------------------------------------------

    virtual const STD_WSTRING  AsString() const;
};

//-------------------------------------------------------------------------------
//
// NQInternalError
//
//-------------------------------------------------------------------------------

class NQInternalError : public NQRuntimeError
{
public:
    //---------------------------------------------------------------------------
    //
    // Constructor
    //
    // Parameters:
    // - errorDetails
    //     A string that provides an explanation of the error that occurred.
    //
    //---------------------------------------------------------------------------

    NQInternalError(
        const STD_WSTRING  & errorDetails);

    virtual ~NQInternalError() NQ_THROW_CLAUSE;

    //---------------------------------------------------------------------------
    //
    // This function throws the exception.
    //
    //---------------------------------------------------------------------------

    virtual void Raise();

    //---------------------------------------------------------------------------
    //
    // This function returns all of the information about the exception
    // in a string.
    //
    //---------------------------------------------------------------------------

    virtual const STD_WSTRING  AsString() const;
    
protected:
    NQInternalError(
        const STD_STRING  &  typeOfError,
        const STD_WSTRING  & errorDetails);
};

//-------------------------------------------------------------------------------
//
// NQAssertionFailed
//
//-------------------------------------------------------------------------------

class NQAssertionFailed : public NQInternalError
{
public:
    //---------------------------------------------------------------------------
    //
    // Constructor
    //
    // Parameters:
    // - errorDetails
    //     A string that provides an explanation of the error that occurred.
    //
    //---------------------------------------------------------------------------

    NQAssertionFailed(
        const STD_WSTRING  & errorDetails);

    virtual ~NQAssertionFailed() NQ_THROW_CLAUSE;

    //---------------------------------------------------------------------------
    //
    // This function throws the exception.
    //
    //---------------------------------------------------------------------------

    virtual void Raise();

    //---------------------------------------------------------------------------
    //
    // This function returns all of the information about the exception
    // in a string.
    //
    //---------------------------------------------------------------------------

    virtual const STD_WSTRING  AsString() const;
};

//-------------------------------------------------------------------------------
//
// NQFailedSystemCall
//
//-------------------------------------------------------------------------------

class NQFailedSystemCall : public NQRuntimeError
{
public:
    //---------------------------------------------------------------------------
    //
    // Constructor
    //
    // Parameters:
    // - systemCall
    //     The name of the system call that failed.
    // - errCode
    //     A number that provides an explanation of the error that occurred.
    //
    //---------------------------------------------------------------------------

    NQFailedSystemCall(
        const STD_STRING  &  systemCall,
        const int errCode);

    virtual ~NQFailedSystemCall() NQ_THROW_CLAUSE;

    //---------------------------------------------------------------------------
    //
    // This function throws the exception.
    //
    //---------------------------------------------------------------------------

    virtual void Raise();

    //---------------------------------------------------------------------------
    //
    // This function returns all of the information about the exception
    // in a string.
    //
    //---------------------------------------------------------------------------

    virtual const STD_WSTRING  AsString() const;
    
private:
    int m_errCode;
};

#endif /* NQExceptions_H_INCLUDED */
