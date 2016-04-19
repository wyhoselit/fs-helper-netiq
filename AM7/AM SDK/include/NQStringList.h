//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef NQStringList_H_INCLUDED
#define NQStringList_H_INCLUDED

#include "NQPortableTypes.h"

#include <string>

//-------------------------------------------------------------------------------
//
// This class is an ordered list of strings.  Other classes use it to simplify
// memory management issues for functions that need to return a list of strings.
//
//-------------------------------------------------------------------------------

class NQStringList
{
public:
    NQStringList();
    virtual ~NQStringList();

    //---------------------------------------------------------------------------
    //
    // These functions provide many of the typical operations on a list.
    //
    // - GetNumberOfElements
    //     Returns the number of values in the list.
    // - GetElement
    //     Returns the "nth" element in the list, using a zero-based
    //     index.  If the index is out of bound, this function
    //     throws an NQAssertionFailed exception.  This function
    //     returns a pointer to an element in the list - it does not
    //     return a copy of that element.  The list retains ownership
    //     of that object.  The caller should not delete it.
    // - AddElement
    //     Adds a value to the end of the list.
    // - Clear
    //     Empties the list and deletes the values in it.
    //
    // Parameters:
    // - pos
    //     A zero-based index of the element that should be returned.
    // - element
    //     A string to add to the end of the list.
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

    unsigned int 
    GetNumberOfElements(
        const char * fromFile = NULL,
        int          fromLine = 0) const;

    const STD_WSTRING  &
    GetElement(
        unsigned int   pos,
        const char *   fromFile = NULL,
        int            fromLine = 0) const;

    void 
    AddElement(
        const _TCHAR * element,
        const char *   fromFile = NULL,
        int            fromLine = 0);

    void
    AddElement(
        const STD_WSTRING  & element,
        const char *    fromFile = NULL,
        int             fromLine = 0);

    void 
    Clear(
        const char * fromFile = NULL,
        int          fromLine = 0);

private:
    void * listHandle;
};

#endif /* NQStringList_H_INCLUDED */
