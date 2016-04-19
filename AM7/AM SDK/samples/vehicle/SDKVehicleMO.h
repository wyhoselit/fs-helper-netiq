//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef SDKVehicleMO_H_INCLUDED
#define SDKVehicleMO_H_INCLUDED

#include "NQAMSDK.h"

class SDKVehicleMO : public NQBaseMO
{
public:
    SDKVehicleMO();
    virtual ~SDKVehicleMO();

    const STD_WSTRING
    GetMOVersion(
        const char * fromFile = NULL,
        int          fromLine = 0) const;

    // TODO - Insert Custom Methods Here

    void Discover(
        NQTreeViewObjectResults & results,
        const char *              fromFile = NULL,
        int                       fromLine = 0);

    void GetFuelLevel(
        NQTreeViewObjectResults & results,
        const char *              fromFile = NULL,
        int                       fromLine = 0);

    void Refuel(
        NQTreeViewObjectResults & results,
        const char *              fromFile = NULL,
        int                       fromLine = 0);

    void GetSpeedAndDistance(
        NQTreeViewObjectResults & results,
        const char *              fromFile = NULL,
        int                       fromLine = 0);

    void GetTirePressure(
        NQTreeViewObjectResults & results,
        const char *              fromFile = NULL,
        int                       fromLine = 0);

    void GetTemperature(
        NQTreeViewObjectResults & results,
        const char *              fromFile = NULL,
        int                       fromLine = 0);

    void GetPassengerAverageWeight(
        NQTreeViewObjectResults & results,
        const char *              fromFile = NULL,
        int                       fromLine = 0);

    void GetPassengerIndividualWeight(
        NQTreeViewObjectResults & results,
        const char *              fromFile = NULL,
        int                       fromLine = 0);

    void GetFuelLevel_Secure(
        NQTreeViewObjectResults & results,
        const char *              fromFile = NULL,
        int                       fromLine = 0);

protected:
    STD_WSTRING
    GenerateFullXML(
        const STD_WSTRING &  instanceXML,
        const STD_WSTRING &  engineXML,
        const STD_WSTRING &  acXML,
        const NQStringList & tiresXML,
        const char *         fromFile = NULL,
        int                  fromLine = 0);

    bool
    DiscoverDetails(
        STD_WSTRING &  instanceXML,
        STD_WSTRING &  engineXML,
        STD_WSTRING &  acXML,
        NQStringList & tiresXML,
        STD_WSTRING &  errorMsg,
        const char *   fromFile = NULL,
        int            fromLine = 0);

    bool
    DiscoverDetails_Instance(
        STD_WSTRING &  instanceXML,
        STD_WSTRING &  errorMsg,
        const char *   fromFile = NULL,
        int            fromLine = 0);

    bool
    DiscoverDetails_Engine(
        STD_WSTRING &  engineXML,
        STD_WSTRING &  errorMsg,
        const char *   fromFile = NULL,
        int            fromLine = 0);

    bool
    DiscoverDetails_Tires(
        NQStringList & tiresXML,
        STD_WSTRING &  errorMsg,
        const char *   fromFile = NULL,
        int            fromLine = 0);

    bool
    DiscoverDetails_AC(
        STD_WSTRING &  acXML,
        STD_WSTRING &  errorMsg,
        const char *   fromFile = NULL,
        int            fromLine = 0);

    bool
    ReadConfigFile(
        const STD_WSTRING & configFile,
        STD_WSTRING &       errorMsg,
        NQStringList &      lines,
        const char *        fromFile = NULL,
        int                 fromLine = 0);

    STD_WSTRING
    FormatDetails_Instance(
        const STD_WSTRING & machineName,
        const STD_WSTRING & path,
        const STD_WSTRING & make,
        const STD_WSTRING & model,
        const STD_WSTRING & year,
        const char *        fromFile = NULL,
        int                 fromLine = 0);

    STD_WSTRING
    FormatDetails_Engine(
        const STD_WSTRING & path,
        const STD_WSTRING & cylinders,
        const STD_WSTRING & horsepower,
        const char *        fromFile = NULL,
        int                 fromLine = 0);

    STD_WSTRING
    FormatDetails_Tire(
        const STD_WSTRING & path,
        const STD_WSTRING & tireID,
        const STD_WSTRING & brand,
        const STD_WSTRING & size,
        const STD_WSTRING & installDate,
        unsigned long       tireNumber,
        const char *        fromFile = NULL,
        int                 fromLine = 0);

    STD_WSTRING
    FormatDetails_AC(
        const STD_WSTRING & path,
        const char *        fromFile = NULL,
        int                 fromLine = 0);

    STD_WSTRING
    GenerateHeaderXML(
        const char *        fromFile = NULL,
        int                 fromLine = 0);

    STD_WSTRING
    GenerateVehicleXML(
        const STD_WSTRING &  instanceXML,
        const STD_WSTRING &  engineXML,
        const STD_WSTRING &  acXML,
        const NQStringList & tiresXML,
        const char *         fromFile = NULL,
        int                  fromLine = 0);

    STD_WSTRING
    GenerateFooterXML(
        const char *         fromFile = NULL,
        int                  fromLine = 0);

    STD_WSTRING    m_directory;
    int            m_platform;
    STD_WSTRING    m_platformSuffix;

private:
    //
    // These two functions are intentionally declared private and
    // are not implemented.
    //
    SDKVehicleMO(const SDKVehicleMO &);
    SDKVehicleMO & operator=(const SDKVehicleMO &);
};

#endif

