//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef NQSecurityContext_H_INCLUDED
#define NQSecurityContext_H_INCLUDED

#include "NQPortableTypes.h"
#include "NQExtWrapper.h"

//-------------------------------------------------------------------------------
//
// This class encapsulates the retrieval of security context information from
// Security Manager and the decryption of those fields, if necessary.
//
//-------------------------------------------------------------------------------

class NQSecurityContext
{
public:
    NQSecurityContext(NQExtWrapper & nqextWrapper);
    virtual ~NQSecurityContext();

    //---------------------------------------------------------------------------
    //
    // This function sets properties of the security context to be retrieved.
    //
    // Parameters:
    // - label
    //     A label for the security context.
    // - sublabel
    //     A sublabel for the security context.
    // - areFieldsEncrypted
    //     Indicates whether the fields in Security Manager are encrypted.
    // - fromFile
    //     The name of the source code file from which the function was called.
    // - fromLine
    //     The line number within that file.
    //
    // Notes:
    //   For convenience, you may use the NQCALLEDFROM macro for the last two
    //   parameters.  The macro expands to "__FILE__, __LINE__".
    //
    //---------------------------------------------------------------------------

    void
    SetProperties(
        const _TCHAR *  label,
        const _TCHAR *  sublabel,
        bool            areFieldsEncrypted,
        const char *    fromFile = NULL,
        int             fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function retrieves the fields for the security context, based on
    // the properties that have been set.
    //
    // Parameters:
    // - field1
    //     A value that upon return contains the first field of the security
    //     context.
    // - field2
    //     A value that upon return contains the second field of the security
    //     context.
    // - field3
    //     A value that upon return contains the third field of the security
    //     context.
    //
    //---------------------------------------------------------------------------

    void
    GetFields(
        STD_WSTRING &   field1,
        STD_WSTRING &   field2,
        STD_WSTRING &   field3,
        const char *    fromFile = NULL,
        int             fromLine = 0);

private:
    NQSecurityContext(const NQSecurityContext &);
    NQSecurityContext & operator=(const NQSecurityContext &);

    //---------------------------------------------------------------------------
    //
    // Instance variables
    //
    // - m_nqextWrapper
    //     A reference to an NQExtWrapper object that will obtain the security
    //     context.
    // - m_label
    //     A label for the security context.     
    // - m_sublabel
    //     A sublabel for the security context.
    // - m_bAreFieldsEncrypted
    //     Indicates whether the fields in Security Manager are encrypted.
    //
    //---------------------------------------------------------------------------

    NQExtWrapper & m_nqextWrapper;
    STD_WSTRING    m_label;
    STD_WSTRING    m_sublabel;
    bool           m_bAreFieldsEncrypted;
};

#endif /* NQSecurityContext_H_INCLUDED */
