//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef NQExceptionToXmlDetail_H_INCLUDED
#define NQExceptionToXmlDetail_H_INCLUDED

#include "NQExceptions.h"
#include "NQPortableTypes.h"

static const _TCHAR * DEFAULT_SUPPORT_MESSAGE = 
    _T("An internal failure occurred that prevented the current ")
    _T("iteration of the job from completing.  The following ")
    _T("information should be provided to technical support.");

//-------------------------------------------------------------------------------
//
// This class contains a function that converts an NQRuntimeError into an
// XML detail table that can be used as a detailed event message.
//
//-------------------------------------------------------------------------------

class NQExceptionToXmlDetail
{
public:

    //---------------------------------------------------------------------------
    //
    // This function creates an XML detail table based on the contents of
    // an NQException.
    //
    // Parameters:
    // - a_exception
    //     The NQRuntimeError object.
    // - a_message
    //     A string to use for the "Error Message" column.
    // - a_string
    //     A string for cases where an NQRuntimeError object doesn't exist.
    //
    // Notes:
    //   For convenience, you may use the NQCALLEDFROM macro for the last two
    //   parameters.  The macro expands to "__FILE__, __LINE__".
    //
    //---------------------------------------------------------------------------

    static
    STD_WSTRING
    ConvertToXmlDetailTable(
        NQRuntimeError &    a_exception,
        const STD_WSTRING & a_message);

    static
    STD_WSTRING
    ConvertToXmlDetailTable(
        NQRuntimeError & a_exception);

    static
    STD_WSTRING
    ConvertToXmlDetailTable(
        const STD_WSTRING & a_string,
        const STD_WSTRING & a_message);

    static
    STD_WSTRING
    ConvertToXmlDetailTable(
        const STD_WSTRING & a_string);

private:
    //
    // These functions are intentionally declared private and
    // are not implemented.
    //
    NQExceptionToXmlDetail();
    virtual ~NQExceptionToXmlDetail();
    NQExceptionToXmlDetail(const NQExceptionToXmlDetail &);
    NQExceptionToXmlDetail & operator=(const NQExceptionToXmlDetail &);
};

#endif /* NQExceptionToXmlDetail_H_INCLUDED */
