//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef NQStringUtilities_H_INCLUDED
#define NQStringUtilities_H_INCLUDED

#include "NQPortableTypes.h"
#include <string>

//-------------------------------------------------------------------------------
//
// This file contains two classes, NQStringUtilities and NQStringConverter.
//
// NQStringUtilities contains static functions that make sure strings can
// be safely used within XML.
//
// NQStringConverter contains functions for converting strings from ASCII to
// Unicode and vice versa.
//
// Macros are provided so that you don't have to explicitly create instances
// of NQStringConverter:
//
//     NQ_ASCII_TO_UNICODE(x) returns a const wchar_t *.
//     NQ_UNICODE_TO_ASCII(x) returns a const char *.
//
//-------------------------------------------------------------------------------


//-------------------------------------------------------------------------------
//
// NQStringUtilities
//
//-------------------------------------------------------------------------------

class NQStringUtilities
{
public:
    //---------------------------------------------------------------------------
    //
    // This function returns a string that is safe for inclusion in XML.  It
    // replaces certain characters (such as "<" and ">") with symbols for those
    // characters ("&lt;" and "&gt;").
    //
    // Parameters:
    // - xml
    //     The string to make safe for XML.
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

    static
    STD_WSTRING
    MakeSafeForXml(
        const STD_WSTRING & xml,
        const char *        fromFile = NULL,
        int                 fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // These two functions determine if a string contains any characters that
    // might pose a problem for XML (such as "<" and ">").
    //
    // Parameters:
    // - xml
    //     The string to make safe for XML.
    //
    //---------------------------------------------------------------------------

    static
    bool
    IsSafeForXml(
        const STD_WSTRING & xml,
        const char *    fromFile = NULL,
        int             fromLine = 0);

    static
    bool
    IsSafeForXml(
        const _TCHAR *  xml,
        const char *    fromFile = NULL,
        int             fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function makes sure that a string is a valid representation of
    // an UUID.  The format should be: "{xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx}",
    // where "x" is a hexadecimal digit.
    //
    // Parameters:
    // - uuid
    //     The string to check.
    //
    //---------------------------------------------------------------------------

    static
    bool
    IsValidUUIDString(
        const _TCHAR *  uuid,
        const char *    fromFile = NULL,
        int             fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function builds a string from a variable length argument list.
    //
    // Parameters:
    // - dataTemplate
    //     A format string for the variable length argument list.
    //
    //---------------------------------------------------------------------------

    static
    STD_WSTRING 
    FormatString(
        const char * dataTemplate,
        ...);

#if defined(_UNICODE)
    //---------------------------------------------------------------------------
    //
    // This functions build a string from a variable length argument list.
    //
    // Parameters:
    // - dataTemplate
    //     A format string for the variable length argument list.
    //
    //---------------------------------------------------------------------------

    static
    STD_WSTRING 
    FormatString(
        const _TCHAR *  dataTemplate,
        ...);
#endif

private:
    //---------------------------------------------------------------------------
    //
    // These functions are declared private and are not implemented because
    // there is no need to create instances of this class.
    //
    //---------------------------------------------------------------------------

    NQStringUtilities();
    NQStringUtilities & operator=(const NQStringUtilities);
    ~NQStringUtilities();
};

//-------------------------------------------------------------------------------
//
// NQStringConverter
//
//-------------------------------------------------------------------------------

class NQStringConverter
{
public:
#if defined(_UNICODE)
    //---------------------------------------------------------------------------
    //
    // Various constructors that take either an ASCII or UNICODE string, and
    // functions that return the string as either ASCII or UNICODE.
    //
    // Notes:
    //   If the _UNICODE preprocessor flag is not defined, there's no need to
    //   convert to or from UNICODE, so these functions aren't needed.
    //
    //---------------------------------------------------------------------------

    NQStringConverter(const char * src);
    NQStringConverter(const STD_STRING & src);
    NQStringConverter(const wchar_t * src);
    NQStringConverter(const STD_WSTRING & src);

    virtual ~NQStringConverter();

    const char * 
    AsAscii();

    const wchar_t *
    AsUnicode();
#else
    //---------------------------------------------------------------------------
    //
    // If _UNICODE is not defined, the NQ_ASCII_TO_UNICODE and 
    // NQ_UNICODE_TO_ASCII macros need to simply return a const char *.  Since
    // the macros do not understand the type of arguments that are passed to
    // them, functions are needed that do understand the type.  If passed a
    // const char *, the No_op function can simply return that const char *.
    // If passed a STD_WSTRING, the No_op function can simply return the
    // value from the c_str() function of STD_WSTRING.
    //
    // Notes:
    //   It looks a little odd, but STD_WSTRING will be defined as an
    //   std::string if _UNICODE is not defined.  See NQPortableTypes.h for
    //   further details.
    //
    //---------------------------------------------------------------------------

    static
    const char *
    No_op(const char * src);

    static
    const char *
    No_op(const STD_WSTRING & src);
#endif // defined(_UNICODE)

private:
    NQStringConverter & operator=(const NQStringConverter &);

#if defined(_UNICODE)
    //---------------------------------------------------------------------------
    //
    // Instance variables:
    // - m_asciiString
    //     The string in ASCII.
    // - m_unicodeString
    //     The string in UNICODE.
    // - m_bAsciiValueSet
    //     Indicates whether the ASCII string has been set.
    // - m_bUnicodeValueSet
    //     Inidcates whether the UNICODE string has been set.
    //
    //---------------------------------------------------------------------------

    STD_STRING   m_asciiString;
    STD_WSTRING  m_unicodeString;
    bool         m_bAsciiValueSet;
    bool         m_bUnicodeValueSet;
#endif // defined(_UNICODE)
};

//-------------------------------------------------------------------------------
//
// These are the macros for converting strings between ASCII and UNICODE.
//
//     NQ_ASCII_TO_UNICODE(x) returns a const wchar_t *.
//     NQ_UNICODE_TO_ASCII(x) returns a const char *.
//
//-------------------------------------------------------------------------------

#if defined(_UNICODE)
    #define NQ_ASCII_TO_UNICODE(x)  NQStringConverter(x).AsUnicode()
    #define NQ_UNICODE_TO_ASCII(x)  NQStringConverter(x).AsAscii()
#else
    #define NQ_ASCII_TO_UNICODE(x)  NQStringConverter::No_op(x)
    #define NQ_UNICODE_TO_ASCII(x)  NQStringConverter::No_op(x)
#endif // defined(_UNICODE)

#endif /* NQStringUtilities_H_INCLUDED */
