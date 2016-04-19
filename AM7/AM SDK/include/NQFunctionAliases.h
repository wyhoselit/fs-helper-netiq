//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef NQFunctionAliases_H_INCLUDED
#define NQFunctionAliases_H_INCLUDED

#if defined(_UNICODE)

//-------------------------------------------------------------------------------
//
// Aliases for string functions that work on Unicode strings
//
//-------------------------------------------------------------------------------

#define _tfopen     wfopen
#define _fgetts     fgetws

#define _tprintf    wprintf
#define _ftprintf   fwprintf
#define _stprintf   swprintf
#define _sntprintf  snwprintf
#define _vtprintf   VWPRINTF
#define _vftprintf  VFWPRINTF
#define _vstprintf  vswprintf
#define _vsntprintf vsnwprintf
#define _stscanf    swscanf

#define _tcstod     wcstod
#define _tcstol     wcstol
#define _tcstoul    wcstoul

#define _ttoi       WTOI
#define _ttol       WTOL

#define _tcscat     wcscat
#define _tcschr     wcschr
#define _tcscpy     wcscpy
#define _tcscspn    wcscspn
#define _tcsdup     wcsdup
#define _tcslen     wcslen
#define _tcsncat    wcsncat
#define _tcsncpy    wcsncpy
#define _tcspbrk    wcspbrk
#define _tcsrchr    wcsrchr
#define _tcsspn     wcsspn
#define _tcsstr     wcsstr
#define _tcstok     wcstok
#define _tcscmp     wcscmp
#define _tcsicmp    wcsicmp
#define _tcsnccmp   wcsncmp
#define _tcsncmp    wcsncmp
#define _tcscoll    wcscoll
#define _tcsxfrm    wcsxfrm

#define _tcsftime   wcsftime

#define _tsetlocale _wsetlocale

#define _istalnum   iswalnum
#define _istalpha   iswalpha
#define _istascii   iswascii
#define _istcntrl   iswcntrl
#define _istdigit   iswdigit
#define _istgraph   iswgraph
#define _istlower   iswlower
#define _istprint   iswprint
#define _istpunct   iswpunct
#define _istspace   iswspace
#define _istupper   iswupper
#define _istxdigit  iswxdigit
#define _totupper   towupper
#define _totlower   towlower


#else   /* ! defined(_UNICODE) */

//-------------------------------------------------------------------------------
//
// Aliases for string functions that work on ASCII strings
//
//-------------------------------------------------------------------------------

#define _tfopen     fopen
#define _fgetts     fgets

#define _tprintf    printf
#define _ftprintf   fprintf
#define _stprintf   sprintf
#define _sntprintf  snprintf
#define _vtprintf   vprintf
#define _vftprintf  vfprintf
#define _vstprintf  vsprintf
#define _vsntprintf vsnprintf
#define _stscanf    sscanf

#define _tcstod     strtod
#define _tcstol     strtol
#define _tcstoul    strtoul

#define _ttoi       atoi
#define _ttol       atol

#define _tcscat     strcat
#define _tcschr     strchr
#define _tcscpy     strcpy
#define _tcscspn    strcspn
#define _tcsdup     strdup
#define _tcslen     strlen
#define _tcsncat    strncat
#define _tcsncpy    strncpy
#define _tcspbrk    strpbrk
#define _tcsrchr    strrchr
#define _tcsspn     strspn
#define _tcsstr     strstr
#define _tcstok     strtok
#define _tcscmp     strcmp
#define _tcsicmp    strcasecmp
#define _tcsnccmp   strncmp
#define _tcsncmp    strncmp
#define _tcscoll    strcoll
#define _tcsxfrm    strxfrm

#define _tcsftime   strftime

#define _istalnum   isalnum
#define _istalpha   isalpha
#define _istascii   isascii
#define _istcntrl   iscntrl
#define _istdigit   isdigit
#define _istgraph   isgraph
#define _istlower   islower
#define _istprint   isprint
#define _istpunct   ispunct
#define _istspace   isspace
#define _istupper   isupper
#define _istxdigit  isxdigit
#define _totupper   toupper
#define _totlower   tolower

#endif // defined(_UNICODE)

#endif // #ifndef NQFunctionAliases_H_INCLUDED
