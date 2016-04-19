//------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//------------------------------------------------------------------------------

#include "NQValue.h"
#include "NQStringList.h"
#include "NQExceptions.h"

extern "C" {
#include "EXTERN.h"
#include "perl.h"
}

extern "C" {

    extern bool           IsUndef(SV * sv);
    extern bool           IsFloat(SV * sv);
    extern bool           IsInteger(SV * sv);

    extern SV *           FetchAV(AV * av, int index);
    extern SV *           FetchHV(HV * hv, const char * key);
    extern void           StoreHV(HV * hv, const char * key, SV * svValue);

    extern SV *           BlessNQObject(SV   * svObject,
                                        char * typeName,
                                        bool   doIOwnIt = false);

    extern AV           * NewAVFromNQStringList(NQStringList * nqStringList);
    extern void           FillInNQStringListFromAV(NQStringList & nqStringList, AV * av);

    extern SV           * NewSVFromNQValue(const NQValue * nqValue);
    extern NQValue      * NewNQValueFromSV(SV * sv,
                                           bool asString = false);

    extern void	          ValidateParam(char * methodName,
                                        int    paramIndex,
                                        SV   * sv,
                                        svtype svType,
                                        svtype svFinalType = SVt_NULL);

    extern void              SetPerlContext();
    extern PerlInterpreter * GetPerlContext();
    extern void              ReleasePerlContext();
}

