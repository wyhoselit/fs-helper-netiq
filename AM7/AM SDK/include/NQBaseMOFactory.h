//------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//------------------------------------------------------------------------------

#ifndef NQBaseMOFactory_H_INCLUDED
#define NQBaseMOFactory_H_INCLUDED

#include "NQPortableTypes.h"
#include <map>

struct CreatorMap;
class  NQBaseMO;



//------------------------------------------------------------------------------
//
// NQMOCreator
//
// Abstract class for use in creating an instance of an NQBaseMO subclass.
//
//------------------------------------------------------------------------------

class NQMOCreator
{
public:
    virtual NQBaseMO * CreateMO() const = 0;
};


//------------------------------------------------------------------------------
//
// NQMOCreatorMap
//
// This struct maps a class name to an NQMOCreator object that can be used
// to construct an instance of the class.
//
//------------------------------------------------------------------------------

struct NQMOCreatorMap
{
    NQMOCreatorMap(const _TCHAR * moClassName, const NQMOCreator * creator)
    {
        m_moClassName = moClassName;
        m_creator     = creator;
    }

    const _TCHAR *      m_moClassName;
    const NQMOCreator * m_creator;
};


//------------------------------------------------------------------------------
//
// NQBaseMOFactory
//
// This class allows callers to register their NQBaseMO subclass by its
// name, and then use the CreateMO method to instantiate an instance of
// the class.
//
//------------------------------------------------------------------------------

class NQBaseMOFactory
{
public:
    static void       RegisterMOCreator(const _TCHAR * moClassName,
                                        const NQMOCreator * creator);

    static void       UnregisterMOCreator(const _TCHAR * moClassName);

    static NQBaseMO * CreateMO(const _TCHAR * moClassName);

private:
    static NQMOCreatorMap ** m_creatorMap;
    static int               m_creatorMapSize;
};


//------------------------------------------------------------------------------
//
// Macro for use in defining classes for indirect MO construction.
//
//------------------------------------------------------------------------------

/* REGISTER_MO
 *
 * This macro declares and defines two classes:
 *
 * - A Registerer, which registers a Creator class to be used when
 *   instatiating an instance of the application MO class.
 *
 * - A Creator, which is called by the NQBaseMOFactory::CreateMO
 *   method to instantiate an instance of the application MO class.
 *
 * These classes do NOT need to be called directly by application
 * code.  The only requirement is that the application define a
 * parameter-less public constructor for the MO (or allow the
 * compiler to define one).
 */
#define REGISTER_MO(moClassName)                                \
                                                                \
class moClassName##Registerer                                   \
{                                                               \
public:                                                         \
     moClassName##Registerer();                                 \
    ~moClassName##Registerer();                                 \
};                                                              \
                                                                \
class moClassName##Creator : public NQMOCreator                 \
{                                                               \
public:                                                         \
    NQBaseMO * CreateMO() const;                                \
private:                                                        \
    static moClassName##Registerer registerer;                  \
};                                                              \
                                                                \
moClassName##Registerer::moClassName##Registerer()              \
{                                                               \
    NQBaseMOFactory::RegisterMOCreator(_T(#moClassName),        \
                            new moClassName##Creator());        \
};                                                              \
                                                                \
moClassName##Registerer::~moClassName##Registerer()             \
{                                                               \
    NQBaseMOFactory::UnregisterMOCreator(_T(#moClassName));     \
};                                                              \
                                                                \
moClassName##Registerer moClassName##Creator::registerer;       \
                                                                \
NQBaseMO * moClassName##Creator::CreateMO() const               \
{                                                               \
    return new moClassName();                                   \
};

#endif /* NQBaseMOFactory_H_INCLUDED */
