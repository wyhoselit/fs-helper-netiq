//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef NQAMEnvironment_H_INCLUDED
#define NQAMEnvironment_H_INCLUDED

#include "NQPortableTypes.h"
#include "NQDebugUtilities.h"
#include "NQExtWrapper.h"

//-------------------------------------------------------------------------------
//
// This class encapsulates settings that are used in the AppManager environment.
//
// It contains functions that can be used to simulate settings in the 
// AppManager environment, so that modules can be tested outside the AppManager
// environment.
//
//-------------------------------------------------------------------------------

class NQAMEnvironment
{
public:
    NQAMEnvironment();
    virtual ~NQAMEnvironment();

    //---------------------------------------------------------------------------
    //
    // The following two parameters are used in many functions in this class.
    //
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
    SetTestMode(
        bool         isTestMode,      // true if running outside AppManager
        const char * fromFile = NULL,
        int          fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function sets a pointer to the COM NQExt object.  This function
    // is only called when running on Windows.
    //
    //---------------------------------------------------------------------------

    void
    SetNQExtPointer(
        void *       nqextPointer,
        const char * fromFile = NULL,
        int          fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function sets a pointer to a custom back end for handling asserts,
    // tracing and logging.
    //
    // Notes:
    //   The NQAMEnvironment object assumes ownership of the back end object
    //   and is responsible for deleting it.
    //
    //---------------------------------------------------------------------------

    void
    SetDebugUtilBackEnd(
        NQDebugUtilBackEnd * backEnd,
        const char *         fromFile = NULL,
        int                  fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function returns a reference to an NQDebugUtilities object that is
    // owned by the NQAMEnvironment object.  The NQDebugUtilities object contains
    // functions for asserting, tracing, and logging.
    //
    //---------------------------------------------------------------------------

    NQDebugUtilities & 
    GetDebugUtilities(
        const char * fromFile = NULL,
        int          fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function returns a reference to an NQExtWrapper object that is
    // owned by the NQAMEnvironment object.
    //
    // By invoking the NQExt functions indirectly through this object:
    //
    // - it will be easier for you to write cross-platform modules
    // - you can run the module outside the AppManager environment
    //
    //---------------------------------------------------------------------------

    NQExtWrapper & 
    GetNQExtWrapper(
        const char * fromFile = NULL,
        int          fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // The following functions should only be called if the test mode is true.
    // They will throw NQAssertionFailed exceptions if test mode is false.
    //
    // These functions allow you to scaffold values that you can use while
    // testing your module outside the AppManager environment.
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

    void SetJobID(long jobID);
    long GetJobID();

    void                 SetMachineName(const STD_WSTRING  & machineName);
    const STD_WSTRING  & GetMachineName();

    void SetScriptInterval(long interval);
    long GetScriptInterval();

    void SetSecurityContext(
        const _TCHAR *       label,
        const _TCHAR *       sublabel,
        const STD_WSTRING  & value1,
        const STD_WSTRING  & value2,
        const STD_WSTRING  & value3,
        bool                 encryptValues);

    void GetSecurityContext(
        const _TCHAR *       label,
        const _TCHAR *       sublabel,
        STD_WSTRING  &       value1,
        STD_WSTRING  &       value2,
        STD_WSTRING  &       value3,
        bool &               isEncrypted);

    void SetIterationCount(long iterationCount);
    long GetIterationCount();

    void SetAgentVersion(const STD_WSTRING & agentVersion);
    const STD_WSTRING & GetAgentVersion();

#if defined(WIN32) && ! defined(PERL_ON_WINDOWS)
    void 
    SetMOID(
        const STD_WSTRING & programID,
        const STD_WSTRING & version,
        const STD_WSTRING & moid);

    STD_WSTRING
    GetMOID(
        const STD_WSTRING & programID,
        const STD_WSTRING & version);

    void
    SetMCVersion(
        const STD_WSTRING & whichDll,
        bool                fullpath,
        const STD_WSTRING & version);

    STD_WSTRING
    GetMCVersion(
        const STD_WSTRING & whichDll,
        bool                fullpath);

    void SetIsMCAction(bool isMCAction);
    bool GetIsMCAction();

    void 
    SetIsActionAllowed(
        long actionType,
        long hoursBetweenActions,
        bool bAllowed);

    bool
    GetIsActionAllowed(
        long actionType,
        long hoursBetweenActions);

    void
    SetMCIsActionRunning(
        const STD_WSTRING & actionName,
        bool                bIsRunning);

    bool
    GetMCIsActionRunning(
        const STD_WSTRING & actionName);

#endif // defined(WIN32) && ! defined(PERL_ON_WINDOWS)

private:
    //
    // These two functions are intentionally declared private and
    // are not implemented.
    //
    NQAMEnvironment(const NQAMEnvironment &);
    NQAMEnvironment & operator=(const NQAMEnvironment &);

    //---------------------------------------------------------------------------
    //
    // This function validates the settings in the NQAMEnvironment object
    // and creates the NQDebugUtilBackEnd, NQDebugUtilities, and NQExtWrapper
    // objects.
    //
    //---------------------------------------------------------------------------

    void
    Initialize();

    //---------------------------------------------------------------------------
    //
    // Instance variables:
    // - m_debugUtilsBackEnd
    //     A pointer to an NQDebugUtilBackEnd object that actually handles
    //     asserts, tracing, and logging.  This object is only used by the
    //     the NQDebugUtilities object.
    // - m_debugUtils
    //     A pointer to an NQDebugUtilities object that is a front end for
    //     asserts, tracing, and logging.  This is the object that other classes
    //     should use for asserts, tracing, and logging.
    // - m_nqextWrapper
    //     A pointer to an NQExtWrapper object that encapsulates the NQExt
    //     functions.  This object makes it easier to port modules to various
    //     operating systems and makes it possible to run a module outside
    //     of the AppManager environment.
    // - m_treeViewObject
    //     A string containing the object type and name of the TreeView object
    //     that is currently being processed.  This string must be of the form:
    //     "OBJECT_TYPE = name".
    // - m_actionName
    //     The name of the action for the Knowledge Script.
    // - m_eventSource
    //     The value to use for the "evtsrc" parameter of CreateEvent.  This
    //     string must be of the form: "NetIQ :: <Component Name>".
    // - m_runtimeErrorSeverity
    //     The severity for events that are created when internal errors are
    //     detected.
    // - m_bInitialized
    //     Has the NQAMEnvironment object been initialized?
    // - m_bTestMode
    //     Is the module being run outside the AppManager environment?
    // - m_nqextPointer
    //     A pointer to an NQExt COM object (Windows only).
    //
    // The remaining instance variables are used only in test mode:
    //
    // - m_machName
    //     The value to return for GetMachName.
    // - m_interval
    //     The value to return for GetScriptInterval.
    // - m_iterationCount
    //     The value to return for IterationCount.
    // - m_securityContext
    //     A map used to simulate SecurityManager and GetSecurityContext.
    // - m_outputDirectory
    //     The directory to which asserts, tracing, and logging will be
    //     written.
    // - m_assertFileName
    //     The name of the file to which asserts will be written.
    // - m_traceFileName
    //     The name of the file to which tracing data will be written.
    // - m_logFileName
    //     The name of the file to which logging data will be written.
    // - m_miscellaneousSettings
    //     A map used to simulate some Windows-only NQExt functions.
    //
    //---------------------------------------------------------------------------

    NQDebugUtilBackEnd * m_debugUtilsBackEnd;
    NQDebugUtilities *   m_debugUtils;
    NQExtWrapper *       m_nqextWrapper;

    STD_WSTRING          m_treeViewObject;
    STD_WSTRING          m_actionName;
    STD_WSTRING          m_eventSource;
    unsigned long        m_runtimeErrorSeverity;

    bool                 m_bInitialized;
    bool                 m_bTestMode;
    void *               m_nqextPointer;
    long                 m_jobID;
    STD_WSTRING          m_machName;
    STD_WSTRING          m_agentVersion;
    long                 m_interval;
    long                 m_iterationCount;
    NQMapValue *         m_securityContext;

    STD_WSTRING          m_outputDirectory;
    STD_WSTRING          m_assertFileName;
    STD_WSTRING          m_traceFileName;
    STD_WSTRING          m_logFileName;

#if defined(WIN32) && ! defined(PERL_ON_WINDOWS)
    NQMapValue *         m_miscellaneousSettings;
#endif // defined(WIN32) && ! defined(PERL_ON_WINDOWS)
};

#endif /* NQAMEnvironment_H_INCLUDED */
