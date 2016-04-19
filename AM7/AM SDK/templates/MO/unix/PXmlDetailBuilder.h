//------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//------------------------------------------------------------------------------

#ifdef __cplusplus
extern "C" {
#endif

    extern SV * 
    _XmlDetailBuilder_new(
        SV * svDetailType,
        SV * svWriteXmlToFile);

    extern SV * 
    _XmlDetailBuilder_delete(
        SV * svXmlDetailBuilder);

    extern SV * 
    _XmlDetailBuilder_StartNewTable(
        SV * svXmlDetailBuilder,
        SV * svTableName,
        SV * svTableUUID,
        SV * svTableType,
        SV * svDescription,
        SV * svExtendedName);

    extern SV * 
    _XmlDetailBuilder_FinishTable(
        SV * svXmlDetailBuilder);

    extern SV * 
    _XmlDetailBuilder_AddColumnDefinition(
        SV * svXmlDetailBuilder,
        SV * svColumnName,
        SV * svColumnType,
        SV * svMaxLength,
        SV * svMaxValue,
        SV * svMinValue,
        SV * svKey,
        SV * svDecimalPlaces);

    extern SV * 
    _XmlDetailBuilder_AddRowDefinition(
        SV * svXmlDetailBuilder,
        SV * svRowName,
        SV * svRowType,
        SV * svMaxLength,
        SV * svMaxValue,
        SV * svMinValue,
        SV * svKey,
        SV * svDecimalPlaces);

    extern SV * 
    _XmlDetailBuilder_StartRow(
        SV * svXmlDetailBuilder);

    extern SV * 
    _XmlDetailBuilder_StartColumn(
        SV * svXmlDetailBuilder);

    extern SV * 
    _XmlDetailBuilder_AddCell(
        SV * svXmlDetailBuilder,
        SV * svValue,
        SV * svStyle);

    extern SV * 
    _XmlDetailBuilder_FinishRow(
        SV * svXmlDetailBuilder);

    extern SV * 
    _XmlDetailBuilder_FinishColumn(
        SV * svXmlDetailBuilder);

    extern SV * 
    _XmlDetailBuilder_AsXml(
        SV * svXmlDetailBuilder);

    extern SV * 
    _XmlDetailBuilder_GetXmlFileName(
        SV * svXmlDetailBuilder);

#ifdef __cplusplus
}
#endif
