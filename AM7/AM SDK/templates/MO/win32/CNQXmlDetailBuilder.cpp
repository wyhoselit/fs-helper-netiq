//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

// CNQXmlDetailBuilder.cpp : Implementation of CNQXmlDetailBuilder
#include "stdafx.h"
#include "NQMOSDK.h"
#include "CNQXmlDetailBuilder.h"
#include "NQAMSDK.h"
#include "NQValueConverter.h"
#include "NQComWrapper.h"
#include <memory>

/////////////////////////////////////////////////////////////////////////////
// CNQXmlDetailBuilder

STDMETHODIMP CNQXmlDetailBuilder::InterfaceSupportsErrorInfo(REFIID riid)
{
	static const IID* arr[] = 
	{
		&IID_INQXmlDetailBuilder
	};
	for (int i=0; i < sizeof(arr) / sizeof(arr[0]); i++)
	{
		if (IsEqualGUID(*arr[i],riid))
			return S_OK;
	}
	return S_FALSE;
}

//-------------------------------------------------------------------------------
//
//  Initialize
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQXmlDetailBuilder::Initialize(
    long         longDetailTable, 
    VARIANT_BOOL boolWriteXmlToFile)
{
    NQ_COMWRAPPER_PROLOG("CNQXmlDetailBuilder::Initialize");

    if (NULL == m_handle) {
        m_handle = 
            (void *) new NQXmlDetailBuilder(
                (NQDetailType) longDetailTable,
                NQ_VARIANT_BOOL_TO_BOOL(boolWriteXmlToFile));

        if (NULL == m_handle) {
            hr = E_OUTOFMEMORY;
        }
    }
    else {
        hr = E_FAIL;
        NQ_COMWRAPPER_ERROR(L"Initialize has already been called.  The object cannot "
              L"be re-initialized.", IID_INQXmlDetailBuilder);
    }

    NQ_COMWRAPPER_EPILOG("CNQXmlDetailBuilder::StartNewTable", IID_INQXmlDetailBuilder);
}

//-------------------------------------------------------------------------------
//
//  StartNewTable
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQXmlDetailBuilder::StartNewTable(
    BSTR strTableName, 
    BSTR strTableUUID, 
    long longTableType, 
    BSTR strDescription, 
    BSTR strExtendedName)
{
    NQ_COMWRAPPER_PROLOG("CNQXmlDetailBuilder::StartNewTable");

    if (NULL != m_handle) {
        NQXmlDetailBuilder * builder = (NQXmlDetailBuilder *) m_handle;
        builder->StartNewTable(
            strTableName,
            strTableUUID,
            (NQTableType) longTableType,
            strDescription,
            strExtendedName,
            NQCALLEDFROM);
    }
    else {
        hr = E_FAIL;
        NQ_COMWRAPPER_ERROR(L"NQXmlDetailBuilder has not been initialized.", IID_INQXmlDetailBuilder);
    }

    NQ_COMWRAPPER_EPILOG("CNQXmlDetailBuilder::StartNewTable", IID_INQXmlDetailBuilder);
}

//-------------------------------------------------------------------------------
//
//  FinishTable
//
//-------------------------------------------------------------------------------

STDMETHODIMP CNQXmlDetailBuilder::FinishTable()
{
    NQ_COMWRAPPER_PROLOG("CNQXmlDetailBuilder::FinishTable");

    if (NULL != m_handle) {
        NQXmlDetailBuilder * builder = (NQXmlDetailBuilder *) m_handle;
        builder->FinishTable(NQCALLEDFROM);
    }
    else {
        hr = E_FAIL;
        NQ_COMWRAPPER_ERROR(L"NQXmlDetailBuilder has not been initialized.", IID_INQXmlDetailBuilder);
    }

    NQ_COMWRAPPER_EPILOG("CNQXmlDetailBuilder::FinishTable", IID_INQXmlDetailBuilder);
}

//-------------------------------------------------------------------------------
//
//  AddColumnDefinition
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQXmlDetailBuilder::AddColumnDefinition(
    BSTR    strColumnName, 
    int     intColumnType, 
    int     intMaxLength, 
    VARIANT varMaxValue, 
    VARIANT varMinValue, 
    int     intKey, 
    int     intNumberOfDecimalPlaces)
{
    NQ_COMWRAPPER_PROLOG("CNQXmlDetailBuilder::AddColumnDefinition");

    if (NULL != m_handle) {
        if (VT_ERROR == varMaxValue.vt) {
            VariantClear(&varMaxValue);
        }

        if (VT_ERROR == varMinValue.vt) {
            VariantClear(&varMinValue);
        }

        NQValueConverter convertMax(&varMaxValue);
        NQValueConverter convertMin(&varMinValue);

        std::auto_ptr<NQValue> maxValue(convertMax.AsNQValue());
        std::auto_ptr<NQValue> minValue(convertMin.AsNQValue());

        NQXmlDetailBuilder * builder = (NQXmlDetailBuilder *) m_handle;
        builder->AddColumnDefinition(
            strColumnName,
            (NQCellType) intColumnType,
            (unsigned long) intMaxLength,
            maxValue.get(),
            minValue.get(),
            (unsigned long) intKey,
            (unsigned long) intNumberOfDecimalPlaces,
            NQCALLEDFROM);
    }
    else {
        hr = E_FAIL;
        NQ_COMWRAPPER_ERROR(L"NQXmlDetailBuilder has not been initialized.", IID_INQXmlDetailBuilder);
    }

    NQ_COMWRAPPER_EPILOG("CNQXmlDetailBuilder::AddColumnDefinition", IID_INQXmlDetailBuilder);
}

//-------------------------------------------------------------------------------
//
//  AddRowDefinition
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQXmlDetailBuilder::AddRowDefinition(
    BSTR    strRowName, 
    int     intRowType, 
    int     intMaxLength, 
    VARIANT varMaxValue, 
    VARIANT varMinValue, 
    int     intKey, 
    int     intNumberOfDecimalPlaces)
{
    NQ_COMWRAPPER_PROLOG("CNQXmlDetailBuilder::AddRowDefinition");

    if (NULL != m_handle) {
        if (VT_ERROR == varMaxValue.vt) {
            VariantClear(&varMaxValue);
        }

        if (VT_ERROR == varMinValue.vt) {
            VariantClear(&varMinValue);
        }

        NQValueConverter convertMax(&varMaxValue);
        NQValueConverter convertMin(&varMinValue);

        std::auto_ptr<NQValue> maxValue(convertMax.AsNQValue());
        std::auto_ptr<NQValue> minValue(convertMin.AsNQValue());

        NQXmlDetailBuilder * builder = (NQXmlDetailBuilder *) m_handle;
        builder->AddRowDefinition(
            strRowName,
            (NQCellType) intRowType,
            (unsigned long) intMaxLength,
            maxValue.get(),
            minValue.get(),
            (unsigned long) intKey,
            (unsigned long) intNumberOfDecimalPlaces,
            NQCALLEDFROM);
    }
    else {
        hr = E_FAIL;
        NQ_COMWRAPPER_ERROR(L"NQXmlDetailBuilder has not been initialized.", IID_INQXmlDetailBuilder);
    }

    NQ_COMWRAPPER_EPILOG("CNQXmlDetailBuilder::AddRowDefinition", IID_INQXmlDetailBuilder);
}

//-------------------------------------------------------------------------------
//
//  StartRow
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQXmlDetailBuilder::StartRow()
{
    NQ_COMWRAPPER_PROLOG("CNQXmlDetailBuilder::StartRow");

    if (NULL != m_handle) {
        NQXmlDetailBuilder * builder = (NQXmlDetailBuilder *) m_handle;
        builder->StartRow(NQCALLEDFROM);
    }
    else {
        hr = E_FAIL;
        NQ_COMWRAPPER_ERROR(L"NQXmlDetailBuilder has not been initialized.", IID_INQXmlDetailBuilder);
    }

    NQ_COMWRAPPER_EPILOG("CNQXmlDetailBuilder::StartRow", IID_INQXmlDetailBuilder);
}

//-------------------------------------------------------------------------------
//
//  StartColumn
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQXmlDetailBuilder::StartColumn()
{
    NQ_COMWRAPPER_PROLOG("CNQXmlDetailBuilder::StartColumn");

    if (NULL != m_handle) {
        NQXmlDetailBuilder * builder = (NQXmlDetailBuilder *) m_handle;
        builder->StartColumn(NQCALLEDFROM);
    }
    else {
        hr = E_FAIL;
        NQ_COMWRAPPER_ERROR(L"NQXmlDetailBuilder has not been initialized.", IID_INQXmlDetailBuilder);
    }

    NQ_COMWRAPPER_EPILOG("CNQXmlDetailBuilder::StartColumn", IID_INQXmlDetailBuilder);
}

//-------------------------------------------------------------------------------
//
//  FinishRow
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQXmlDetailBuilder::FinishRow()
{
    NQ_COMWRAPPER_PROLOG("CNQXmlDetailBuilder::FinishRow");

    if (NULL != m_handle) {
        NQXmlDetailBuilder * builder = (NQXmlDetailBuilder *) m_handle;
        builder->FinishRow();
    }
    else {
        hr = E_FAIL;
        NQ_COMWRAPPER_ERROR(L"NQXmlDetailBuilder has not been initialized.", IID_INQXmlDetailBuilder);
    }

    NQ_COMWRAPPER_EPILOG("CNQXmlDetailBuilder::FinishRow", IID_INQXmlDetailBuilder);
}

//-------------------------------------------------------------------------------
//
//  FinishColumn
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQXmlDetailBuilder::FinishColumn()
{
    NQ_COMWRAPPER_PROLOG("CNQXmlDetailBuilder::FinishColumn");

    if (NULL != m_handle) {
        NQXmlDetailBuilder * builder = (NQXmlDetailBuilder *) m_handle;
        builder->FinishColumn(NQCALLEDFROM);
    }
    else {
        hr = E_FAIL;
        NQ_COMWRAPPER_ERROR(L"NQXmlDetailBuilder has not been initialized.", IID_INQXmlDetailBuilder);
    }

    NQ_COMWRAPPER_EPILOG("CNQXmlDetailBuilder::FinishColumn", IID_INQXmlDetailBuilder);
}

//-------------------------------------------------------------------------------
//
//  AddCell
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQXmlDetailBuilder::AddCell(
    VARIANT varValue, 
    BSTR    strStyle)
{
    NQ_COMWRAPPER_PROLOG("CNQXmlDetailBuilder::AddCell");

    if (NULL != m_handle) {
        NQValueConverter convertValue(&varValue);

        std::auto_ptr<NQValue> value(convertValue.AsNQValue());
        const wchar_t * pStyle = NULL;

        if (wcslen(strStyle) > 0) {
            pStyle = strStyle;
        }

        NQXmlDetailBuilder * builder = (NQXmlDetailBuilder *) m_handle;
        builder->AddCell(
            value.get(),
            pStyle,
            NQCALLEDFROM);
    }
    else {
        hr = E_FAIL;
        NQ_COMWRAPPER_ERROR(L"NQXmlDetailBuilder has not been initialized.", IID_INQXmlDetailBuilder);
    }

    NQ_COMWRAPPER_EPILOG("CNQXmlDetailBuilder::AddCell", IID_INQXmlDetailBuilder);
}

//-------------------------------------------------------------------------------
//
//  AsXml
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQXmlDetailBuilder::AsXml(
    VARIANT *strXmlString)
{
    NQ_COMWRAPPER_PROLOG("CNQXmlDetailBuilder::AsXml");

    VariantClear(strXmlString);

    if (NULL != m_handle) {
        NQXmlDetailBuilder * builder = (NQXmlDetailBuilder *) m_handle;
        std::wstring xml = builder->AsXml(NQCALLEDFROM);

        strXmlString->vt = VT_BSTR;
        strXmlString->bstrVal = SysAllocString(xml.c_str());

        if (NULL == strXmlString->bstrVal) {
            VariantClear(strXmlString);
            hr = E_OUTOFMEMORY;
        }
    }
    else {
        hr = E_FAIL;
        NQ_COMWRAPPER_ERROR(L"NQXmlDetailBuilder has not been initialized.", IID_INQXmlDetailBuilder);
    }

    NQ_COMWRAPPER_EPILOG("CNQXmlDetailBuilder::AsXml", IID_INQXmlDetailBuilder);
}

//-------------------------------------------------------------------------------
//
//  GetXmlFileName
//
//-------------------------------------------------------------------------------

STDMETHODIMP 
CNQXmlDetailBuilder::GetXmlFileName(
    VARIANT *strXmlFileName)
{
    NQ_COMWRAPPER_PROLOG("CNQXmlDetailBuilder::GetXmlFileName");

    VariantClear(strXmlFileName);

    if (NULL != m_handle) {
        NQXmlDetailBuilder * builder = (NQXmlDetailBuilder *) m_handle;
        std::wstring filename = builder->GetXmlFileName(NQCALLEDFROM);

        strXmlFileName->vt = VT_BSTR;
        strXmlFileName->bstrVal = SysAllocString(filename.c_str());

        if (NULL == strXmlFileName->bstrVal) {
            VariantClear(strXmlFileName);
            hr = E_OUTOFMEMORY;
        }
    }
    else {
        hr = E_FAIL;
        NQ_COMWRAPPER_ERROR(L"NQXmlDetailBuilder has not been initialized.", IID_INQXmlDetailBuilder);
    }

    NQ_COMWRAPPER_EPILOG("CNQXmlDetailBuilder::GetXmlFileName", IID_INQXmlDetailBuilder);
}

//-------------------------------------------------------------------------------
//
//  FinalRelease
//
//-------------------------------------------------------------------------------

void CNQXmlDetailBuilder::FinalRelease()
{
    if (NULL != m_handle) {
        try {
            delete ((NQXmlDetailBuilder *) m_handle);
        }
        catch (...) {
        }
    }
}
