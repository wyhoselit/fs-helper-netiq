//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#include "stdafx.h"

#if ! defined(UNICODE)
#define UNICODE
#endif

#if ! defined(_UNICODE)
#error This file requires _UNICODE
#endif

#pragma warning (push, 3)

#include "NQMOSDK.h"
#include "NQValueConverter.h"
#include "NQCallStack.h"
#include "NQDebugUtilities.h"
#include "NQExceptions.h"
#include <memory>
#include "NQPortableTypes.h"
#include "CNQDatetimeValue.h"
#include "CNQTimeValue.h"
#include "CNQIPAddressValue.h"
#include "CNQOIDValue.h"
#include "CNQOctetStringValue.h"
#include "CNQCounter64Value.h"
#include "NQStringUtilities.h"

#include "scrrun.tlh"

#pragma warning (push, 3)

//-------------------------------------------------------------------------------
// 
// NQValueConverter::NQValueConverter - Constructor
//
// Parameters:
// - value
//     A pointer to an NQValue object.
//
// Notes
//   The NQValueConverter object does not assumes ownership of the
//   NQValue object.  The caller should not delete it until after the
//   NQValueConverter object has been deleted.
//
//-------------------------------------------------------------------------------

NQValueConverter::NQValueConverter(
    const NQValue * value) :

    m_nqValue(value),
    m_bNQValueSet(true),
    m_variant(NULL),
    m_bVariantSet(false)
{
    NQCALLSTACK("NQValueConverter::NQValueConverter (NQValue *)");

    NQASSERT(NULL != m_nqValue);
}

//-------------------------------------------------------------------------------
//
// NQValueConverter::NQValueConverter - Constructor
//
// Parameters:
// - value
//     A pointer to a VARIANT.
//
// Notes:  
//   The NQValueConverter object does not assumes ownership of the
//   VARIANT.  The caller should not delete it until after the
//   NQValueConverter object has been deleted.
//
//-------------------------------------------------------------------------------

NQValueConverter::NQValueConverter(
    const VARIANT * value) :

    m_nqValue(NULL),
    m_bNQValueSet(false),
    m_variant(value),
    m_bVariantSet(true)
{
    NQCALLSTACK("NQValueConverter::NQValueConverter (VARIANT *)");

    NQASSERT(NULL != m_variant);
}

//-------------------------------------------------------------------------------
//
// NQValueConverter::~NQValueConverter - Destructor
//
//-------------------------------------------------------------------------------

NQValueConverter::~NQValueConverter()
{
}

//-------------------------------------------------------------------------------
//
// NQValueConverter::AsNQValue - From VARIANT * to NQValue *
//
//-------------------------------------------------------------------------------

NQValue *
NQValueConverter::AsNQValue()
{
    NQCALLSTACK("NQValueConverter::AsNQValue");

    NQASSERT(m_bVariantSet);

    NQValue * retval = NULL;

    switch (m_variant->vt) {
    case VT_EMPTY:
    case VT_NULL:
        retval = NQValue::NewValue();
        break;

    case VT_I4:
    case VT_UI4:
        retval = NQValue::NewValue((long) m_variant->lVal);
        break;

    case VT_I2:
    case VT_UI2:
        retval = NQValue::NewValue((int) m_variant->iVal);
        break;

    case VT_INT:
    case VT_UINT:
        retval = NQValue::NewValue((int) m_variant->intVal);
        break;

    case VT_R4:
        retval = NQValue::NewValue((double) m_variant->fltVal);
        break;

    case VT_R8:
        retval = NQValue::NewValue((double) m_variant->dblVal);
        break;

    case VT_BOOL:
        retval = NQValue::NewValue((bool) ( (m_variant->boolVal != 0) ? true : false));
        break;

    case VT_BSTR:
        retval = NQValue::NewValue(m_variant->bstrVal);
        break;

    case VT_DISPATCH:
        {
            IDictionary * pIDictionary = NULL;
            m_variant->pdispVal->QueryInterface(IID_IDictionary, reinterpret_cast<void **> (&pIDictionary));

            if (NULL != pIDictionary) {
                long numKeys = 0;

                pIDictionary->get_Count(&numKeys);

                CComVariant keysArray;
                pIDictionary->Keys(&keysArray);

                VARIANT * keys = (VARIANT *) keysArray.parray->pvData;

                NQMapValue * map = NQMapValue::NewValue();

                for (long ix = 0; ix < numKeys; ix++) {
                    NQValueConverter convertKey(&keys[ix]);

                    CComVariant value;

                    pIDictionary->get_Item(&keys[ix], &value);

                    NQValueConverter convertValue(&value);

                    STD_AUTO_PTR<NQValue> keyPtr(convertKey.AsNQValue());

                    map->AddElement(
                        keyPtr.get()->AsString().c_str(),
                        convertValue.AsNQValue(),
                        NQCALLEDFROM);
                }

                pIDictionary->Release();

                retval = map;

                return retval;
            }

            INQOIDValue * pIOID = NULL;
            m_variant->pdispVal->QueryInterface(IID_INQOIDValue, reinterpret_cast<void **> (&pIOID));

            if (NULL != pIOID) {
                CComVariant oid;
                pIOID->AsString(&oid);
                pIOID->Release();

                retval = NQOIDValue::NewValue(oid.bstrVal);

                return retval;
            }

            INQOctetStringValue * pIOctetString = NULL;
            m_variant->pdispVal->QueryInterface(IID_INQOctetStringValue, reinterpret_cast<void **> (&pIOctetString));

            if (NULL != pIOctetString) {
                CComVariant octetString;
                pIOctetString->GetOctets(&octetString);
                pIOctetString->Release();

                SAFEARRAY * psa = octetString.parray;
                unsigned char * octetArray;
                SafeArrayAccessData(psa, (void **) &octetArray);

                unsigned int length = (unsigned int) psa->rgsabound->cElements;

                retval = NQOctetStringValue::NewValue(octetArray, length);
                
                SafeArrayUnaccessData(psa);

                return retval;
            }

            INQIPAddressValue * pIIPAddress = NULL;
            m_variant->pdispVal->QueryInterface(IID_INQIPAddressValue, reinterpret_cast<void **> (&pIIPAddress));

            if (NULL != pIIPAddress) {
                CComVariant ipAddress;
                pIIPAddress->AsString(&ipAddress);
                pIIPAddress->Release();

                retval = NQIPAddressValue::NewValue(ipAddress.bstrVal);
                
                return retval;
            }

            INQDatetimeValue * pIDatetime = NULL;
            m_variant->pdispVal->QueryInterface(IID_INQDatetimeValue, reinterpret_cast<void **> (&pIDatetime));

            if (NULL != pIDatetime) {
                CComVariant asString;

                pIDatetime->AsString(&asString);
                pIDatetime->Release();

                NQASSERT(VT_BSTR == asString.vt);

                retval = NQValue::NewDatetimeValue(asString.bstrVal);

                return retval;
            }

            INQTimeValue * pITime = NULL;
            m_variant->pdispVal->QueryInterface(IID_INQTimeValue, reinterpret_cast<void **> (&pITime));

            if (NULL != pITime) {
                CComVariant hours;
                CComVariant minutes;
                CComVariant seconds;

                pITime->GetHourMinSec(&hours, &minutes, &seconds);
                pITime->Release();

                NQTimeType timeValue;

                timeValue.hours   = (unsigned char) hours.lVal;
                timeValue.minutes = (unsigned char) minutes.lVal;
                timeValue.seconds = (unsigned char) seconds.lVal;

                retval = NQValue::NewTimeValue(&timeValue);

                return retval;
            }

            INQCounter64Value * pICounter64 = NULL;
            m_variant->pdispVal->QueryInterface(IID_INQCounter64Value, reinterpret_cast<void **> (&pICounter64));

            if (NULL != pICounter64) {
                CComVariant asString;
                pICounter64->AsString(&asString);
                pICounter64->Release();

                STD_WSTRING stringVal = asString.bstrVal;
                NQCounter64 counter64Val = (NQCounter64) _atoi64(NQ_UNICODE_TO_ASCII(stringVal));

                retval = NQValue::NewValue(counter64Val);

                return retval;
            }

            NQASSERT_WITHDATA(
                false,
                SetData(_T("Unrecognized type of IDispatch *")));
        }
        break;

    case VT_ARRAY | VT_BSTR:
        {
            SAFEARRAY * psa = m_variant->parray;
            BSTR * strArray;
            SafeArrayAccessData(psa, (void **) &strArray);

            NQListValue * list = NQListValue::NewValue();

            for (unsigned int ix = 0; ix < psa->rgsabound->cElements; ix++) {
                list->AddElement(NQValue::NewValue(strArray[ix]), NQCALLEDFROM);
            }

            SafeArrayUnaccessData(psa);

            retval = list;
        }
        break;

    case VT_ARRAY | VT_VARIANT:
        {
            SAFEARRAY * psa = m_variant->parray;
            VARIANT * varArray;
            SafeArrayAccessData(psa, (void **) &varArray);

            NQListValue * list = NQListValue::NewValue();

            for (unsigned int ix = 0; ix < psa->rgsabound->cElements; ix++) {
                NQValueConverter convertValue(&varArray[ix]);
                list->AddElement(convertValue.AsNQValue(), NQCALLEDFROM);
            }

            SafeArrayUnaccessData(psa);

            retval = list;
        }
        break;

    case VT_BYREF | VT_EMPTY:
        retval = NULL;
        break;

    case VT_BYREF | VT_I4:
    case VT_BYREF | VT_UI4:
        retval = NQValue::NewValue((long) *(m_variant->plVal));
        break;

    case VT_BYREF | VT_I2:
    case VT_BYREF | VT_UI2:
        retval = NQValue::NewValue((int) *(m_variant->piVal));
        break;

    case VT_BYREF | VT_INT:
    case VT_BYREF | VT_UINT:
        retval = NQValue::NewValue((int) *(m_variant->pintVal));
        break;

    case VT_BYREF | VT_R4:
        retval = NQValue::NewValue((double) *(m_variant->pfltVal));
        break;

    case VT_BYREF | VT_R8:
        retval = NQValue::NewValue((double) *(m_variant->pdblVal));
        break;

    case VT_BYREF | VT_BOOL:
        retval = NQValue::NewValue((bool) ( (*(m_variant->pboolVal) != 0) ? true : false));
        break;

    case VT_BYREF | VT_BSTR:
        retval = NQValue::NewValue(*(m_variant->bstrVal));
        break;

    case VT_BYREF | VT_VARIANT:
        {
            NQValueConverter convertValue(m_variant->pvarVal);
            retval = convertValue.AsNQValue();
        }
        break;

    case VT_BYREF | VT_DISPATCH:
        {
            VARIANT temp;
            temp.vt = VT_DISPATCH;
            temp.pdispVal = *(m_variant->ppdispVal);
            NQValueConverter convertValue(&temp);
            retval = convertValue.AsNQValue();
        }
        break;

    case VT_BYREF | VT_ARRAY | VT_BSTR:
        {
            SAFEARRAY * psa = *(m_variant->pparray);
            BSTR * strArray;
            SafeArrayAccessData(psa, (void **) &strArray);

            NQListValue * list = NQListValue::NewValue();

            for (unsigned int ix = 0; ix < psa->rgsabound->cElements; ix++) {
                list->AddElement(NQValue::NewValue(strArray[ix]), NQCALLEDFROM);
            }

            SafeArrayUnaccessData(psa);

            retval = list;
        }
        break;

    case VT_BYREF | VT_ARRAY | VT_VARIANT:
        {
            SAFEARRAY * psa = *(m_variant->pparray);
            VARIANT * varArray;
            SafeArrayAccessData(psa, (void **) &varArray);

            NQListValue * list = NQListValue::NewValue();

            for (unsigned int ix = 0; ix < psa->rgsabound->cElements; ix++) {
                NQValueConverter convertValue(&varArray[ix]);
                list->AddElement(convertValue.AsNQValue(), NQCALLEDFROM);
            }

            SafeArrayUnaccessData(psa);

            retval = list;
        }
        break;

    default:
        NQASSERT_WITHDATA(
            false,
            SetData(L"Unsupported VARIANT type: %u", m_variant->vt));
        break;
    }

    return retval;
}

//-------------------------------------------------------------------------------
//
// NQValueConverter::AsVARIANT - From NQValue * to VARIANT *
//
//-------------------------------------------------------------------------------

void
NQValueConverter::AsVARIANT(
    VARIANT * target)
{
    NQCALLSTACK("NQValueConverter::AsVARIANT");

    NQASSERT(m_bNQValueSet);

    VariantClear(target);
    VariantInit(target);

    switch (m_nqValue->type) {
    case NQ_UNDEFINED:
        target->vt = VT_EMPTY;
        break;

    case NQ_BOOLEAN:
        target->vt = VT_BOOL;
        target->boolVal = (VARIANT_BOOL) ( m_nqValue->value.boolVal ? -1 : 0 );
        break;

    case NQ_INTEGER:
        target->vt = VT_I4;
        target->intVal = m_nqValue->value.intVal;
        break;

    case NQ_LONG:
        target->vt = VT_I4;
        target->lVal = m_nqValue->value.longVal;
        break;

    case NQ_UNSIGNED:
        target->vt = VT_R8;
        target->dblVal = (double) m_nqValue->value.unsignedVal;
        break;

    case NQ_DOUBLE:
        target->vt = VT_R8;
        target->dblVal = m_nqValue->value.doubleVal;
        break;

    case NQ_STRING:
        target->vt = VT_BSTR;
        target->bstrVal = SysAllocString(m_nqValue->value.stringVal);
        if (NULL == target->bstrVal) {
            NQINSUFFICIENT_MEMORY();
        }
        break;

    case NQ_COUNTER64:
        {
            VariantClear(target);

            CComObject<CNQCounter64Value> * comObject;
            HRESULT hr = CComObject<CNQCounter64Value>::CreateInstance(&comObject);

            NQASSERT_WITHDATA(
                ! FAILED(hr),
                SetData(_T("hr = %d"), hr));

            comObject->InternalSetValue(m_nqValue->value.counter64Val);

            IDispatch * pIDisp = NULL;
            comObject->QueryInterface(IID_INQCounter64Value, reinterpret_cast<void **> (&pIDisp));
            target->vt = VT_DISPATCH;
            target->pdispVal = pIDisp;
        }
        break;

    case NQ_TIME:
        {
            VariantClear(target);

            CComObject<CNQTimeValue> * comObject;
            HRESULT hr = CComObject<CNQTimeValue>::CreateInstance(&comObject);

            NQASSERT_WITHDATA(
                ! FAILED(hr),
                SetData(_T("hr = %d"), hr));

            comObject->SetValue(
                m_nqValue->value.timeVal.hours,
                m_nqValue->value.timeVal.minutes,
                m_nqValue->value.timeVal.seconds);

            IDispatch * pIDisp = NULL;
            comObject->QueryInterface(IID_INQTimeValue, reinterpret_cast<void **> (&pIDisp));
            target->vt = VT_DISPATCH;
            target->pdispVal = pIDisp;
        }
        break;

    case NQ_DATETIME:
        {
            VariantClear(target);

            CComObject<CNQDatetimeValue> * comObject;
            HRESULT hr = CComObject<CNQDatetimeValue>::CreateInstance(&comObject);

            NQASSERT_WITHDATA(
                ! FAILED(hr),
                SetData(_T("hr = %d"), hr));

            _bstr_t strDatetime = m_nqValue->AsString().c_str();
            comObject->SetValue(strDatetime);
            IDispatch * pIDisp = NULL;
            comObject->QueryInterface(IID_INQDatetimeValue, reinterpret_cast<void **> (&pIDisp));
            target->vt = VT_DISPATCH;
            target->pdispVal = pIDisp;
        }
        break;

    case NQ_IPADDRESS:
        {
            VariantClear(target);

            CComObject<CNQIPAddressValue> * comObject;
            HRESULT hr = CComObject<CNQIPAddressValue>::CreateInstance(&comObject);

            NQASSERT_WITHDATA(
                ! FAILED(hr),
                SetData(_T("hr = %d"), hr));

            CComVariant strIPAddress = m_nqValue->AsString().c_str();
            comObject->SetValue(strIPAddress);
            IDispatch * pIDisp = NULL;
            comObject->QueryInterface(IID_INQIPAddressValue, reinterpret_cast<void **> (&pIDisp));
            target->vt = VT_DISPATCH;
            target->pdispVal = pIDisp;
        }
        break;

    case NQ_OID:
        {
            VariantClear(target);

            CComObject<CNQOIDValue> * comObject;
            HRESULT hr = CComObject<CNQOIDValue>::CreateInstance(&comObject);

            NQASSERT_WITHDATA(
                ! FAILED(hr),
                SetData(_T("hr = %d"), hr));

            CComVariant strOID = m_nqValue->AsString().c_str();
            comObject->SetValue(strOID);
            IDispatch * pIDisp = NULL;
            comObject->QueryInterface(IID_INQOIDValue, reinterpret_cast<void **> (&pIDisp));
            target->vt = VT_DISPATCH;
            target->pdispVal = pIDisp;
        }
        break;

    case NQ_OCTETSTRING:
        {
            VariantClear(target);

            CComObject<CNQOctetStringValue> * comObject;
            HRESULT hr = CComObject<CNQOctetStringValue>::CreateInstance(&comObject);

            NQASSERT_WITHDATA(
                ! FAILED(hr),
                SetData(_T("hr = %d"), hr));

            CComVariant strOctetString = m_nqValue->AsString().c_str();
            comObject->SetValue(strOctetString);
            IDispatch * pIDisp = NULL;
            comObject->QueryInterface(IID_INQOctetStringValue, reinterpret_cast<void **> (&pIDisp));
            target->vt = VT_DISPATCH;
            target->pdispVal = pIDisp;
        }
        break;

    case NQ_LIST:
        {
            VariantClear(target);
           
            unsigned int numElements = ((NQListValue *) m_nqValue)->GetNumberOfElements(NQCALLEDFROM);

            SAFEARRAY * psa;
            SAFEARRAYBOUND bounds = { numElements, 0 };

            psa = SafeArrayCreate(VT_VARIANT, 1, &bounds);
            
            VARIANT * varArray;
            SafeArrayAccessData(psa, (void **) &varArray);

            for (unsigned int ix = 0; ix < numElements; ix++) {
                NQValue * element = ((NQListValue *) m_nqValue)->GetElement(ix, NQCALLEDFROM);

                NQValueConverter convertValue(element);

                VariantInit(&varArray[ix]);

                convertValue.AsVARIANT(&varArray[ix]);
            }
            
            SafeArrayUnaccessData(psa);
            
            target->vt = VT_ARRAY | VT_VARIANT;
            target->parray = psa;
        }
        break;

    case NQ_MAP:
        {
            VariantClear(target);

            IDictionaryPtr pValue(__uuidof(Dictionary));
            CComVariant dictionaryKey;
            CComVariant dictionaryValue;

            NQStringList keys;
            ((NQMapValue *) m_nqValue)->GetKeys(keys, NQCALLEDFROM);

            unsigned int numKeys = keys.GetNumberOfElements();

            for (unsigned int ix = 0; ix < numKeys; ix++) {
                const std::wstring & key = keys.GetElement(ix, NQCALLEDFROM);
                NQValue * value = ((NQMapValue *) m_nqValue)->GetElement(key, NQCALLEDFROM);

                NQValueConverter convertValue(value);

                dictionaryKey = key.c_str();
                convertValue.AsVARIANT(&dictionaryValue);

                pValue->Add(&dictionaryKey, &dictionaryValue);
            }

            IDispatch * pIDisp = NULL;
            pValue->QueryInterface(IID_IDictionary, reinterpret_cast<void **> (&pIDisp));
            target->vt = VT_DISPATCH;
            target->pdispVal = pIDisp;
        }
        break;

    default:
        NQASSERT_FALSE();
    }
}

#pragma warning (pop)
