#if _MSC_VER > 1000
#pragma once
#endif // _MSC_VER > 1000

#define STRICT
#ifndef _WIN32_WINNT
#define _WIN32_WINNT 0x0400
#endif
//#define _ATL_APARTMENT_THREADED
#define _ATL_FREE_THREADED

#pragma warning(disable: 4278)

#include <atlbase.h>
extern CComModule _Module;
#include <atlcom.h>
#include <windows.h>
#include <tchar.h>
#include "w:\AM_SDK\include\NQCellStyles.h"
#include <stdio.h>

#import "..\NQMOSDK.tlb" named_guids 

using namespace NQMOSDKLib;

#include "scrrun.tlh"

#define NQ_VARIANT_BOOL_TO_BOOL(X)  ( (0 != (X)) ? true : false )
#define NQ_BOOL_TO_VARIANT_BOOL(X)  ( (X) ? -1 : 0 )

static
void
test_XmlDetailBuilder()
{
    INQXmlDetailBuilderPtr pDBI(__uuidof(NQXmlDetailBuilder));
    
    try {
        pDBI->Initialize(0, 0);
        
        _bstr_t title = _T("Fred");
        _bstr_t uuid  = _T("{94711471-8915-45E7-84F8-0CDE6ACAEA61}");
        _bstr_t descr = _T("The first name of Mr. Flintstone");
        _bstr_t extendedName = _T("");
        
        pDBI->StartNewTable(
            title, 
            uuid,
            0,
            descr,
            extendedName);

        CComVariant maxValue;
        CComVariant minValue;
        
        _bstr_t columnName = _T("Mailbox name");
        
        pDBI->AddColumnDefinition(
            columnName,
            0,
            64,
            maxValue,
            minValue,
            0,
            4);
        
        columnName = _T("Size limitation");
        
        pDBI->AddColumnDefinition(
            columnName,
            1,
            0,
            maxValue,
            minValue,
            0,
            4);
        
        columnName = _T("Total size in bytes");
        
        pDBI->AddColumnDefinition(
            columnName,
            2,
            0,
            maxValue,
            minValue,
            0, 
            4);
        
        maxValue = 100.0;
        minValue = 0.00;
        
        columnName = _T("Percentage of total private IS");
        
        pDBI->AddColumnDefinition(
            columnName,
            3,
            0,
            maxValue,
            minValue,
            0, 
            4);
        
        pDBI->StartRow();
        
        CComVariant value;
        _bstr_t style = _T("");
        
        value = L"John Doe";
        pDBI->AddCell(value, style);
        
        value = (VARIANT_BOOL) -1;
        pDBI->AddCell(value, style);
        
        value = (int) 21458;
        pDBI->AddCell(value, style);
        
        value = 10.4;
        style = cssColorRed;
        
        pDBI->AddCell(value, style);
        
        style = _T("");
        
        pDBI->FinishRow();
        pDBI->StartRow();
        
        value = L"Bob Taylor";
        pDBI->AddCell(value, style);
        
        value = (VARIANT_BOOL) 0;
        pDBI->AddCell(value, style);
        
        value = (int) 7153;
        pDBI->AddCell(value, style);
        
        value = 3.47;
        pDBI->AddCell(value, style);
        
        pDBI->FinishRow();
        
        pDBI->FinishTable();
        
        CComVariant xml = pDBI->AsXml();
        
        fwprintf(stderr, L"%s\n", xml.bstrVal);
    }
    catch (_com_error ce) {
        _bstr_t descr = ce.Description();
        fwprintf(stderr, L"==> ERROR: %s\n", (wchar_t *) descr);
    }
}

static
void
test_TreeViewObjectResults()
{
    INQTreeViewObjectResultsPtr pTVOR(__uuidof(NQTreeViewObjectResults));
    INQTreeViewObjectResultsPtr pDOR(__uuidof(NQTreeViewObjectResults));
    
    try {
        _bstr_t propertyName = L"weight";
        CComVariant value;

        value = 175.2;
        pTVOR->SetProperty(propertyName, &value);
        fprintf(stderr, "Successfully set a property\n");
        
        CComVariant retval;

        retval = pTVOR->GetProperty(propertyName);
        fprintf(stderr, "Returned from GetProperty successfully\n");

        if ((VT_R8 == retval.vt) && (175.2 == retval.dblVal)) {
            fprintf(stderr, "GetProperty returned the correct value\n");
        }
        else {
            fprintf(stderr, "==> ERROR: Incorrect return value from GetProperty\n");
        }

        retval = pTVOR->GetNumberOfProperties();
        fprintf(stderr, "Returned from GetNumberOfProperties successfully\n");

        //
        // The constructor for NQTreeViewObjectResults automatically adds
        // default values for the _eventCode property,
        // so there should be 2 properties in the results object.
        //
        if ((VT_I4 == retval.vt) && (2 == retval.lVal)) {
            fprintf(stderr, "GetNumberOfProperties returned the correct value\n");
        }
        else {
            fprintf(stderr, "==> ERROR: Incorrect return value from GetNumberOfProperties\n");
        }

        int numProperties = retval.lVal;

        for (int propertyIndex = 0; propertyIndex < numProperties; propertyIndex++) {
            retval = pTVOR->GetPropertyName(propertyIndex);
            fprintf(stderr, "Returned from GetPropertyName successfully\n");
            fprintf(stderr, "property %d name = %S\n", propertyIndex, retval.bstrVal);
        }

        _bstr_t datastreamName = L"cache hits";
        propertyName = L"_value";

        value = (int) 12345;

        pTVOR->SetDatastreamProperty(datastreamName, propertyName, value);
        fprintf(stderr, "Returned from SetDatastreamProperty successfully\n");

        retval = pTVOR->GetDatastreamProperty(datastreamName, propertyName);
        fprintf(stderr, "Returned from GetDatastreamProperty successfully\n");

        if ((VT_I4 == retval.vt) && (12345 == retval.lVal)) {
            fprintf(stderr, "GetDatastreamProperty returned the correct value\n");
        }
        else {
            fprintf(stderr, "==> ERROR: Incorrect return value from GetDatastreamProperty\n");
        }

        retval = pTVOR->GetNumberOfDatastreams();
        fprintf(stderr, "Returned from GetNumberOfDatastreams successfully\n");

        if ((VT_I4 == retval.vt) && (1 == retval.lVal)) {
            fprintf(stderr, "GetNumberOfDatastreams returned the correct value\n");
        }
        else {
            fprintf(stderr, "==> ERROR: Incorrect return value from GetNumberOfDatastreams\n");
        }

        retval = pTVOR->GetDatastreamName(0);
        fprintf(stderr, "Returned from GetDatastreamName successfully\n");

        if ((VT_BSTR == retval.vt) && (0 == wcscmp(L"cache hits", retval.bstrVal))) {
            fprintf(stderr, "GetDatastreamName returned the correct value\n");
        }
        else {
            fprintf(stderr, "==> ERROR: Incorrect return value from GetDatastreamName\n");
        }

        retval = pTVOR->GetNumberOfDatastreamProperties(datastreamName);
        fprintf(stderr, "Returned from GetNumberOfDatastreamProperties successfully\n");

        if ((VT_I4 == retval.vt) && (1 == retval.lVal)) {
            fprintf(stderr, "GetNumberOfDatastreamProperties returned the correct value\n");
        }
        else {
            fprintf(stderr, "==> ERROR: Incorrect return value from GetNumberOfDatastreamProperties\n");
        }

        retval = pTVOR->GetDatastreamPropertyName(datastreamName, 0);
        fprintf(stderr, "Returned from GetDatastreamProperytName successfully\n");

        pTVOR->SetDatastreamToUndefined(datastreamName);
        fprintf(stderr, "Returned from SetDatastreamToUndefined successfully\n");

        retval = pTVOR->GetNumberOfDatastreams();
        fprintf(stderr, "Returned from GetNumberOfDatastreams successfully\n");

        if ((VT_I4 == retval.vt) && (0 == retval.lVal)) {
            fprintf(stderr, "GetNumberOfDatastreams returned the correct value\n");
        }
        else {
            fprintf(stderr, "==> ERROR: Incorrect return value from GetNumberOfDatastreams\n");
        }

        _bstr_t legendName = _T("legend");
        _bstr_t eventCodeTest = L"EVENT_CODE_TEST";
        pTVOR->SetDatastreamProperties(datastreamName, legendName, value, -1, eventCodeTest);
        fprintf(stderr, "SetDatastreamProperties returned successfully\n");

        VariantClear(&retval);

        pTVOR->SetEventProperties(eventCodeTest, retval);
        fprintf(stderr, "Returned from SetEventProperties successfully\n");

        CComVariant eventCode;
        CComVariant eventMsgArgs;

        pTVOR->GetEventProperties(&eventCode, &eventMsgArgs);
        fprintf(stderr, "Returned successfully from GetEventProperties\n");

        if (((VT_I4 == eventCode.vt) && (20 == eventCode.lVal)) &&
            (VT_EMPTY == eventMsgArgs.vt)) {
            fprintf(stderr, "GetEventProperties returned the correct values\n");
        }
        else {
            fprintf(stderr, "==> ERROR: Incorrect return value(s) from GetEventProperties\n");
        }

        retval = pTVOR->GetNumberOfDynamicObjectResults();
        fprintf(stderr, "Returned from GetNumberOfDynamicObjectResults successfully\n");

        if ((VT_I4 == retval.vt) && (0 == retval.lVal)) {
            fprintf(stderr, "GetNumberOfDynamicObjectResults returned the correct value\n");
        }
        else {
            fprintf(stderr, "==> ERROR: Incorrect return value from GetNumberOfDynamicObjectResults\n");
        }

        propertyName = L"_objectName";
        value = L"object instance";

        pTVOR->SetProperty(propertyName, &value);

        value = L"dynamic object instance";

        pDOR->SetProperty(propertyName, &value);

        _bstr_t dynamicObjectName = L"dynamic object name";
        pTVOR->AddDynamicObjectResults(dynamicObjectName, pDOR);
        fprintf(stderr, "Returned successfully from AddDynamicObjectResults\n");

        retval = pTVOR->GetNumberOfDynamicObjectResults();
        fprintf(stderr, "Returned from GetNumberOfDynamicObjectResults successfully\n");

        if ((VT_I4 == retval.vt) && (1 == retval.lVal)) {
            fprintf(stderr, "GetNumberOfDynamicObjectResults returned the correct value\n");
        }
        else {
            fprintf(stderr, "==> ERROR: Incorrect return value from GetNumberOfDynamicObjectResults\n");
        }

        {
            INQTreeViewObjectResultsPtr pFoo = pTVOR->GetDynamicObjectResults(0);
            fprintf(stderr, "Returned successfully from GetDynamicObjectResults\n");
            
            propertyName = L"_dynamicObjectName";
            retval = pFoo->GetProperty(propertyName);
            
            if ((VT_BSTR == retval.vt) && (0 == wcscmp(L"dynamic object name", retval.bstrVal))) {
                fprintf(stderr, "Got the right value for the _dynamicObjectName property\n");
            }
            else {
                fprintf(stderr, "==> ERROR: Incorrect return value from GetProperty\n");
            }
        }

        retval = pTVOR->GetNumberOfDynamicObjectResults();
        fprintf(stderr, "Returned from GetNumberOfDynamicObjectResults successfully\n");

        if ((VT_I4 == retval.vt) && (1 == retval.lVal)) {
            fprintf(stderr, "GetNumberOfDynamicObjectResults returned the correct value\n");
        }
        else {
            fprintf(stderr, "==> ERROR: Incorrect return value from GetNumberOfDynamicObjectResults\n");
        }
    }
    catch (_com_error ce) {
        _bstr_t descr = ce.Description();
        fwprintf(stderr, L"==> ERROR: %s\n", (wchar_t *) descr);
    }
}
        
static
void
test_BaseMO()
{
    IUnitTestNQTestMOPtr pBaseMO(__uuidof(UnitTestNQTestMO));
    
    try {
        pBaseMO->Initialize(NQ_BOOL_TO_VARIANT_BOOL(true));
        fprintf(stderr, "Returned from Initialize successfully\n");

        _bstr_t propertyName;
        CComVariant value;

        //
        // Message templates
        //

        IDispatch * pIDisp = NULL;

        {
            IDictionaryPtr pMessageTemplates(__uuidof(Dictionary));
            
            CComVariant msgID;
            CComVariant msgTemplate;
            
            msgID = L"MSG_INVALID_PARM";
            msgTemplate = L"Parameter '%s' is invalid";
            
            pMessageTemplates->Add(&msgID, &msgTemplate);
            
            propertyName = L"_messageTemplates";
            
            pMessageTemplates->QueryInterface(IID_IDispatch, reinterpret_cast<void **> (&pIDisp));
            pIDisp->Release();
            
            value = pIDisp;
            pBaseMO->SetProperty(propertyName, &value);
        }

        //
        // Object details
        //

        CComVariant key;
        CComVariant keyValue;

        {
            IDictionaryPtr pDetails(__uuidof(Dictionary));
            IDictionaryPtr pDetails60(__uuidof(Dictionary));
            IDictionaryPtr pDetails61(__uuidof(Dictionary));
            IDictionaryPtr pDetails70(__uuidof(Dictionary));
            
            key = L"_instance";
            keyValue = L"10.46.4.18:334,10.46.4.19:335";
            pDetails60->Add(&key, &keyValue);
            
            keyValue = L"10.46.4.20:240";
            pDetails61->Add(&key, &keyValue);
            
            keyValue = L"";
            pDetails70->Add(&key, &keyValue);
            
            key = L"agentIndex";
            keyValue = L"0,2";
            pDetails60->Add(&key, &keyValue);
            
            keyValue = L"3";
            pDetails61->Add(&key, &keyValue);
            
            keyValue = L"";
            pDetails70->Add(&key, &keyValue);
            
            key = L"_numDelimiters";
            keyValue = L"0";
            pDetails60->Add(&key, &keyValue);
            
            pDetails61->Add(&key, &keyValue);
            
            pDetails70->Add(&key, &keyValue);
            
            key = L"WLS_JDBCPOOL_OBJ60";
            pDetails60->QueryInterface(IID_IDispatch, reinterpret_cast<void **> (&pIDisp));
            pDetails60->Release();
            keyValue = pIDisp;
            pDetails->Add(&key, &keyValue);
            
            key = L"WLS_JDBCPOOL_OBJ61";
            pDetails61->QueryInterface(IID_IDispatch, reinterpret_cast<void **> (&pIDisp));
            pDetails61->Release();
            keyValue = pIDisp;
            pDetails->Add(&key, &keyValue);
            
            key = L"WLS_JDBCPOOL_OBJ70";
            pDetails70->QueryInterface(IID_IDispatch, reinterpret_cast<void **> (&pIDisp));
            pDetails70->Release();
            keyValue = pIDisp;
            pDetails->Add(&key, &keyValue);
            
            propertyName = L"_objectDetails";
            
            pDetails->QueryInterface(IID_IDispatch, reinterpret_cast<void **> (&pIDisp));
            pDetails->Release();
            value = pIDisp;
            pBaseMO->SetProperty(propertyName, &value);
        }

        //
        // KS Parameters
        //

        {
            IDictionaryPtr pKSParms(__uuidof(Dictionary));
            IDictionaryPtr pKSParm(__uuidof(Dictionary));
            
            key = L"_value";
            keyValue = L"12.345";
            pKSParm->Add(&key, &keyValue);
            
            key = L"_type";
            keyValue = L"RealNumber";
            pKSParm->Add(&key, &keyValue);
            
            key = L"_description";
            keyValue = L"Description of a parameter";
            pKSParm->Add(&key, &keyValue);
            
            key = L"PRM_Foo";
            pKSParm->QueryInterface(IID_IDispatch, reinterpret_cast<void **> (&pIDisp));
            pKSParm->Release();
            keyValue = pIDisp;
            pKSParms->Add(&key, &keyValue);
            
            propertyName = L"_ksParameters";
            
            pKSParms->QueryInterface(IID_IDispatch, reinterpret_cast<void **> (&pIDisp));
            pKSParms->Release();
            value = pIDisp;
            pBaseMO->SetProperty(propertyName, &value);
        }

        //
        // Event flags
        //

        {
            IDictionaryPtr pEventFlags(__uuidof(Dictionary));
            IDictionaryPtr pEventCode1(__uuidof(Dictionary));
            IDictionaryPtr pEventCode2(__uuidof(Dictionary));
            
            key = L"_doEvent";
            keyValue = (VARIANT_BOOL) -1;
            
            pEventCode1->Add(&key, &keyValue);
            pEventCode2->Add(&key, &keyValue);
            
            key = L"_eventSeverity";
            keyValue = (int) 10;
            pEventCode1->Add(&key, &keyValue);
            
            keyValue = (int) 20;
            pEventCode2->Add(&key, &keyValue);
            
            key = L"_eventShortMsgID";
            keyValue = L"MSG_INVALID_PARM";
            pEventCode1->Add(&key, &keyValue);
            pEventCode2->Add(&key, &keyValue);
            
            key = L"_eventDetailMsgID";
            keyValue = L"MSG_VALUE_TOO_SMALL";
            pEventCode1->Add(&key, &keyValue);
            pEventCode2->Add(&key, &keyValue);
            
            key = L"EVENT_CODE_TEST_1";
            pEventCode1->QueryInterface(IID_IDispatch, reinterpret_cast<void **> (&pIDisp));
            pEventCode1->Release();
            keyValue = pIDisp;
            pEventFlags->Add(&key, &keyValue);
            
            key = L"EVENT_CODE_TEST_2";
            pEventCode2->QueryInterface(IID_IDispatch, reinterpret_cast<void **> (&pIDisp));
            pEventCode2->Release();
            keyValue = pIDisp;
            pEventFlags->Add(&key, &keyValue);
            
            propertyName = L"_eventFlags";
            pEventFlags->QueryInterface(IID_IDispatch, reinterpret_cast<void **> (&pIDisp));
            pEventFlags->Release();
            value = pIDisp;
            pBaseMO->SetProperty(propertyName, &value);
        }

        //
        // Datastreams
        //

        {
            IDictionaryPtr pDatastreams(__uuidof(Dictionary));
            IDictionaryPtr pDatastream1(__uuidof(Dictionary));
            IDictionaryPtr pThreshold1(__uuidof(Dictionary));
            
            key = L"_checkThreshold";
            keyValue = (VARIANT_BOOL) -1;
            pThreshold1->Add(&key, &keyValue);
            
            key = L"_xmlGUID";
            keyValue = L"GUID";
            pThreshold1->Add(&key, &keyValue);
            
            key = L"_threshold";
            keyValue = (int) 75;
            pThreshold1->Add(&key, &keyValue);
            
            key = L"_thresholdTest";
            keyValue = (int) 0;
            pThreshold1->Add(&key, &keyValue);
            
            key = L"_eventSeverity";
            keyValue = (int) 25;
            pThreshold1->Add(&key, &keyValue);
            
            key = L"_thresholdParmDescr";
            keyValue = L"Threshold for number of animals";
            pThreshold1->Add(&key, &keyValue);
            
            key = L"_minThresholdValue";
            keyValue = (int) 0;
            pThreshold1->Add(&key, &keyValue);
            
            key = L"_maxThresholdValue";
            keyValue = (int) 100;
            pThreshold1->Add(&key, &keyValue);
            
            key = L"_eventShortMsgID";
            keyValue = L"MSG_VALUE_TOO_SMALL";
            pThreshold1->Add(&key, &keyValue);
            
            VARIANT thresholdList;
            
            VariantInit(&thresholdList);
            
            thresholdList.vt = VT_ARRAY | VT_VARIANT;
            
            SAFEARRAY * psa;
            SAFEARRAYBOUND bounds = { 1, 0 };
            psa = SafeArrayCreate(VT_VARIANT, 1, &bounds);
            
            VARIANT * varArray;
            SafeArrayAccessData(psa, (void **) &varArray);
            
            pThreshold1->QueryInterface(IID_IDispatch, reinterpret_cast<void **> (&pIDisp));
            // pThreshold1->Release();
            VariantInit(&varArray[0]);
            varArray[0].vt = VT_DISPATCH;
            varArray[0].pdispVal = pIDisp;
            
            SafeArrayUnaccessData(psa);
            
            thresholdList.parray = psa;
            
            key = L"_thresholdList";
            pDatastream1->Add(&key, &thresholdList);
            
            key = L"_legendPrefix";
            keyValue = L"Number of animals";
            pDatastream1->Add(&key, &keyValue);
            
            key = L"_units";
            keyValue = L"Water Buffalos";
            pDatastream1->Add(&key, &keyValue);
            
            key = L"_calculateDelta";
            keyValue = (VARIANT_BOOL) -1;
            pDatastream1->Add(&key, &keyValue);
            
            key = L"_collectData";
            keyValue = (VARIANT_BOOL) -1;
            pDatastream1->Add(&key, &keyValue);
            
            key = L"_type";
            keyValue = L"Integer";
            pDatastream1->Add(&key, &keyValue);
            
            key = L"_baselineEventCode";
            keyValue = L"EVENT_CODE_TEST_1";
            pDatastream1->Add(&key, &keyValue);
            
            key = L"Datastream1";
            pDatastream1->QueryInterface(IID_IDispatch, reinterpret_cast<void **> (&pIDisp));
            pDatastream1->Release();
            keyValue = pIDisp;
            pDatastreams->Add(&key, &keyValue);
            
            propertyName = L"_datastreams";
            pDatastreams->QueryInterface(IID_IDispatch, reinterpret_cast<void **> (&pIDisp));
            pDatastreams->Release();
            keyValue = pIDisp;
            pBaseMO->SetProperty(propertyName, &keyValue);

            long rc = SafeArrayDestroy(psa);
        }

        propertyName = L"property1";
        value = (int) 45;
        pBaseMO->SetProperty(propertyName, &value);
        fprintf(stderr, "Successfully set a custom property\n");

        for (unsigned int ix = 0; ix < 10; ix++) {
            INQDatetimeValuePtr pDatetime(__uuidof(NQDatetimeValue));
            _bstr_t datetime = L"2003-08-13 12:34:56";
            pDatetime->SetValue(datetime);
            fprintf(stderr, "Successfully set an NQDatetimeValue\n");
            
            pDatetime->QueryInterface(IID_IDispatch, reinterpret_cast<void **> (&pIDisp));
            value = pIDisp;
            propertyName = L"property3";
            pBaseMO->SetProperty(propertyName, value);
            fprintf(stderr, "Successfully set a property whose value is an NQDatetimeValue\n");
            pDatetime->Release();
        }

        INQTimeValuePtr pTime(__uuidof(NQTimeValue));
        pTime->SetValue(12, 34, 56);
        fprintf(stderr, "Successfully set an NQTimeValue\n");

        pTime->QueryInterface(IID_IDispatch, reinterpret_cast<void **> (&pIDisp));
        value = pIDisp;
        propertyName = L"property4";
        pBaseMO->SetProperty(propertyName, value);
        fprintf(stderr, "Successfully set a property whose value is an NQTimeValue\n");
        pTime->Release();

        INQOIDValuePtr pOID(__uuidof(NQOIDValue));
        value = L".1.3.6.1.4.1";
        pOID->SetValue(value);
        fprintf(stderr, "Successfully set an NQOIDValue\n");

        pOID->QueryInterface(IID_IDispatch, reinterpret_cast<void **> (&pIDisp));
        value = pIDisp;
        propertyName = L"property5";
        pBaseMO->SetProperty(propertyName, value);
        fprintf(stderr, "Successfully set a property whose value is an NQOIDValue\n");
        pOID->Release();

        INQOctetStringValuePtr pOctet(__uuidof(NQOctetStringValue));
        value = L"7800DEADBEEF";
        pOctet->SetValue(value);
        fprintf(stderr, "Successfully set an NQOctetStringValue\n");

        pOctet->QueryInterface(IID_IDispatch, reinterpret_cast<void **> (&pIDisp));
        value = pIDisp;
        propertyName = L"property6";
        pBaseMO->SetProperty(propertyName, value);
        fprintf(stderr, "Successfully set a property whose value is an NQOctetStringValue\n");
        pOctet->Release();

        INQIPAddressValuePtr pIPAddress(__uuidof(NQIPAddressValue));
        value = L"10.10.10.10";
        pIPAddress->SetValue(value);
        fprintf(stderr, "Successfully set an NQIPAddressValue\n");

        pIPAddress->QueryInterface(IID_IDispatch, reinterpret_cast<void **> (&pIDisp));
        value = pIDisp;
        propertyName = L"property7";
        pBaseMO->SetProperty(propertyName, value);
        fprintf(stderr, "Successfully set a property whose value is an NQIPAddressValue\n");
        pIPAddress->Release();

        INQCounter64ValuePtr pICounter64(__uuidof(NQCounter64Value));
        pICounter64->SetValue(0xFFFFFFFF, 0xFFFFFFFF);
        fprintf(stderr, "Successfully set an NQCounter64Value\n");
        value = pICounter64->AsString();
        fprintf(stderr, "Counter64 as string = %S\n", value.bstrVal);
        value = pICounter64->AsDouble();
        fprintf(stderr, "Counter64 as double = %f\n", value.dblVal);
        INQCounter64ValuePtr pICnt64(__uuidof(NQCounter64Value));
        pICnt64->SetValue(0x12345678, 0xFFFFFFFF);
        value = pICounter64->Equals(pICounter64);
        value = pICounter64->Equals(pICnt64);
        value = pICnt64->LessThan(pICounter64);
        value = pICounter64->LessThan(pICnt64);
        value = pICnt64->GreaterThan(pICounter64);
        value = pICounter64->GreaterThan(pICnt64);
        pICounter64->Subtract(pICnt64);
        value = pICounter64->AsString();
        fprintf(stderr, "Counter64 as string = %S\n", value.bstrVal);
        pICounter64->Add(pICnt64);
        value = pICounter64->AsString();
        fprintf(stderr, "Counter64 as string = %S\n", value.bstrVal);

        pBaseMO->SetNQExtPointer(NULL);
        fprintf(stderr, "Returned successfully from SetNQExtPointer\n");

        INQAMEnvironmentPtr pAMEnv = pBaseMO->GetAMEnvironment();
        _bstr_t logFile    = L"c:\\cnqbasemo.log";
        pAMEnv->SetLogFile(logFile);

        //
        // NQExtWrapper::PerformCommand
        //

        {
            CComVariant commandAndArgs; 
            CComVariant workingDirectory;
            CComVariant environmentVariables;
            CComVariant results;

            commandAndArgs = L"netstat -a -n -p tcp";
            workingDirectory = L".";

            results = pBaseMO->GetNQExtWrapper()->PerformCommand(
                commandAndArgs.bstrVal,
                NQ_BOOL_TO_VARIANT_BOOL(true),
                NQ_BOOL_TO_VARIANT_BOOL(false),
                NQ_BOOL_TO_VARIANT_BOOL(true),
                workingDirectory.bstrVal,
                environmentVariables);

            fprintf(stderr, "stdout results:\n%S\n", results.bstrVal);

            pBaseMO->GetNQExtWrapper()->StartBackgroundProcess(
                L"c:\\winnt\\system32\\notepad.exe",
                L"c:\\play\\base.txt",
                NQ_BOOL_TO_VARIANT_BOOL(false),
                L"",
                environmentVariables);
        }

        //
        // Validate
        //

        CComVariant retval;

        retval = pBaseMO->Validate();
        fprintf(stderr, "Returned successfully from Validate\n");

        if ((VT_BSTR == retval.vt) & (0 == wcslen(retval.bstrVal))) {
            fprintf(stderr, "Validate worked successfully\n");
        }
        else {
            fprintf(stderr, "==> ERROR:  Incorrect return value from Validate\n");
        }

        propertyName = L"property1";
        value = pBaseMO->GetProperty(propertyName);

        if ((VT_I4 == value.vt) && (45 == value.lVal)) {
            fprintf(stderr, "GetProperty returned the correct value\n");
        }
        else {
            fprintf(stderr, "==> ERROR: Incorrect return value from GetProperty\n");
        }

        propertyName = L"MSG_INVALID_PARM";
        value = pBaseMO->GetMessageTemplate(propertyName);
        fprintf(stderr, "Returned successfully from GetMessageTemplate\n");

        if ((VT_BSTR == value.vt) && (0 == wcscmp(L"Parameter '%s' is invalid", value.bstrVal))) {
            fprintf(stderr, "GetMessageTemplate returned the correct value\n");
        }
        else {
            fprintf(stderr, "==> ERROR: Incorrect return value from GetMessageTemplate\n");
        }

        propertyName = L"_eventSeverity";
        _bstr_t eventCodeTest1 = L"EVENT_CODE_TEST_1";
        
        value = pBaseMO->GetEventFlagsProperty(eventCodeTest1, propertyName);
        fprintf(stderr, "Returned successfully from GetEventFlagsProperty\n");

        if ((VT_I4 == value.vt) && (10 == value.lVal)) {
            fprintf(stderr, "GetEventFlagsProperty returned the correct value\n");
        }
        else {
            fprintf(stderr, "==> ERROR: Incorrect return value from GetEventFlagsProperty\n");
        }

        _bstr_t parmName = L"PRM_Foo";
        propertyName = L"_type";
        
        value = pBaseMO->GetKsParameterProperty(parmName, propertyName);
        fprintf(stderr, "Returned successfully from GetKsParameterProperty\n");

        if ((VT_BSTR == value.vt) && (0 == wcscmp(L"RealNumber", value.bstrVal))) {
            fprintf(stderr, "GetKsParameterProperty returned the correct value\n");
        }
        else {
            fprintf(stderr, "==> ERROR: Incorrect return value from GetKsParameterProperty\n");
        }

        parmName = L"Datastream1";
        propertyName = L"_units";
        
        value = pBaseMO->GetDatastreamProperty(parmName, propertyName);
        fprintf(stderr, "Returned successfully from GetDatastreamProperty\n");

        if ((VT_BSTR == value.vt) && (0 == wcscmp(L"Water Buffalos", value.bstrVal))) {
            fprintf(stderr, "GetDatastreamProperty returned the correct value\n");
        }
        else {
            fprintf(stderr, "==> ERROR: Incorrect return value from GetDatastreamProperty\n");
        }

        propertyName = L"_maxThresholdValue";
        
        value = pBaseMO->GetThresholdProperty(parmName, 0, propertyName);
        fprintf(stderr, "Returned successfully from GetThresholdProperty\n");

        if ((VT_I4 == value.vt) && (100 == value.lVal)) {
            fprintf(stderr, "GetDatastreamProperty returned the correct value\n");
        }
        else {
            fprintf(stderr, "==> ERROR: Incorrect return value from GetDatastreamProperty\n");
        }

        propertyName = L"property3";
        INQDatetimeValuePtr pPropertyValue = pBaseMO->GetProperty(propertyName);
        fprintf(stderr, "Successfully got a property whose value is an NQDatetimeValue\n");

        value = pPropertyValue->AsString();
        fprintf(stderr, "Value of NQDatetimeValue retrieved as a property = %S\n", value.bstrVal);

        value = pBaseMO->MoveToFirstTreeViewObject();
        fprintf(stderr, "Returned successfully from MoveToFirstTreeViewObject\n");

        propertyName = L"property4";
        INQTimeValuePtr pTimePropertyValue = pBaseMO->GetProperty(propertyName);
        fprintf(stderr, "Successfully got a property whose value is an NQTimeValue\n");

        value = pTimePropertyValue->AsString();
        fprintf(stderr, "Value of NQTimeValue retrieved as a property = %S\n", value.bstrVal);

        VARIANT valueHours;
        VARIANT valueMinutes;
        VARIANT valueSeconds;
        pTimePropertyValue->GetHourMinSec(&valueHours, &valueMinutes, &valueSeconds);
        fprintf(stderr, "GetHours returned %u\n", valueHours.lVal);

        propertyName = L"property5";
        INQOIDValuePtr pOIDPropertyValue = pBaseMO->GetProperty(propertyName);
        fprintf(stderr, "Successfully got a property whose value is an NQOIDValue\n");

        value = pOIDPropertyValue->AsString();
        fprintf(stderr, "Value of NQOIDValue retrieved as a property = %S\n", value.bstrVal);

        value = pOIDPropertyValue->GetOID();
        fprintf(stderr, "GetOID returned successfully\n");

        propertyName = L"property6";
        INQOctetStringValuePtr pOctetPropertyValue = pBaseMO->GetProperty(propertyName);
        fprintf(stderr, "Successfully got a property whose value is an NQOctetStringValue\n");

        value = pOctetPropertyValue->AsString();
        fprintf(stderr, "Value of NQOctetStringValue retrieved as a property = %S\n", value.bstrVal);

        value = pOctetPropertyValue->GetOctets();
        fprintf(stderr, "GetOctets returned successfully\n");

        propertyName = L"property7";
        INQIPAddressValuePtr pIPAddressPropertyValue = pBaseMO->GetProperty(propertyName);
        fprintf(stderr, "Successfully got a property whose value is an NQIPAddressValue\n");

        value = pIPAddressPropertyValue->AsString();
        fprintf(stderr, "Value of NQIPAddressValue retrieved as a property = %S\n", value.bstrVal);

        value = pIPAddressPropertyValue->AsLong();
        fprintf(stderr, "Value of NQIPAddressValue as a long = %08x\n", value.lVal);

        propertyName = L"property1";

        value = pBaseMO->MoveToFirstTreeViewObject();
        fprintf(stderr, "Returned successfully from MoveToFirstTreeViewObject\n");

        if ((VT_BOOL == value.vt) && (value.boolVal)) {
            fprintf(stderr, "MoveToFirstTreeViewObject returned the correct value\n");
        }
        else {
            fprintf(stderr, "==> ERROR: Incorrect return value from MoveToFirstTreeViewObject\n");
        }

        value = pBaseMO->MoveToFirstTreeViewObject();
        fprintf(stderr, "Returned successfully from MoveToFirstTreeViewObject\n");

        if ((VT_BOOL == value.vt) && (value.boolVal)) {
            fprintf(stderr, "MoveToFirstTreeViewObject returned the correct value\n");
        }
        else {
            fprintf(stderr, "==> ERROR: Incorrect return value from MoveToFirstTreeViewObject\n");
        }

        _bstr_t detailName = L"_instance";
        value = pBaseMO->GetCurrentTreeViewObjectDetail(detailName);
        fprintf(stderr, "Returned successfully from GetCurrentTreeViewObjectDetail\n");
        fprintf(stderr, "_instance = %S\n", value.bstrVal);

        value = pBaseMO->GetCurrentTreeViewObjectName();
        fprintf(stderr, "object name = %S\n", value.bstrVal);

        value = pBaseMO->GetCurrentObjectTypeIndex();
        fprintf(stderr, "current object type index = %d\n", value.lVal);

        value = pBaseMO->GetCurrentObjectInstanceIndex();
        fprintf(stderr, "current object instance index = %d\n", value.lVal);

        value = pBaseMO->GetCurrentTreeViewObjectLeafName();
        fprintf(stderr, "current object instance leaf name = %S\n", value.lVal);

        value = pBaseMO->GetCurrentObjectTypeAsString();
        fprintf(stderr, "current object type = %S\n", value.lVal);

        value = pBaseMO->MoveToNextTreeViewObject();
        while (value.boolVal) {
            fprintf(stderr, "Found another TreeView object\n");
            value = pBaseMO->GetCurrentTreeViewObjectDetail(detailName);
            fprintf(stderr, "instance = %S\n", value.bstrVal);
            value = pBaseMO->GetCurrentTreeViewObjectName();
            fprintf(stderr, "object name = %S\n", value.bstrVal);
            value = pBaseMO->GetCurrentObjectTypeIndex();
            fprintf(stderr, "current object type index = %d\n", value.lVal);
            value = pBaseMO->GetCurrentObjectInstanceIndex();
            fprintf(stderr, "current object instance index = %d\n", value.lVal);

            value = pBaseMO->MoveToNextTreeViewObject();
        }

        fprintf(stderr, "No more TreeView objects\n");

        value = pBaseMO->GetTreeViewObjectDetail(1, 0, detailName);
        fprintf(stderr, "detail = %S\n", value.bstrVal);

        try {
            _bstr_t assertData = L"Here's some assert data with a % in it";
            pBaseMO->Assert(NQ_BOOL_TO_VARIANT_BOOL(1 == 0), assertData);
        }
        catch (_com_error ceAssert) {
            _bstr_t descr = ceAssert.Description();
            fwprintf(stderr, L"Caught assert as expected:\n%s\n", (wchar_t *) descr);
        }

        _bstr_t traceData = L"Tracing information";
        pBaseMO->Trace(1, traceData);

        value = pBaseMO->MoveToFirstTreeViewObject();

        INQTreeViewObjectResultsPtr pTVOR(__uuidof(NQTreeViewObjectResults));

        _bstr_t datastreamName = L"Datastream1";
        propertyName = L"_value";
        value = (int) 80;
        pTVOR->SetDatastreamProperty(datastreamName, propertyName, value);

        propertyName = L"_legendInstance";
        value = L"instance info";
        pTVOR->SetDatastreamProperty(datastreamName, propertyName, value);

        pBaseMO->ValidateResults(pTVOR);

        fprintf(stderr, "Returned successfully from ValidateResults\n");

        pBaseMO->CalculateDeltaBetweenIterations(pTVOR);
        fprintf(stderr, "Returned successfully from CalculateDeltaBetweenIterations\n");

        pBaseMO->CheckIfThresholdsCrossed(pTVOR);
        fprintf(stderr, "Returned successfully from CheckIfThresholdsCrossed\n");

        propertyName = L"_messageTemplates";
        value = pBaseMO->GetProperty(propertyName);
        fprintf(stderr, "Returned from getting _messageTemplates property\n");

        IDictionary * pIDictionary = NULL;
        value.pdispVal->QueryInterface(IID_IDictionary, reinterpret_cast<void **> (&pIDictionary));
        long numTemplates = 0;
        pIDictionary->get_Count(&numTemplates);
        fprintf(stderr, "numTemplates = %d\n", numTemplates);

        key = L"MSG_INVALID_PARM";
        pIDictionary->get_Item(&key, &keyValue);
        fprintf(stderr, "value = %S\n", (wchar_t *) keyValue.bstrVal);

        pIDictionary->Release();

        propertyName = L"_ksParameters";
        value = pBaseMO->GetProperty(propertyName);
        fprintf(stderr, "Returned from getting _ksParameters property\n");

        pIDictionary = NULL;
        value.pdispVal->QueryInterface(IID_IDictionary, reinterpret_cast<void **> (&pIDictionary));
        long numParameters = 0;
        pIDictionary->get_Count(&numParameters);
        fprintf(stderr, "numParameters = %d\n", numParameters);

        pIDictionary->Release();

        propertyName = L"_datastreams";
        value = pBaseMO->GetProperty(propertyName);
        fprintf(stderr, "Returned from getting _datastreams property\n");

        pIDictionary = NULL;
        value.pdispVal->QueryInterface(IID_IDictionary, reinterpret_cast<void **> (&pIDictionary));
        long numDatastreams = 0;
        pIDictionary->get_Count(&numDatastreams);
        fprintf(stderr, "numDatastreams = %d\n", numDatastreams);

        pIDictionary->Release();

        INQExtWrapperPtr pNqextWrapper = pBaseMO->GetNQExtWrapper();
        fprintf(stderr, "Returned successfully from GetNQExtWrapper\n");

        _bstr_t treeViewObject = L"OBJECT_TYPE_FOO = name";
        _bstr_t abortMessage = L"Something's funky";
        pNqextWrapper->AbortScript(treeViewObject, abortMessage, 10, (VARIANT_BOOL) -1);

        _bstr_t exportKey = L"dog";
        _bstr_t exportValue = L"Sara";

        pNqextWrapper->ExportData(exportKey, exportValue);
        fprintf(stderr, "Returned successfully from ExportData\n");

        value = pNqextWrapper->ImportData(exportKey);
        fprintf(stderr, "Imported value = %S\n", (wchar_t *) value.bstrVal);

        pBaseMO->GetThreadLock(exportKey);
        fprintf(stderr, "Returned successfully from GetThreadLock\n");

        pBaseMO->ReleaseThreadLock(exportKey);
        fprintf(stderr, "Returned successfully from ReleaseThreadLock\n");

        pBaseMO->GetThreadLock(exportKey);
        fprintf(stderr, "Returned successfully from GetThreadLock\n");

        value = pBaseMO->GetPlatformCode();
        fprintf(stderr, "Platform code = %d\n", value.lVal);
    }
    catch (_com_error ce) {
        _bstr_t descr = ce.Description();
        fwprintf(stderr, L"==> ERROR: %s\n", (wchar_t *) descr);
    }
}
        
int main()
{
    DWORD foo = 0;
    CoInitializeEx(NULL, foo);

    test_TreeViewObjectResults();
    test_XmlDetailBuilder();
    test_BaseMO();

    CoUninitialize();
    return 0;
}