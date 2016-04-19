//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef NQComWrapper_H_INCLUDED
#define NQComWrapper_H_INCLUDED

#define NQ_COMWRAPPER_PROLOG(FUNCTION_NAME) \
    NQCALLSTACK(FUNCTION_NAME);             \
    HRESULT hr = S_OK;                      \
                                            \
    try {                                   \
        NQCallStack::Set_SE_Translator()

#define NQ_COMWRAPPER_PROLOG_NOCALLSTACK    \
    HRESULT hr = S_OK;                      \
                                            \
    try {                                   \
        NQCallStack::Set_SE_Translator()

#define NQ_COMWRAPPER_EPILOG(FUNCTION_NAME, IID_INTERFACE)  \
    }                                                       \
    catch (NQInsufficientMemory & nqim) {                   \
        hr = E_OUTOFMEMORY;                                 \
        Error(NQExceptionToXmlDetail::ConvertToXmlDetailTable(nqim).c_str(), IID_INTERFACE); \
    }                                                       \
    catch (NQRuntimeError & nqre) {                         \
        hr = E_FAIL;                                        \
        Error(NQExceptionToXmlDetail::ConvertToXmlDetailTable(nqre).c_str(), IID_INTERFACE); \
    }                                                       \
    catch (...) {                                           \
        hr = E_FAIL;                                        \
        Error(NQExceptionToXmlDetail::ConvertToXmlDetailTable(L"Unknown exception caught in " \
                                                              L#FUNCTION_NAME).c_str(), IID_INTERFACE); \
    }                                                       \
                                                            \
	return hr

#define NQ_COMWRAPPER_MO_EPILOG(FUNCTION_NAME, IID_INTERFACE)  \
    }                                                       \
    catch (NQInsufficientMemory & nqim) {                   \
        hr = E_OUTOFMEMORY;                                 \
        IssueError(NQExceptionToXmlDetail::ConvertToXmlDetailTable(nqim).c_str(), IID_INTERFACE); \
    }                                                       \
    catch (NQRuntimeError & nqre) {                         \
        hr = E_FAIL;                                        \
        IssueError(NQExceptionToXmlDetail::ConvertToXmlDetailTable(nqre).c_str(), IID_INTERFACE); \
    }                                                       \
    catch (...) {                                           \
        hr = E_FAIL;                                        \
        IssueError(NQExceptionToXmlDetail::ConvertToXmlDetailTable(L"Unknown exception caught in " \
                                                                   L#FUNCTION_NAME).c_str(), IID_INTERFACE); \
    }                                                       \
                                                            \
	return hr

#define NQ_COMWRAPPER_ERROR(ERROR_MESSAGE, IID_INTERFACE) \
    Error(NQExceptionToXmlDetail::ConvertToXmlDetailTable(ERROR_MESSAGE).c_str(), IID_INTERFACE)

#define NQ_COMWRAPPER_ISSUE_ERROR(ERROR_MESSAGE, IID_INTERFACE) \
    IssueError(NQExceptionToXmlDetail::ConvertToXmlDetailTable(ERROR_MESSAGE).c_str(), IID_INTERFACE)

#endif /* NQComWrapper_H_INCLUDED */
