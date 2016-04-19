//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef NQMessageFormatter_H_INCLUDED
#define NQMessageFormatter_H_INCLUDED

#include <string>
#include "NQPortableTypes.h"
#include "NQValue.h"

//-------------------------------------------------------------------------------
//
// This class contains static functions that substitute values into a message
// template and return the resulting string.
//
// A message template is an arbitrary string that may contain zero or more
// replacement indicators, along with other text.  A replacement indicator
// is a percent sign (%) followed by a positive integer (zero is not allowed).
// There is no limit to the number of replacement indicators that may be used
// in a message template, nor is there any limit on how many a replacement
// indicator may be used in a message template.  
//
// The number in a replacement indicator is a one-based index into a list of
// values that will be substituted into the string in place of the replacement
// indicator.
//
// Examples of message templates:
//
// - "No substitutions in this string."
// - "The %1 sat in the car."
// - "The %1 chased the %2."
// - "The %1 chased the %2.\nThe %2 was faster than the %1."
//
// Suppose that the list of values is ("dog", "rabbit").  The formatted message
// for the templates shown above would be:
//
// - "No substitutions in this string."
// - "The dog sat in the car."
// - "The dog chased the rabbit."
// - "The dog chased the rabbit.\nThe rabbit was faster than the dog."
//
//-------------------------------------------------------------------------------

class NQMessageFormatter
{
public:
    //---------------------------------------------------------------------------
    //
    // Three different signatures are provided for the Format function.
    //
    // Parameters:
    // - messageTemplate
    //     A string containing the message template
    // - parametersToSubstitute
    //     A list (or an array) of values to substitute into the message template
    // - numberOfParameters
    //     The number of elements in the array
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

    static
    STD_WSTRING
    Format(
        const _TCHAR * messageTemplate,
        NQListValue *  parametersToSubstitute,
        const char *   fromFile = NULL,
        int            fromLine = 0);

    static
    STD_WSTRING
    Format(
        const _TCHAR * messageTemplate,
        NQValue **     parametersToSubstitute,
        unsigned int   numberOfParameters,
        const char *   fromFile = NULL,
        int            fromLine = 0);

    static
    STD_WSTRING
    Format(
        const _TCHAR * messageTemplate,
        const char *   fromFile = NULL,
        int            fromLine = 0);

private:
    NQMessageFormatter();
    ~NQMessageFormatter();

    NQMessageFormatter & operator=(const NQMessageFormatter);
};


#endif /* NQMessageFormatter_H_INCLUDED */
