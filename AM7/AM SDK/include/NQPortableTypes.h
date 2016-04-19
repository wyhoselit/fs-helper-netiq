//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef NQPortableTypes_H_INCLUDED
#define NQPortableTypes_H_INCLUDED

//-------------------------------------------------------------------------------
//
// On most, but not all, operating systems, the Standard Template Library 
// classes are in the std namespace.  
//
// These #defines make porting easier.
//
// The STD_WSTRING and STD_STRING symbols are used as aliases for the
// std::wstring and std::string classes, respectively.  However, if _UNICODE
// is not defined, there's no need for std:wstring, so STD_WSTRING will
// be defined as std::string.
// 
// On HP-UX, the std::wstring and std::string classes cause problems if
// exceptions are thrown.  The NQStdWString and NQStdString classes are
// a work-around.  They are effectively subsets of std::wstring and std::string
// and can be used just like those classes
//
//-------------------------------------------------------------------------------

#if defined(HPUX)
    #if defined(_UNICODE)
        #define STD_WSTRING    NQStdWString
    #else
        #define STD_WSTRING    NQStdString
    #endif

    #define STD_STRING         NQStdString
    #define STD_RUNTIME_ERROR  std::runtime_error
    #define STD_AUTO_PTR       std::auto_ptr
    #define STD_LIST           std::list
    #define STD_VECTOR         std::vector
    #define STD_MAP            std::map
#else
    #if defined(_UNICODE)
        #define STD_WSTRING    std::wstring
    #else
        #define STD_WSTRING    std::string
    #endif

    #define STD_STRING         std::string
    #define STD_RUNTIME_ERROR  std::runtime_error
    #define STD_AUTO_PTR       std::auto_ptr
    #define STD_LIST           std::list
    #define STD_VECTOR         std::vector
    #define STD_MAP            std::map
#endif // defined(HPUX)


//-------------------------------------------------------------------------------
//
// The following #defines allow the code to be either ASCII-based or 
// UNICODE-based, depending on whether the _UNICODE preprocessor symbol
// is defined.
//
//-------------------------------------------------------------------------------

#if defined(WIN32)
    #include <stdlib.h>
    #include <string.h>
    #include <tchar.h>
#else
    #if defined(_UNICODE)
        #define _TCHAR  wchar_t
        #define _T(X)   L ## X
    #else
        #define _TCHAR  char
        #define _T(X)   X
    #endif // defined(_UNICODE)
#endif // defined(WIN32)


#if defined(HPUX)
//-------------------------------------------------------------------------------
//
// On HP-UX, the std::wstring and std::string classes cause problems if
// exceptions are thrown.  The NQStdWString and NQStdString classes are
// a work-around.  They are effectively subsets of std::wstring and std::string
// and can be used just like those classes
//
//-------------------------------------------------------------------------------

#include <stddef.h>

class NQStdString
{
public:
    NQStdString();
    NQStdString(const char * str);
    NQStdString(const NQStdString & str);
    virtual ~ NQStdString();

    NQStdString & operator=(const char * rhs);
    NQStdString & operator=(const NQStdString & rhs);
    NQStdString & assign(const char * rhs);
    NQStdString & assign(const NQStdString & rhs);

    NQStdString & operator+=(const char * str);
    NQStdString & operator+=(const NQStdString & str);
    NQStdString & append(const char * str);
    NQStdString & append(const NQStdString & str);

    bool operator<(const NQStdString & other)  const;
    bool operator<=(const NQStdString & other) const;
    bool operator>(const NQStdString & other)  const;
    bool operator>=(const NQStdString & other) const;
    bool operator==(const NQStdString & other) const;
    bool operator!=(const NQStdString & other) const;

    size_t capacity() const;
    size_t length() const;
    size_t size() const;

    const char * c_str() const;

    void reserve(size_t n);

private:
    void Initialize(const char * str, bool bMakeCopy = true);
    void Reset(bool bHardReset = false);

    char *  m_string;
    size_t  m_capacity;
    size_t  m_length;
};

#if defined(_UNICODE)
class NQStdWString
{
public:
    NQStdWString();
    NQStdWString(const wchar_t * str);
    NQStdWString(const NQStdWString & str);
    virtual ~ NQStdWString();

    NQStdWString & operator=(const wchar_t * rhs);
    NQStdWString & operator=(const NQStdWString & rhs);
    NQStdWString & assign(const wchar_t * rhs);
    NQStdWString & assign(const NQStdWString & rhs);

    NQStdWString & operator+=(const wchar_t * str);
    NQStdWString & operator+=(const NQStdWString & str);
    NQStdWString & append(const wchar_t * str);
    NQStdWString & append(const NQStdWString & str);

    bool operator<(const NQStdWString & other)  const;
    bool operator<=(const NQStdWString & other) const;
    bool operator>(const NQStdWString & other)  const;
    bool operator>=(const NQStdWString & other) const;
    bool operator==(const NQStdWString & other) const;
    bool operator!=(const NQStdWString & other) const;

    size_t capacity() const;
    size_t length() const;
    size_t size() const;

    const wchar_t * c_str() const;

    void reserve(size_t n);

private:
    void Initialize(const wchar_t * str, bool bMakeCopy = true);
    void Reset(bool bHardReset = false);

    wchar_t *  m_string;
    size_t     m_capacity;
    size_t     m_length;
};
#endif // defined(_UNICODE)
#endif // defined(HPUX)

#endif /* NQPortableTypes_H_INCLUDED */
