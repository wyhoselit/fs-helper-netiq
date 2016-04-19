//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef NQValue_H_INCLUDED
#define NQValue_H_INCLUDED

#include "NQPortableTypes.h"
#include <string>
#include "NQStringList.h"

//-------------------------------------------------------------------------------
//
// This type defines the set of values that are represented by NQValue and its
// subclasses.  Most of the types are obvious, but a few deserve additional
// explanation:
//
// NQ_DATETIME:
//   Date and time of day (YYYY-MM-DD HH:MM::SS)
// NQ_TIME:
//   Time of day (HH:MM:SS)
// NQ_OCTETSTRING:
//   An OCTETSTRING, as used in SNMP, which is an array of unsigned chars.
// NQ_OID:
//   An OBJECT IDENTIFIER, as used in SNMP, which is an array of unsigned longs.
// NQ_LIST:
//   An ordered list of NQValue objects.
// NQ_MAP:
//   A set of <key, value> pairs.  The key must be a string, but
//   the value can be any type of NQValue.
//
//-------------------------------------------------------------------------------

enum NQValueType {
    NQ_UNDEFINED,
    NQ_BOOLEAN,
    NQ_INTEGER,
    NQ_UNSIGNED,
    NQ_LONG,
    NQ_DOUBLE,
    NQ_STRING,
    NQ_DATETIME,
    NQ_TIME,
    NQ_OCTETSTRING,
    NQ_IPADDRESS,
    NQ_OID,
    NQ_LIST,
    NQ_MAP,
    NQ_COUNTER64
};

//-------------------------------------------------------------------------------
//
// This structure contains the data for the NQ_TIME type
//
//-------------------------------------------------------------------------------

struct NQTimeType {
    unsigned char hours;
    unsigned char minutes;
    unsigned char seconds;
};

//-------------------------------------------------------------------------------
//
// Forward declarations of the NQValue classes
//
//-------------------------------------------------------------------------------

class NQValue;
class NQOctetStringValue;
class NQIPAddressValue;
class NQOIDValue;
class NQListValue;
class NQMapValue;

//-------------------------------------------------------------------------------
//
// This union contains fields for each type of NQValue
//
//-------------------------------------------------------------------------------

#if defined(WIN32)
typedef unsigned __int64  NQCounter64;
#else
typedef unsigned long long  NQCounter64;
#endif

union NQValueUnion {
    bool                 boolVal;
    int                  intVal;
    unsigned long        unsignedVal;
    long                 longVal;
    double               doubleVal;
    _TCHAR *             stringVal;
    time_t               datetimeVal;
    NQTimeType           timeVal;
    NQOctetStringValue * octetVal;
    NQIPAddressValue *   ipaddrVal;
    NQOIDValue *         oidVal;
    NQListValue *        listVal;
    NQMapValue *         mapVal;
    NQCounter64          counter64Val;
};

//-------------------------------------------------------------------------------
//
// This class is the base class for all NQValue classes.  It also represents
// values with simpler data types (all those except NQ_IPADDRESS, NQ_OCTETSTRING,
// NQ_OID, NQ_LIST and NQ_MAP).
//
//-------------------------------------------------------------------------------

class NQValue
{
public:
    virtual ~NQValue();

    //---------------------------------------------------------------------------
    //
    // These functions construct NQValue objects from simple C++ data types.
    // The functions make sure that memory has been allocated for the NQValue
    // object, and if not, throw an NQInsufficientMemory exception.  This way,
    // you do not need to check if these functions return a non-NULL pointer.
    //
    //---------------------------------------------------------------------------

    static NQValue * NewValue();
    static NQValue * NewValue(bool val);
    static NQValue * NewValue(int val);
    static NQValue * NewValue(unsigned long val);
    static NQValue * NewValue(long val);
    static NQValue * NewValue(double val);
    static NQValue * NewValue(const _TCHAR * val);
    static NQValue * NewValue(const STD_WSTRING & val);
    static NQValue * NewValue(NQCounter64 val);

    static NQValue * NewDatetimeValue(time_t val);
    static NQValue * NewDatetimeValue(const _TCHAR * val);
    static NQValue * NewTimeValue(NQTimeType * val);
    static NQValue * NewTimeValue(const _TCHAR * val);

    //---------------------------------------------------------------------------
    //
    // These functions return the NQValue, cast to various C++ types.  If an
    // NQValue cannot be cast to a certain type (for example, _T("abc") cannot
    // be cast as a double), the function throws an NQAssertionFailed exception.
    //
    // Parameters:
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

    bool          AsBoolean (const char * fromFile = NULL, int fromLine = 0) const;
    int           AsInteger (const char * fromFile = NULL, int fromLine = 0) const;
    unsigned long AsUnsigned(const char * fromFile = NULL, int fromLine = 0) const;
    long          AsLong    (const char * fromFile = NULL, int fromLine = 0) const;
    double        AsDouble  (const char * fromFile = NULL, int fromLine = 0) const;
    STD_WSTRING   AsString  (const char * fromFile = NULL, int fromLine = 0) const;
    NQCounter64   AsCounter64(const char * fromFile = NULL, int fromLine = 0) const;

    //---------------------------------------------------------------------------
    //
    // These instance variables are intentionally declared as public, so that
    // the NQValue class can be used in the same way as the VARIANT type.
    //
    //---------------------------------------------------------------------------

    enum NQValueType   type;
    union NQValueUnion value;

    //---------------------------------------------------------------------------
    //
    // This function returns a string that is the name of the type of value.
    // This information is used extensively in assertions.
    //
    //---------------------------------------------------------------------------

    const _TCHAR * GetTypeAsString() const;

    //---------------------------------------------------------------------------
    //
    // These two functions convert an NQValue to and from an XML-like 
    // representation.  The XML header is omitted, but otherwise, the format
    // follows the rules for XML.
    //
    // The "FromXml" function dynamically allocates an NQValue object.  The
    // caller assumes ownership of this object and is responsible for
    // deleting it.
    //
    // Parameters:
    // - asXml
    //     A string containing an XML representation of an NQValue.
    // - position
    //     The address of a pointer to the current position within the "asXml" 
    //     string.  This parameter is needed for decoding lists and map, which
    //     call the FromXml function recursively.  As a user of NQValue, you
    //     can simply pass NULL for this parameter.
    //
    //---------------------------------------------------------------------------

    STD_WSTRING 
    AsXml(
        const char * fromFile = NULL,
        int          fromLine = 0) const;

    static
    NQValue *
    FromXml(
        const _TCHAR *  asXml,
        const _TCHAR ** position = NULL,
        const char *    fromFile = NULL,
        int             fromLine = 0);

protected:
    NQValue();

private:
    NQValue(const NQValue &);
    NQValue & operator=(const NQValue &);
};

//-------------------------------------------------------------------------------
//
// This class represents the OCTETSTRING type used in SNMP
//
//-------------------------------------------------------------------------------

class NQOctetStringValue : public NQValue
{
public:
    virtual ~NQOctetStringValue();

    //---------------------------------------------------------------------------
    //
    // These functions construct NQOctetStringValue objects.  The functions
    // make sure that memory has been allocated for the NQOctetStringValue
    // object, and if not, throw an NQInsufficientMemory exception.  This way,
    // you do not need to check if these functions return a non-NULL pointer.
    //
    // Parameters:
    // - octets
    //     A pointer to an array of unsigned chars.
    // - length
    //     The number of unsigned chars in the array.
    //
    // Notes:
    //    The a_octets array is not null-terminated.  It may contain one or
    //    more bytes whose value is 0x00.
    //
    //---------------------------------------------------------------------------

    static NQOctetStringValue * NewValue();

    static NQOctetStringValue * NewValue(
        const unsigned char * octets,
        unsigned int          length);

    //---------------------------------------------------------------------------
    //
    // Functions for getting and setting octet strings.
    //
    //---------------------------------------------------------------------------

    const unsigned char * GetOctets() const;
    unsigned int          GetLength() const;

    void SetValue(
        const unsigned char * octets,
        unsigned int          length);

    //---------------------------------------------------------------------------
    //
    // Function to see if the string is printable or not.
    //
    //---------------------------------------------------------------------------
    const bool IsPrintable() const;

protected:
    NQOctetStringValue();

private:
    NQOctetStringValue(const NQOctetStringValue &);
    NQOctetStringValue & operator=(const NQOctetStringValue &);

    void Initialize(
        const unsigned char * octets,
        unsigned int          length);

    void CleanUp();

    unsigned char * octets;
    unsigned int    length;
};

//-------------------------------------------------------------------------------
//
// This class represents the IPADDRESS type used in SNMP
//
//-------------------------------------------------------------------------------

class NQIPAddressValue : public NQValue
{
public:
    virtual ~NQIPAddressValue();

    //---------------------------------------------------------------------------
    //
    // These functions construct NQIPAddressValue objects.  The functions
    // make sure that memory has been allocated for the NQIPAddressValue
    // object, and if not, throw an NQInsufficientMemory exception.  This way,
    // you do not need to check if these functions return a non-NULL pointer.
    //
    // Parameters:
    // - ipaddr
    //     The IP Address as an unsigned long or as a string.
    //
    //---------------------------------------------------------------------------

    static NQIPAddressValue * NewValue();

    static NQIPAddressValue * NewValue(
        unsigned long ipaddr);

    static NQIPAddressValue * NewValue(
        const _TCHAR* ipaddr);

    //---------------------------------------------------------------------------
    //
    // Functions for getting IP Address.
    //
    //---------------------------------------------------------------------------

    const char * GetIPAddressAsChars() const;
    unsigned long GetIPAddressAsUnsigned() const;

    void SetValue(unsigned long ipaddr);
    void SetValue(const _TCHAR*);

protected:
    NQIPAddressValue();

private:
    NQIPAddressValue(const NQIPAddressValue &);
    NQIPAddressValue & operator=(const NQIPAddressValue &);

    void Initialize(unsigned long ipaddr);
    void Initialize(const _TCHAR* ipaddr);
    void CleanUp();

    char m_ipstr[16];
    unsigned long m_iplong;
};

//-------------------------------------------------------------------------------
//
// This class represents the OBJECT IDENTIFIER type used in SNMP
//
//-------------------------------------------------------------------------------

class NQOIDValue : public NQValue
{
public:
    virtual ~NQOIDValue();

    //---------------------------------------------------------------------------
    //
    // These functions construct NQOIDValue objects.  The functions make sure
    // that memory has been allocated for the NQOIDValue object, and if not,
    // throw an NQInsufficientMemory exception.  This way, you do not need to
    // check if these functions return a non-NULL pointer.
    //
    // Parameters:
    // - oidAsString
    //     The OBJECT IDENTIFIER in the dotted decimal notation, without a
    //     leading period.
    // - oid
    //     A pointer to an array of unsigned longs that are the numbers that
    //     make up the OBJECT IDENTIFIER.
    // - length
    //     The number of elements in the array.
    //
    //---------------------------------------------------------------------------

    static NQOIDValue * NewValue();

    static NQOIDValue * NewValue(
        const _TCHAR * oidAsString);

    static NQOIDValue * NewValue(
        const unsigned long * oid,
        unsigned int          length);

    //---------------------------------------------------------------------------
    //
    // Functions for getting and setting OBJECT IDENTIFIERs.
    //
    //---------------------------------------------------------------------------

    const unsigned long * GetOID() const;
    unsigned int          GetLength() const;

    void SetValue(
        const unsigned long * oid,
        unsigned int          length);

protected:
    NQOIDValue();

private:
    NQOIDValue(const NQOIDValue &);
    NQOIDValue & operator=(const NQOIDValue &);

    void Initialize(
        const unsigned long * oid,
        unsigned int          length);

    void CleanUp();

    unsigned long * oid;
    unsigned int    length;
};

//-------------------------------------------------------------------------------
//
// This class represents an ordered list of NQValues
//
//-------------------------------------------------------------------------------

class NQListValue : public NQValue
{
public:
    virtual ~NQListValue();

    //---------------------------------------------------------------------------
    //
    // This function constructs an NQListValue objects.  It makes sure
    // that memory has been allocated for the NQListValue object, and if not,
    // throw an NQInsufficientMemory exception.  This way, you do not need to
    // check if this function returns a non-NULL pointer.
    //
    //---------------------------------------------------------------------------

    static NQListValue * NewValue();

    //---------------------------------------------------------------------------
    //
    // These functions provide some of the typical operations on a list:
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
    //     Adds a value to the end of the list.  The NQListValue
    //     object assumes ownership of the NQValue object for the
    //     element and is responsible for deallocating it.
    // - Clear
    //     Empties the list and deletes the values in it.
    //
    // Parameters:
    // - pos
    //     A zero-based index into the list.
    // - element
    //     A pointer to an element to add to the list.  The list assumes
    //     ownership of the element and is responsible for deleting it.
    //
    //---------------------------------------------------------------------------

    unsigned int 
    GetNumberOfElements(
        const char * fromFile = NULL,
        int          fromLine = 0) const;

    NQValue *
    GetElement(
        unsigned int pos,
        const char * fromFile = NULL,
        int          fromLine = 0) const;

    void 
    AddElement(
        NQValue *    element,
        const char * fromFile = NULL,
        int          fromLine = 0);

    void 
    Clear(
        const char * fromFile = NULL,
        int          fromLine = 0);

protected:
    NQListValue();

private:
    NQListValue(const NQListValue &);
    NQListValue & operator=(const NQListValue &);

    void * m_listHandle;
};

//-------------------------------------------------------------------------------
//
// This class represents a set of <key, value> pairs.  The key must be a string,
// but the value can be any type of NQValue object.
//
//-------------------------------------------------------------------------------

class NQMapValue : public NQValue
{
public:
    virtual ~NQMapValue();

    //---------------------------------------------------------------------------
    //
    // This function constructs an NQMapValue object.  It makes sure
    // that memory has been allocated for the NQMapValue object, and if not,
    // throw an NQInsufficientMemory exception.  This way, you do not need to
    // check if this function returns a non-NULL pointer.
    //
    //---------------------------------------------------------------------------

    static NQMapValue * NewValue();

    //---------------------------------------------------------------------------
    //
    // These functions provide some of the typical operations on a map:
    //
    // - GetNumberOfElements
    //     Returns the number of values in the map.
    // - GetElement
    //     Returns the value associated with the specified key.
    //     If there is no such key in the map, this function
    //     returns a NULL pointer.  This function returns a pointer
    //     to a value that is in the map - it does not make a copy
    //     of that value.  The map retains ownership of that object.
    //     The caller should not delete it.
    // - GetKeys
    //     Returns a list of keys for the map.
    // - AddElement
    //     Adds or updates a <key, value> pair in the map.
    //     If the map does not contain a <key, value> pair
    //     with the specified key, a new pair is added.  If
    //     the map does contain such a pair, the old value
    //     is deleted and the <key, value> pair is updated
    //     with the new value.  In either case, the NQMapValue
    //     object assumes ownership of the NQValue object for 
    //     the value and is responsible for deallocating it.
    // - RemoveElement
    //     Removes a <key, value> pair from the map and
    //     deallocates the key and value.
    // - Clear
    //     Empties the map and deletes the keys and values in it.
    //
    // Parameters:
    // - key
    //     A string that is the key of the <key, value> pair.
    // - element
    //     An NQValue object that is the value of the <key, value> pair.
    // - keys
    //     A list that upon return from the function will contain the keys
    //     that are in the map.
    //
    //---------------------------------------------------------------------------

    unsigned int 
    GetNumberOfElements(
        const char * fromFile = NULL,
        int          fromLine = 0) const;

    NQValue *
    GetElement(
        const _TCHAR * key,
        const char *    fromFile = NULL,
        int             fromLine = 0) const;

    NQValue *
    GetElement(
        const STD_WSTRING  & key,
        const char *         fromFile = NULL,
        int                  fromLine = 0) const;

    void
    GetKeys(
        NQStringList & keys,
        const char *   fromFile = NULL,
        int            fromLine = 0) const;

    void 
    AddElement(
        const _TCHAR * key,
        NQValue *       element,
        const char *    fromFile = NULL,
        int             fromLine = 0);

    void 
    AddElement(
        const STD_WSTRING  & key,
        NQValue *            element,
        const char *         fromFile = NULL,
        int                  fromLine = 0);

    void 
    AddElement(
        const NQValue * key,
        NQValue *       element,
        const char *    fromFile = NULL,
        int             fromLine = 0);

    void
    RemoveElement(
        const _TCHAR * key,
        const char *    fromFile = NULL,
        int             fromLine = 0);

    void
    RemoveElement(
        const STD_WSTRING  & key,
        const char *         fromFile = NULL,
        int                  fromLine = 0);

    void 
    Clear(
        const char * fromFile = NULL,
        int          fromLine = 0);

protected:
    NQMapValue();

private:
    NQMapValue(const NQMapValue &);
    NQMapValue & operator=(const NQMapValue &);

    void * m_mapHandle;
};

#endif /* NQValue_H_INCLUDED */
