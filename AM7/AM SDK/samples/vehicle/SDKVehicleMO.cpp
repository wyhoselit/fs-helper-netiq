//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#include "SDKVehicleMO.h"
#include <memory>
#include <stdio.h>
#include "NQPortableFunctions.h"
#include "NQPortableTypes.h"

#if defined(WIN32)
const _TCHAR * fileSeparator = _T("\\");
#else
const _TCHAR * fileSeparator = _T("/");
#endif

//-------------------------------------------------------------------------------
//
//  Constants
//
//-------------------------------------------------------------------------------
static const _TCHAR * EVENT_CODE_DISCOVERY_SUCCESSFUL = _T("EVENT_CODE_DISCOVERY_SUCCESSFUL");
static const _TCHAR * EVENT_CODE_DISCOVERY_FAILED = _T("EVENT_CODE_DISCOVERY_FAILED");
static const _TCHAR * EVENT_CODE_NOT_INSTALLED = _T("EVENT_CODE_NOT_INSTALLED");
static const _TCHAR * EVENT_CODE_DATA_NOT_FOUND = _T("EVENT_CODE_DATA_NOT_FOUND");
static const _TCHAR * EVENT_CODE_REFUELED = _T("EVENT_CODE_REFUELED");
static const _TCHAR * EVENT_CODE_CANNOT_WRITE_TO_FILE = _T("EVENT_CODE_CANNOT_WRITE_TO_FILE");
static const _TCHAR * EVENT_CODE_ACCESS_DENIED = _T("EVENT_CODE_ACCESS_DENIED");


//-------------------------------------------------------------------------------
//
//  Constructor
//
//-------------------------------------------------------------------------------
SDKVehicleMO::SDKVehicleMO() 
{
    NQCALLSTACK("SDKVehicleMO::SDKVehicleMO");
}


//-------------------------------------------------------------------------------
//
//  Destructor
//
//-------------------------------------------------------------------------------
SDKVehicleMO::~SDKVehicleMO()
{
    NQCALLSTACK("SDKVehicleMO::~SDKVehicleMO");
}


//-------------------------------------------------------------------------------
//
//  SDKVehicleMO::GetMOVersion
//
//-------------------------------------------------------------------------------
const STD_WSTRING 
SDKVehicleMO::GetMOVersion(
    const char * fromFile,
    int          fromLine) const
{
    NQCALLSTACKEX("SDKVehicleMO::GetMOVersion", fromFile, fromLine);

    return _T("1.0.0.0");
}


void 
SDKVehicleMO::Discover(
    NQTreeViewObjectResults & results,
    const char *              fromFile,
    int                       fromLine)
{
    NQCALLSTACKEX("SDKVehicleMO::Discover", fromFile, fromLine);

    NQTRACE(
        GetAMEnvironment().GetDebugUtilities(),
        2,
        SetData(_T("==> SDKVehicleMO::Discover")));
    
    m_directory = GetKsParameterProperty(_T("Path"),
                                         _T("_value"),
                                         NQCALLEDFROM).AsString();

    m_platform = GetPlatformCode();

    if (0 == m_platform) {
        m_platformSuffix = _T("WIN");
    }
    else {
        m_platformSuffix = _T("UNIX");
    }

    STD_WSTRING  instanceXML;
    STD_WSTRING  engineXML;
    STD_WSTRING  acXML;
    STD_WSTRING  errorMsg;
    NQStringList tiresXML;

    if (DiscoverDetails(
            instanceXML,
            engineXML,
            acXML,
            tiresXML,
            errorMsg,
            NQCALLEDFROM)) {
        STD_WSTRING fullXML = 
            GenerateFullXML(
                instanceXML, engineXML, acXML, tiresXML, NQCALLEDFROM);

        results.SetProperty(
            _T("_xmlDiscoveryDocument"),
            NQValue::NewValue(fullXML.c_str()),
            NQCALLEDFROM);

        results.SetProperty(
            _T("_eventCode"),
            NQValue::NewValue(EVENT_CODE_DISCOVERY_SUCCESSFUL),
            NQCALLEDFROM);
    }
    else {
        results.SetProperty(
            _T("_eventCode"),
            NQValue::NewValue(EVENT_CODE_DISCOVERY_FAILED),
            NQCALLEDFROM);

        STD_AUTO_PTR<NQListValue> msgArgsPtr(NQListValue::NewValue());
        
        if (NULL == msgArgsPtr.get()) {
            NQINSUFFICIENT_MEMORY();
        }
        
        NQListValue * msgArgs = msgArgsPtr.get();
        
        msgArgs->AddElement(
            NQValue::NewValue(errorMsg.c_str()),
            NQCALLEDFROM);
                    

        results.SetProperty(
            _T("_eventMsgArguments"),
            msgArgs,
            NQCALLEDFROM);

        msgArgsPtr.release();
    }

    NQTRACE(
        GetAMEnvironment().GetDebugUtilities(),
        2,
        SetData(_T("<== SDKVehicleMO::Discover")));
}

void 
SDKVehicleMO::GetFuelLevel(
    NQTreeViewObjectResults & results,
    const char *              fromFile,
    int                       fromLine)
{
    NQCALLSTACKEX("SDKVehicleMO::GetFuelLevel", fromFile, fromLine);

    NQTRACE(
        GetAMEnvironment().GetDebugUtilities(),
        2,
        SetData(_T("==> SDKVehicleMO::GetFuelLevel")));

    STD_WSTRING path = 
        GetCurrentTreeViewObjectDetail(
            _T("ConfigPath"), 
            NQCALLEDFROM);

    path += fileSeparator;
    path += _T("Fuel.txt");

    STD_WSTRING errorMsg;
    NQStringList lines;

    bool readOK = 
        ReadConfigFile(path, errorMsg, lines, NQCALLEDFROM);

    if (readOK) {
        STD_WSTRING fuelString = lines.GetElement(0, NQCALLEDFROM);
        _TCHAR * endDouble = _T("");
        double fuelLevel = _tcstod(fuelString.c_str(), &endDouble);

        results.SetDatastreamProperties(
            _T("FuelLevel"),
            GetCurrentTreeViewObjectLeafName(NQCALLEDFROM).c_str(),
            NQValue::NewValue(fuelLevel),
            false);
    }
    else {
        NQListValue * eventMsgArgs = NQListValue::NewValue();

        eventMsgArgs->AddElement(
            NQValue::NewValue(path.c_str()),
            NQCALLEDFROM);

        results.SetEventProperties(
            EVENT_CODE_DATA_NOT_FOUND,
            eventMsgArgs,
            NQCALLEDFROM);
    }

    NQTRACE(
        GetAMEnvironment().GetDebugUtilities(),
        2,
        SetData(_T("<== SDKVehicleMO::GetFuelLevel")));
}

void 
SDKVehicleMO::Refuel(
    NQTreeViewObjectResults & results,
    const char *              fromFile,
    int                       fromLine)
{
    NQCALLSTACKEX("SDKVehicleMO::Refuel", fromFile, fromLine);

    NQTRACE(
        GetAMEnvironment().GetDebugUtilities(),
        2,
        SetData(_T("==> SDKVehicleMO::Refuel")));
    
    STD_WSTRING path = 
        GetCurrentTreeViewObjectDetail(
            _T("ConfigPath"), 
            NQCALLEDFROM);

    path += fileSeparator;
    path += _T("Fuel.txt");

    FILE * fuelFile = fopen(NQ_UNICODE_TO_ASCII(path), "w");

    if (NULL != fuelFile) {
        fprintf(fuelFile, "1.0\n");
        fclose(fuelFile);

        results.SetEventProperties(
            EVENT_CODE_REFUELED,
            NULL,
            NQCALLEDFROM);
    }
    else {
        NQListValue * eventMsgArgs = NQListValue::NewValue();

        eventMsgArgs->AddElement(
            NQValue::NewValue(path.c_str()),
            NQCALLEDFROM);

        results.SetEventProperties(
            EVENT_CODE_DATA_NOT_FOUND,
            eventMsgArgs,
            NQCALLEDFROM);
    } 

    NQTRACE(
        GetAMEnvironment().GetDebugUtilities(),
        2,
        SetData(_T("<== SDKVehicleMO::Refuel")));
}

void 
SDKVehicleMO::GetSpeedAndDistance(
    NQTreeViewObjectResults & results,
    const char *              fromFile,
    int                       fromLine)
{
    NQCALLSTACKEX("SDKVehicleMO::GetSpeedAndDistance", fromFile, fromLine);

    NQTRACE(
        GetAMEnvironment().GetDebugUtilities(),
        2,
        SetData(_T("==> SDKVehicleMO::GetSpeedAndDistance")));
    
    STD_WSTRING path = 
        GetCurrentTreeViewObjectDetail(
            _T("ConfigPath"), 
            NQCALLEDFROM);

    path += fileSeparator;

    STD_WSTRING speedFile = path;
    speedFile += _T("Speed.txt");

    STD_WSTRING distanceFile = path;
    distanceFile += _T("Odometer.txt");

    STD_WSTRING activationFile = path;
    activationFile += _T("Activation.txt");

    STD_WSTRING errorMsg;
    NQStringList lines;

    bool readOK = 
        ReadConfigFile(speedFile, errorMsg, lines, NQCALLEDFROM);

    if (readOK) {
        STD_WSTRING speedString = lines.GetElement(0, NQCALLEDFROM);
        int speed = _ttoi(speedString.c_str());

        results.SetDatastreamProperties(
            _T("Speed"),
            GetCurrentTreeViewObjectLeafName(NQCALLEDFROM).c_str(),
            NQValue::NewValue(speed),
            false);
    }
    else {
        results.SetDatastreamProperty(
            _T("Speed"),
            _T("_eventCode"),
            NQValue::NewValue(EVENT_CODE_DATA_NOT_FOUND),
            NQCALLEDFROM);

        NQListValue * eventMsgArgs = NQListValue::NewValue();

        eventMsgArgs->AddElement(
            NQValue::NewValue(path.c_str()),
            NQCALLEDFROM);

        results.SetDatastreamProperty(
            _T("Speed"),
            _T("_eventMsgArguments"),
            eventMsgArgs,
            NQCALLEDFROM);
    }

    readOK = 
        ReadConfigFile(distanceFile, errorMsg, lines, NQCALLEDFROM);

    if (readOK) {
        STD_WSTRING distanceString = 
            lines.GetElement(0, NQCALLEDFROM);
        int distance = _ttoi(distanceString.c_str());

        bool bBaselineEstablished = false;

        readOK = 
            ReadConfigFile(activationFile, errorMsg, lines,
                           NQCALLEDFROM);

        if (readOK) {
            STD_WSTRING activation = 
                lines.GetElement(0,  NQCALLEDFROM);

            // Get the previous activation time

            STD_WSTRING previousActivation =
                GetNQExt().ImportData(_T("Activation"));

            // Save the current activation time for the
            // next iteration

            GetNQExt().ExportData(
                _T("Activation"),
                activation.c_str());

            // If the activation time has changed, the
            // application has been restarted and a new
            // baseline must be established

            if (0 != _tcscmp(activation.c_str(),
                             previousActivation.c_str())) {
                bBaselineEstablished = true;
            }
        }

        results.SetDatastreamProperties(
            _T("Distance"),
            GetCurrentTreeViewObjectLeafName(NQCALLEDFROM).c_str(),
            NQValue::NewValue(distance),
            bBaselineEstablished);
    }
    else {
        results.SetDatastreamProperty(
            _T("Distance"),
            _T("_eventCode"),
            NQValue::NewValue(EVENT_CODE_DATA_NOT_FOUND),
            NQCALLEDFROM);

        NQListValue * eventMsgArgs = NQListValue::NewValue();

        eventMsgArgs->AddElement(
            NQValue::NewValue(path.c_str()),
            NQCALLEDFROM);

        results.SetDatastreamProperty(
            _T("Distance"),
            _T("_eventMsgArguments"),
            eventMsgArgs,
            NQCALLEDFROM);
    }

    NQTRACE(
        GetAMEnvironment().GetDebugUtilities(),
        2,
        SetData(_T("<== SDKVehicleMO::GetSpeedAndDistance")));
}

void 
SDKVehicleMO::GetTirePressure(
    NQTreeViewObjectResults & results,
    const char *              fromFile,
    int                       fromLine)
{
    NQCALLSTACKEX("SDKVehicleMO::GetTirePressure", fromFile, fromLine);

    NQTRACE(
        GetAMEnvironment().GetDebugUtilities(),
        2,
        SetData(_T("==> SDKVehicleMO::GetTirePressure")));
    
    STD_WSTRING path = 
        GetCurrentTreeViewObjectDetail(
            _T("ConfigPath"), 
            NQCALLEDFROM);

    STD_WSTRING tireNumber =
        GetCurrentTreeViewObjectDetail(
            _T("TireNumber"), 
            NQCALLEDFROM);

    path += fileSeparator;

    path += _T("T");
    path += tireNumber;
    path += _T(".txt");

    STD_WSTRING errorMsg;
    NQStringList lines;

    bool readOK = 
        ReadConfigFile(path, errorMsg, lines, NQCALLEDFROM);

    if (readOK) {
        STD_WSTRING pressureString = 
            lines.GetElement(0, NQCALLEDFROM);
        _TCHAR * endDouble = _T("");
        double pressure = _tcstod(pressureString.c_str(), 
                                  &endDouble);

        results.SetDatastreamProperties(
            _T("Pressure"),
            GetCurrentTreeViewObjectLeafName(NQCALLEDFROM).c_str(),
            NQValue::NewValue(pressure),
            false);
    }
    else {
        NQListValue * eventMsgArgs = NQListValue::NewValue();

        eventMsgArgs->AddElement(
            NQValue::NewValue(path.c_str()),
            NQCALLEDFROM);

        results.SetEventProperties(
            EVENT_CODE_DATA_NOT_FOUND,
            eventMsgArgs,
            NQCALLEDFROM);
    }

    NQTRACE(
        GetAMEnvironment().GetDebugUtilities(),
        2,
        SetData(_T("<== SDKVehicleMO::GetTirePressure")));
}

void 
SDKVehicleMO::GetTemperature(
    NQTreeViewObjectResults & results,
    const char *              fromFile,
    int                       fromLine)
{
    NQCALLSTACKEX("SDKVehicleMO::GetTemperature", fromFile, fromLine);

    NQTRACE(
        GetAMEnvironment().GetDebugUtilities(),
        2,
        SetData(_T("==> SDKVehicleMO::GetTemperature")));
    
    STD_WSTRING path = 
        GetCurrentTreeViewObjectDetail(
            _T("ConfigPath"), 
            NQCALLEDFROM);

    path += fileSeparator;
    path += _T("Temperature.txt");

    STD_WSTRING errorMsg;
    NQStringList lines;

    bool readOK = 
        ReadConfigFile(path, errorMsg, lines, NQCALLEDFROM);

    if (readOK) {
        STD_WSTRING temperatureString = lines.GetElement(0, NQCALLEDFROM);
        int temperature = _ttoi(temperatureString.c_str());

        results.SetDatastreamProperties(
            _T("Temperature"),
            GetCurrentTreeViewObjectLeafName(NQCALLEDFROM).c_str(),
            NQValue::NewValue(temperature),
            false);
    }
    else {
        NQListValue * eventMsgArgs = NQListValue::NewValue();

        eventMsgArgs->AddElement(
            NQValue::NewValue(path.c_str()),
            NQCALLEDFROM);

        results.SetEventProperties(
            EVENT_CODE_DATA_NOT_FOUND,
            eventMsgArgs,
            NQCALLEDFROM);
    }

    NQTRACE(
        GetAMEnvironment().GetDebugUtilities(),
        2,
        SetData(_T("<== SDKVehicleMO::GetTemperature")));
}

void 
SDKVehicleMO::GetPassengerAverageWeight(
    NQTreeViewObjectResults & results,
    const char *              fromFile,
    int                       fromLine)
{
    NQCALLSTACKEX("SDKVehicleMO::GetPassengerAverageWeight", fromFile, fromLine);

    NQTRACE(
        GetAMEnvironment().GetDebugUtilities(),
        2,
        SetData(_T("==> SDKVehicleMO::GetPassengerAverageWeight")));
    
    STD_WSTRING basePath = 
        GetCurrentTreeViewObjectDetail(
            _T("ConfigPath"), 
            NQCALLEDFROM);

    basePath += fileSeparator;
    basePath += _T("Passenger");
    basePath += fileSeparator;

    STD_WSTRING  errorMsg;
    NQStringList lines;

    int numPassengers = 0;
    double totalWeight = 0.0;

    _TCHAR passenger[20];
    bool readOK = false;

    // The passenger data files are named Pn.txt, where
    // "n" is a passenger number.  We'll try opening files
    // starting with P1.txt and keep increasing "n" until
    // we find a Pn.txt that doesn't exist.

    do {
        _stprintf(passenger, _T("P%u.txt"), 1 + numPassengers);
        STD_WSTRING path = basePath;
        path += passenger;
        readOK = 
            ReadConfigFile(path, errorMsg, lines, NQCALLEDFROM);

        if (readOK) {
            numPassengers++;
            STD_WSTRING weightString = 
                lines.GetElement(1, NQCALLEDFROM);
            _TCHAR * endDouble = _T("");
            double weight = _tcstod(weightString.c_str(), 
                                      &endDouble);

            totalWeight += weight;
        }
    } while (readOK);

    // We always know the number of passengers

    results.SetDatastreamProperties(
        _T("NumPassengers"),
        GetCurrentTreeViewObjectLeafName(NQCALLEDFROM).c_str(),
        NQValue::NewValue(numPassengers),
        false);

    // If there's at least one passenger, we can calculate
    // an average weight - otherwise, the weight is undefined

    if (numPassengers > 0) {
        results.SetDatastreamProperties(
            _T("AverageWeight"),
            GetCurrentTreeViewObjectLeafName(NQCALLEDFROM).c_str(),
            NQValue::NewValue(totalWeight / ((double)numPassengers)),
            false);
    }

    NQTRACE(
        GetAMEnvironment().GetDebugUtilities(),
        2,
        SetData(_T("<== SDKVehicleMO::GetPassengerAverageWeight")));
}

void 
SDKVehicleMO::GetPassengerIndividualWeight(
    NQTreeViewObjectResults & results,
    const char *              fromFile,
    int                       fromLine)
{
    NQCALLSTACKEX("SDKVehicleMO::GetPassengerIndividualWeight", fromFile, fromLine);

    NQTRACE(
        GetAMEnvironment().GetDebugUtilities(),
        2,
        SetData(_T("==> SDKVehicleMO::GetPassengerIndividualWeight")));
    
    STD_WSTRING basePath = 
        GetCurrentTreeViewObjectDetail(
            _T("ConfigPath"), 
            NQCALLEDFROM);

    STD_WSTRING instanceName =
        GetCurrentTreeViewObjectLeafName(NQCALLEDFROM);

    basePath += fileSeparator;
    basePath += _T("Passenger");
    basePath += fileSeparator;

    int passengerID = 1;

    _TCHAR passenger[20];
    bool readOK = false;

    // The passenger data files are named Pn.txt, where
    // "n" is a passenger number.  We'll try opening files
    // starting with P1.txt and keep increasing "n" until
    // we find a Pn.txt that doesn't exist.

    do {
        STD_WSTRING  errorMsg;
        NQStringList lines;

        _stprintf(passenger, _T("P%u.txt"), passengerID);
        STD_WSTRING path = basePath;
        path += passenger;
        readOK = 
            ReadConfigFile(path, errorMsg, lines, NQCALLEDFROM);

        if (readOK) {
            STD_WSTRING passengerName =
                lines.GetElement(0, NQCALLEDFROM);

            STD_WSTRING weightString = 
                lines.GetElement(1, NQCALLEDFROM);

            _TCHAR * endDouble = _T("");
            double weight = _tcstod(weightString.c_str(), 
                                      &endDouble);

            NQTreeViewObjectResults * pDynamicResult =
                new NQTreeViewObjectResults();

            if (NULL == pDynamicResult) {
                NQINSUFFICIENT_MEMORY();
            }

            STD_WSTRING passengerInstance = instanceName;
            passengerInstance += _T(":");
            passengerInstance += passengerName;

            pDynamicResult->SetDatastreamProperties(
                _T("Weight"),
                passengerInstance.c_str(),
                NQValue::NewValue(weight),
                false);

            results.AddDynamicObjectResults(
                passengerName.c_str(),
                pDynamicResult,
                NQCALLEDFROM);

            passengerID++;
        }
    } while (readOK);

    NQTRACE(
        GetAMEnvironment().GetDebugUtilities(),
        2,
        SetData(_T("<== SDKVehicleMO::GetPassengerIndividualWeight")));
}

void 
SDKVehicleMO::GetFuelLevel_Secure(
    NQTreeViewObjectResults & results,
    const char *              fromFile,
    int                       fromLine)
{
    NQCALLSTACKEX("SDKVehicleMO::GetFuelLevel_Secure", fromFile, fromLine);

    NQTRACE(
        GetAMEnvironment().GetDebugUtilities(),
        2,
        SetData(_T("==> SDKVehicleMO::GetFuelLevel_Secure")));
    
    STD_WSTRING path = 
        GetCurrentTreeViewObjectDetail(
            _T("ConfigPath"), 
            NQCALLEDFROM);

    path += fileSeparator;
    path += _T("Fuel.txt");

    STD_WSTRING username;
    STD_WSTRING password;
    STD_WSTRING notUsed;

    NQExtWrapper & nqextWrapper = GetNQExt();

    NQSecurityContext securityContext(nqextWrapper);

    securityContext.SetProperties(
        _T("SDKVehicle"),
        _T("test"),
        true);

    securityContext.GetFields(username, password, notUsed);

    if ((0 != _tcscmp(username.c_str(), _T("user"))) ||
        (0 != _tcscmp(password.c_str(), _T("pwd")))) {
        results.SetEventProperties(
            EVENT_CODE_ACCESS_DENIED,
            NULL,
            NQCALLEDFROM);

        return;
    }

    STD_WSTRING errorMsg;
    NQStringList lines;

    bool readOK = 
        ReadConfigFile(path, errorMsg, lines, NQCALLEDFROM);

    if (readOK) {
        STD_WSTRING fuelString = lines.GetElement(0, NQCALLEDFROM);
        _TCHAR * endDouble = _T("");
        double fuelLevel = _tcstod(fuelString.c_str(), &endDouble);

        results.SetDatastreamProperties(
            _T("FuelLevel"),
            GetCurrentTreeViewObjectLeafName(NQCALLEDFROM).c_str(),
            NQValue::NewValue(fuelLevel),
            false);
    }
    else {
        NQListValue * eventMsgArgs = NQListValue::NewValue();

        eventMsgArgs->AddElement(
            NQValue::NewValue(path.c_str()),
            NQCALLEDFROM);

        results.SetEventProperties(
            EVENT_CODE_DATA_NOT_FOUND,
            eventMsgArgs,
            NQCALLEDFROM);
    }

    NQTRACE(
        GetAMEnvironment().GetDebugUtilities(),
        2,
        SetData(_T("<== SDKVehicleMO::GetFuelLevel_Secure")));
}


STD_WSTRING
SDKVehicleMO::GenerateFullXML(
    const STD_WSTRING &  instanceXML,
    const STD_WSTRING &  engineXML,
    const STD_WSTRING &  acXML,
    const NQStringList & tiresXML,
    const char *         fromFile,
    int                  fromLine)
{
    NQCALLSTACKEX("SDKVehicleMO::GenerateFullXML", fromFile, fromLine);

    STD_WSTRING fullXML;
    
    fullXML += GenerateHeaderXML(NQCALLEDFROM);
    fullXML += GenerateVehicleXML(
                   instanceXML, engineXML, acXML, tiresXML, NQCALLEDFROM);
    fullXML += GenerateFooterXML(NQCALLEDFROM);

    return fullXML;
}


bool
SDKVehicleMO::DiscoverDetails(
    STD_WSTRING &  instanceXML,
    STD_WSTRING &  engineXML,
    STD_WSTRING &  acXML,
    NQStringList & tiresXML,
    STD_WSTRING &  errorMsg,
    const char *   fromFile,
    int            fromLine)
{
    NQCALLSTACKEX("SDKVehicleMO::DiscoverDetails", fromFile, fromLine);

    bool discOK = true;

    if (discOK) {
        discOK = DiscoverDetails_Instance(instanceXML, errorMsg, NQCALLEDFROM);
    }

    if (discOK) {
        discOK = DiscoverDetails_Engine(engineXML, errorMsg, NQCALLEDFROM);
    }

    if (discOK) {
        discOK = DiscoverDetails_Tires(tiresXML, errorMsg, NQCALLEDFROM);
    }

    if (discOK) {
        discOK = DiscoverDetails_AC(acXML, errorMsg, NQCALLEDFROM);
    }

    return discOK;
}


bool
SDKVehicleMO::DiscoverDetails_Instance(
    STD_WSTRING &  instanceXML,
    STD_WSTRING &  errorMsg,
    const char *   fromFile,
    int            fromLine)
{
    NQCALLSTACKEX("SDKVehicleMO::DiscoverDetails_Instance", fromFile, fromLine);

    bool discOK = true;

    STD_WSTRING configPath = m_directory;

    STD_WSTRING configFile = configPath;
    configFile += fileSeparator;
    configFile += _T("Config.txt");

    NQStringList lines;

    discOK = ReadConfigFile(configFile, errorMsg, lines, NQCALLEDFROM);

    if (discOK) {
        STD_WSTRING machineName = NQStringUtilities::MakeSafeForXml(GetNQExt().GetMachineName(), NQCALLEDFROM);

        STD_WSTRING make  = NQStringUtilities::MakeSafeForXml(lines.GetElement(0, NQCALLEDFROM), NQCALLEDFROM);
        STD_WSTRING model = NQStringUtilities::MakeSafeForXml(lines.GetElement(1, NQCALLEDFROM), NQCALLEDFROM);
        STD_WSTRING year  = NQStringUtilities::MakeSafeForXml(lines.GetElement(2, NQCALLEDFROM), NQCALLEDFROM);

        instanceXML = 
            FormatDetails_Instance(
                machineName, configPath, make, model, year, NQCALLEDFROM);
    }

    return discOK;
}


bool
SDKVehicleMO::DiscoverDetails_Engine(
    STD_WSTRING &  engineXML,
    STD_WSTRING &  errorMsg,
    const char *   fromFile,
    int            fromLine)
{
    NQCALLSTACKEX("SDKVehicleMO::DiscoverDetails_Engine", fromFile, fromLine);

    bool discOK = true;

    STD_WSTRING configPath = m_directory;
    configPath += fileSeparator;
    configPath += _T("Engine");

    STD_WSTRING configFile = configPath;
    configFile += fileSeparator;
    configFile += _T("Config.txt");

    NQStringList lines;

    discOK = ReadConfigFile(configFile, errorMsg, lines, NQCALLEDFROM);

    if (discOK) {
        STD_WSTRING cylinders  = NQStringUtilities::MakeSafeForXml(lines.GetElement(0, NQCALLEDFROM), NQCALLEDFROM);
        STD_WSTRING horsepower = NQStringUtilities::MakeSafeForXml(lines.GetElement(1, NQCALLEDFROM), NQCALLEDFROM);

        engineXML = 
            FormatDetails_Engine(
                configPath, cylinders, horsepower, NQCALLEDFROM);
    }

    return discOK;
}


bool
SDKVehicleMO::DiscoverDetails_Tires(
    NQStringList & tiresXML,
    STD_WSTRING &  errorMsg,
    const char *   fromFile,
    int            fromLine)
{
    NQCALLSTACKEX("SDKVehicleMO::DiscoverDetails_Tires", fromFile, fromLine);

    bool discOK = true;

    STD_WSTRING configPath = m_directory;
    configPath += fileSeparator;
    configPath += _T("Tires");

    STD_WSTRING configFile = configPath;
    configFile += fileSeparator;
    configFile += _T("Config.txt");

    NQStringList lines;

    discOK = ReadConfigFile(configFile, errorMsg, lines, NQCALLEDFROM);

    if (discOK) {
        STD_WSTRING numTiresStr = lines.GetElement(0, NQCALLEDFROM);

        unsigned int numTires = (unsigned int) _ttoi(numTiresStr.c_str());

        for (unsigned int ix = 0; ix < numTires; ix++) {
            unsigned int base = 4 * ix;

            STD_WSTRING tireID = NQStringUtilities::MakeSafeForXml(lines.GetElement(base + 1, NQCALLEDFROM), NQCALLEDFROM);
            STD_WSTRING brand  = NQStringUtilities::MakeSafeForXml(lines.GetElement(base + 2, NQCALLEDFROM), NQCALLEDFROM);
            STD_WSTRING size   = NQStringUtilities::MakeSafeForXml(lines.GetElement(base + 3, NQCALLEDFROM), NQCALLEDFROM);
            STD_WSTRING date   = NQStringUtilities::MakeSafeForXml(lines.GetElement(base + 4, NQCALLEDFROM), NQCALLEDFROM);

            STD_WSTRING tireXML =
                FormatDetails_Tire(
                    configPath, tireID, brand, size, date, (1 + ix), NQCALLEDFROM);

            tiresXML.AddElement(tireXML);
        }
    }

    return discOK;
}


bool
SDKVehicleMO::DiscoverDetails_AC(
    STD_WSTRING &  acXML,
    STD_WSTRING &  errorMsg,
    const char *   fromFile,
    int            fromLine)
{
    NQCALLSTACKEX("SDKVehicleMO::DiscoverDetails_AC", fromFile, fromLine);

    bool discOK = true;

    STD_WSTRING configPath = m_directory;
    configPath += fileSeparator;
    configPath += _T("AC");

    STD_WSTRING configFile = configPath;
    configFile += fileSeparator;
    configFile += _T("Setting.txt");

    NQStringList lines;

    discOK = ReadConfigFile(configFile, errorMsg, lines, NQCALLEDFROM);

    if (discOK) {
        acXML = 
            FormatDetails_AC(NQStringUtilities::MakeSafeForXml(configPath, NQCALLEDFROM), NQCALLEDFROM);
    }
    else {
        // The AC is optional, so don't treat a missing
        // file as an error

        discOK   = true;
        acXML    = _T("");
        errorMsg = _T("");
    }

    return discOK;
}


bool
SDKVehicleMO::ReadConfigFile(
    const STD_WSTRING & configFile,
    STD_WSTRING &       errorMsg,
    NQStringList &      lines,
    const char *        fromFile,
    int                 fromLine)
{
    NQCALLSTACKEX("SDKVehicleMO::ReadConfigFile", fromFile, fromLine);

    bool discOK = true;

    lines.Clear();

    STD_STRING asciiName = NQ_UNICODE_TO_ASCII(configFile);

    FILE * config = fopen(asciiName.c_str(), "r");

    if (NULL != config) {
        char buffer[256];

        char * ptr = fgets(buffer, sizeof(buffer) - 1, config);
        while (NULL != ptr) {
            char * pNewLine = strchr(buffer, '\n');

            if (NULL != pNewLine) {
                *pNewLine = '\0';
            }

            STD_WSTRING line = NQ_ASCII_TO_UNICODE(buffer);
            lines.AddElement(line, NQCALLEDFROM);
            ptr = fgets(buffer, sizeof(buffer) - 1, config);
        }

        fclose(config);
    }
    else {
        discOK = false;

        STD_AUTO_PTR<NQValue> filenamePtr(NQValue::NewValue(configFile.c_str()));

        if (NULL == filenamePtr.get()) {
            NQINSUFFICIENT_MEMORY();
        }
        
        NQValue * filename = filenamePtr.get();
        
        NQValue * msgArgs[] = { filename };

        errorMsg =
            NQMessageFormatter::Format(
                GetMessageTemplate(_T("MSG_CANNOT_OPEN_FILE")).c_str(), 
                msgArgs, 
                sizeof(msgArgs) / sizeof(NQValue *),
                NQCALLEDFROM);
    }

    return discOK;
}


STD_WSTRING
SDKVehicleMO::FormatDetails_Instance(
    const STD_WSTRING & machineName,
    const STD_WSTRING & path,
    const STD_WSTRING & make,
    const STD_WSTRING & model,
    const STD_WSTRING & year,
    const char *        fromFile,
    int                 fromLine)
{
    NQCALLSTACKEX("SDKVehicleMO::FormatDetails_Instance", fromFile, fromLine);

    STD_WSTRING details;

    details += _T("        <SDK_VEHICLE_INSTANCE_FOLDER_");
    details += m_platformSuffix;
    details += _T(" INST_NAME=\"SDK Vehicle:");
    details += machineName;
    details += _T("\"\n");
    details += _T("            DETAIL1=\"");
    details += path;
    details += _T("\"\n");
    details += _T("            DETAIL2=\"");
    details += make;
    details += _T("\"\n");
    details += _T("            DETAIL3=\"");
    details += model;
    details += _T("\"\n");
    details += _T("            DETAIL4=\"");
    details += year;
    details += _T("\">\n");

    // NOTE - Do not add the closing tag here.
    //        Must be appended after engine, tires, and AC info.

    return details;
}


STD_WSTRING
SDKVehicleMO::FormatDetails_Engine(
    const STD_WSTRING & path,
    const STD_WSTRING & cylinders,
    const STD_WSTRING & horsepower,
    const char *        fromFile,
    int                 fromLine)
{
    NQCALLSTACKEX("SDKVehicleMO::FormatDetails_Engine", fromFile, fromLine);

    STD_WSTRING details;

    details += _T("            <SDK_VEHICLE_ENGINE_OBJ_");
    details += m_platformSuffix;
    details += _T(" INST_NAME=\"Engine\"\n");
    details += _T("                DETAIL1=\"");
    details += path;
    details += _T("\"\n");
    details += _T("                DETAIL2=\"");
    details += cylinders;
    details += _T("\"\n");
    details += _T("                DETAIL3=\"");
    details += horsepower;
    details += _T("\">\n");
    details += _T("            </SDK_VEHICLE_ENGINE_OBJ_");
    details += m_platformSuffix;
    details += _T(">\n");

    return details;
}


STD_WSTRING
SDKVehicleMO::FormatDetails_Tire(
    const STD_WSTRING & path,
    const STD_WSTRING & tireID,
    const STD_WSTRING & brand,
    const STD_WSTRING & size,
    const STD_WSTRING & installDate,
    unsigned long       tireNumber,
    const char *        fromFile,
    int                 fromLine)
{
    NQCALLSTACKEX("SDKVehicleMO::FormatDetails_Tire", fromFile, fromLine);

    _TCHAR buffer[10];

    STPRINTF(buffer, sizeof(buffer) / sizeof(_TCHAR) - 1, _T("%u"), tireNumber);

    STD_WSTRING details;

    details += _T("            <SDK_VEHICLE_TIRE_OBJ_");
    details += m_platformSuffix;
    details += _T(" INST_NAME=\"Tire");
    details += tireID;
    details += _T("\"\n");
    details += _T("                DETAIL1=\"");
    details += path;
    details += _T("\"\n");
    details += _T("                DETAIL2=\"");
    details += buffer;
    details += _T("\"\n");
    details += _T("                DETAIL3=\"");
    details += brand;
    details += _T("\"\n");
    details += _T("                DETAIL4=\"");
    details += size;
    details += _T("\"\n");
    details += _T("                DETAIL5=\"");
    details += installDate;
    details += _T("\">\n");
    details += _T("            </SDK_VEHICLE_TIRE_OBJ_");
    details += m_platformSuffix;
    details += _T(">\n");

    return details;
}


STD_WSTRING
SDKVehicleMO::FormatDetails_AC(
    const STD_WSTRING & path,
    const char *        fromFile,
    int                 fromLine)
{
    NQCALLSTACKEX("SDKVehicleMO::FormatDetails_AC", fromFile, fromLine);
    
    STD_WSTRING details;
    
    details += _T("            <SDK_VEHICLE_AC_OBJ_");
    details += m_platformSuffix;
    details += _T(" INST_NAME=\"AC\"\n");
    details += _T("                DETAIL1=\"");
    details += path;
    details += _T("\">\n");
    details += _T("            </SDK_VEHICLE_AC_OBJ_");
    details += m_platformSuffix;
    details += _T(">\n");
    
    return details;
}


STD_WSTRING
SDKVehicleMO::GenerateHeaderXML(
    const char *        fromFile,
    int                 fromLine)
{
    NQCALLSTACKEX("SDKVehicleMO::GenerateHeaderXML", fromFile, fromLine);

    STD_WSTRING header;

    header += _T("<?xml version='1.0'?>\n");
    header += _T("<APPMANAGER>\n");
    header += _T("    <OBJTYPE COMPONENT_NAME=\"SDKVehicle");

    if (0 != m_platform) {
        header += _T("UNIX");
    }

    header += _T("\">\n");
    header += _T("        <SDK_VEHICLE_INSTANCE_FOLDER_");
    header += m_platformSuffix;
    header += _T(" OBJ_TYPE_NAME=\"SDK_VEHICLE_INSTANCE_FOLDER_");
    header += m_platformSuffix;
    header += _T("\"\n");
    header += _T("            IconID=\"143\"\n");
    header += _T("            HEADER1=\"Config Path\"\n");
    header += _T("            HEADER2=\"Make\"\n");
    header += _T("            HEADER3=\"Model\"\n");
    header += _T("            HEADER4=\"Year\" />\n");
    header += _T("        <SDK_VEHICLE_ENGINE_OBJ_");
    header += m_platformSuffix;
    header += _T(" OBJ_TYPE_NAME=\"SDK_VEHICLE_ENGINE_OBJ_");
    header += m_platformSuffix;
    header += _T("\"\n");
    header += _T("            IconID=\"241\"\n");
    header += _T("            HEADER1=\"Config Path\"\n");
    header += _T("            HEADER2=\"Cylinders\"\n");
    header += _T("            HEADER3=\"Horsepower\" />\n");
    header += _T("        <SDK_VEHICLE_TIRES_FOLDER_");
    header += m_platformSuffix;
    header += _T(" OBJ_TYPE_NAME=\"SDK_VEHICLE_TIRES_FOLDER_");
    header += m_platformSuffix;
    header += _T("\"\n");
    header += _T("            IconID=\"30\" />\n");
    header += _T("        <SDK_VEHICLE_TIRE_OBJ_");
    header += m_platformSuffix;
    header += _T(" OBJ_TYPE_NAME=\"SDK_VEHICLE_TIRE_OBJ_");
    header += m_platformSuffix;
    header += _T("\"\n");
    header += _T("            IconID=\"30\"\n");
    header += _T("            HEADER1=\"Config Path\"\n");
    header += _T("            HEADER2=\"Number\"\n");
    header += _T("            HEADER3=\"Make\"\n");
    header += _T("            HEADER4=\"Size\"\n");
    header += _T("            HEADER5=\"Date Installed\" />\n");
    header += _T("        <SDK_VEHICLE_AC_OBJ_");
    header += m_platformSuffix;
    header += _T(" OBJ_TYPE_NAME=\"SDK_VEHICLE_AC_OBJ_");
    header += m_platformSuffix;
    header += _T("\"\n");
    header += _T("            IconID=\"256\"\n");
    header += _T("            HEADER1=\"Config Path\" />\n");
    header += _T("    </OBJTYPE>\n");

    return header;
}


STD_WSTRING
SDKVehicleMO::GenerateVehicleXML(
    const STD_WSTRING &  instanceXML,
    const STD_WSTRING &  engineXML,
    const STD_WSTRING &  acXML,
    const NQStringList & tiresXML,
    const char *         fromFile,
    int                  fromLine)
{
    NQCALLSTACKEX("SDKVehicleMO::GenerateVehicleXML", fromFile, fromLine);

    STD_WSTRING vehicleXML;

    vehicleXML += _T("    <OBJECT VIEW_NAME=\"SDKVehicle");

    if (0 != m_platform) {
        vehicleXML += _T("UNIX");
    }

    vehicleXML += _T("\" PLATFORM=\"");

    _TCHAR platformStr[10];

    _stprintf(platformStr, _T("%u"), m_platform);

    vehicleXML += platformStr;
    vehicleXML += _T("\">\n");
    vehicleXML += instanceXML;
    vehicleXML += engineXML;
    vehicleXML += _T("            <SDK_VEHICLE_TIRES_FOLDER_");
    vehicleXML += m_platformSuffix;
    vehicleXML += _T(" INST_NAME=\"Tires\">\n");

    unsigned int numTires = tiresXML.GetNumberOfElements(NQCALLEDFROM);

    for (unsigned int ix = 0; ix < numTires; ix++) {
        vehicleXML += tiresXML.GetElement(ix, NQCALLEDFROM);
    }

    vehicleXML += _T("            </SDK_VEHICLE_TIRES_FOLDER_");
    vehicleXML += m_platformSuffix;
    vehicleXML += _T(">\n");

    if (acXML.length() > 0) {
        vehicleXML += acXML;
    }

    vehicleXML += _T("        </SDK_VEHICLE_INSTANCE_FOLDER_");
    vehicleXML += m_platformSuffix;
    vehicleXML += _T(">\n");

    return vehicleXML;
}


STD_WSTRING
SDKVehicleMO::GenerateFooterXML(
    const char *         fromFile,
    int                  fromLine)
{
    NQCALLSTACKEX("SDKVehicleMO::GenerateFooterXML", fromFile, fromLine);

    STD_WSTRING footer;

    footer += _T("    </OBJECT>\n");
    footer += _T("</APPMANAGER>\n");

    return footer;
}

