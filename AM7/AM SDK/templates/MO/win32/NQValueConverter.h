//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef NQValueConverter_H_INCLUDED
#define NQValueConverter_H_INCLUDED

#include "NQValue.h"
#include <string>
#include "NQStringList.h"
#include <comdef.h>

//-------------------------------------------------------------------------------
//
// Macros
//
//-------------------------------------------------------------------------------

#define NQ_VARIANT_BOOL_TO_BOOL(X)  ( (0 != (X)) ? true : false )
#define NQ_BOOL_TO_VARIANT_BOOL(X)  (short) ( (X) ? -1 : 0 )

//-------------------------------------------------------------------------------
//
// This class converts NQValue objects into VARIANT * objects and vice versa.
//
//-------------------------------------------------------------------------------

class NQValueConverter
{
public:
    //---------------------------------------------------------------------------
    //
    // The NQValueConverter object does not assume ownership of the value
    // objects.  The caller should not delete them until the NQValueConverter
    // object has been deleted.
    //
    //---------------------------------------------------------------------------

    NQValueConverter(const NQValue * value);
    NQValueConverter(const VARIANT * value);

    ~NQValueConverter();

    //---------------------------------------------------------------------------
    //
    // This function dynamically allocates an NQValue object that the caller is 
    // responsible for deleting.
    //
    //---------------------------------------------------------------------------

    NQValue *
    AsNQValue();

    void
    AsVARIANT(VARIANT * target);

private:
    const NQValue * m_nqValue;  // no ownership 
    const VARIANT * m_variant;  // no ownership
    bool            m_bNQValueSet;
    bool            m_bVariantSet;
};

#endif /* NQValueConverter_H_INCLUDED */
