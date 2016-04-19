//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef NQCallStack_H_INCLUDED
#define NQCallStack_H_INCLUDED

#ifndef AM_SDK_CALL
#define AM_SDK_CALL
#endif

#include "NQPortableTypes.h"

#if ! defined(HPUX) && ! defined(LINUX)
#pragma warning(push, 3)
#endif

#include <string>

#if ! defined(HPUX) && ! defined(LINUX)
#pragma warning(pop)
#endif

//-------------------------------------------------------------------------------
//
// Constants
//
//-------------------------------------------------------------------------------

#define NQCALLSTACK_DEFAULT_MAX_THREADS   1000

//-------------------------------------------------------------------------------
//
// Forward declarations
//
//-------------------------------------------------------------------------------

class NQDebugUtilities;

//-------------------------------------------------------------------------------
//
// This class provides a mechanism for capturing the callstack at run-time.
// The current callstack is captured when an exception is thrown (which includes
// asserts) and is stored in the exception object.  This makes debugging much
// easier, as you can see the context in which the exception occurred.
//
// Since C++ does not natively provide the callstack, it must be provided "by
// hand."  To enable this, use one of the two following macros at the beginning
// of each function:
//
//     NQCALLSTACK(function_name);
//     NQCALLSTACKEX(function_name, called_from_file, called_from_line);
//
// These macros create NQCallStack objects on the stack.  In the constructor
// for these objects, an entry is pushed onto a private stack that simulates
// the callstack for the current thread.  When the object goes out of scope,
// its destructor is called, which pops the entry off the private stack.
//
// Although the most common use for these macros will be at the very beginning
// of each function, you can also include them at the beginning of any block
// of code.  This can be helpful in complex functions.
//
// The NQCALLSTACK macro merely provides the name of the function that was
// called.
//
// The NQCALLSTACKEX macro provides the name of the function that was called,
// plus the name of the source file and the line number within that source file
// from which the function was called.  This can be helpful in cases where multiple
// lines in one function may call another.
//
// Although NQCALLSTACKEX provides better information, it unfortunately requires
// adding two parameters to each function that uses it:
//
//     const char * fromFile = NULL,
//     int          fromLine = 0)
//
// NetIQ recommends that you make these the last two parameters of your functions.
//
// When calling a function that has these two parameters, callers will have to
// supply the name of the source file and the line number within that file.
// You can use either the __FILE__ and __LINE__ symbols, or the NQCALLEDFROM macro,
// which expands to "__FILE__, __LINE__".  Examples of the two forms are shown
// below:
//
//    Foo(parm1, __FILE__, __LINE__);
//    Foo(parm1, NQCALLEDFROM);
//
// As useful as this mechanism is, it does add some overhead.  You may wish to
// avoid the overhead for simple accessor or mutator functions or any function
// that is called very frequently, especially those called from within a loop
// that is executed a lot of times.
//
//-------------------------------------------------------------------------------

class NQCallStack
{
public:
    //---------------------------------------------------------------------------
    //
    // Adds a new entry to the callstack.  Only the name of the called function
    // is captured.
    //
    // Instead of explicitly allocating one of these objects on the stack,
    // you should use the NQCALLSTACK macro.
    //
    //---------------------------------------------------------------------------

    NQCallStack(
        const char * functionName);

    //---------------------------------------------------------------------------
    //
    // Adds a new entry to the callstack, which includes the name of the 
    // function, the name of the source file from which the call was made and
    // the line number within that source file.
    //
    // Instead of explicitly allocating one of these objects on the stack,
    // you should use the NQCALLSTACKEX macro.
    //
    //---------------------------------------------------------------------------

    NQCallStack(
        const char * functionName,
        const char * fromFile,
        unsigned int fromLine);

    ~NQCallStack();

    //---------------------------------------------------------------------------
    //
    // This function initializes information needed to maintain the callstacks
    // for the application.
    //
    // Parameters:
    // - maxNumThreads
    //     The maximum number of concurrent threads for which a callstack
    //     should be maintained.
    // - debugUtilities
    //     A pointer to an NQDebugUtilities object that will be used
    //     for tracing and logging.
    //
    // Notes:
    //   There is no harm in calling this function more than once.
    //
    //---------------------------------------------------------------------------

    static void InitializeProcess(
        unsigned long      maxNumThreads = NQCALLSTACK_DEFAULT_MAX_THREADS,
        NQDebugUtilities * debugUtilities = NULL);

#if defined(WIN32)
    //---------------------------------------------------------------------------
    //
    // This function sets the se translator for the current thread
    //
    // Parameters:
    // - none
    //
    // Notes:
    //   There is no harm in calling this function more than once per thread.
    //
    //---------------------------------------------------------------------------

    static void Set_SE_Translator();
#endif

    //---------------------------------------------------------------------------
    //
    // This function should be called when a thread is created, as well as for
    // the main thread for an application.
    //
    // If you do not call this function, no callstack information can be
    // provided for that thread.
    //
    //---------------------------------------------------------------------------

    static void InitializeThread();

    //---------------------------------------------------------------------------
    //
    // This function should be called when a thread is ending.
    //
    //---------------------------------------------------------------------------

    static void CleanupThread();

    //---------------------------------------------------------------------------
    //
    // This function should be called when a process is ending.
    //
    //---------------------------------------------------------------------------

    static void CleanupProcess();

    //---------------------------------------------------------------------------
    //
    // This function captures the contents of the current callstack.
    //
    // Parameters:
    // - a_callStack
    //     A reference to a string that will contain the current contents of the
    //     callstack upon return.
    //
    //---------------------------------------------------------------------------

    static void GetCurrentCallStack(
        STD_WSTRING  & a_callStack);

protected:
    //---------------------------------------------------------------------------
    //
    // Instance variables:
    // - m_functionName
    //     The name of the function.
    //
    //---------------------------------------------------------------------------

    const char * m_functionName;
};


#define NQCALLSTACK(name) NQCallStack __nqcs__(name);
#define NQCALLSTACKEX(name,fromFile,fromLine) NQCallStack __nqcs__(name,fromFile,fromLine)
#define NQCALLEDFROM __FILE__, __LINE__

#endif /* NQCallStack_H_INCLUDED */
