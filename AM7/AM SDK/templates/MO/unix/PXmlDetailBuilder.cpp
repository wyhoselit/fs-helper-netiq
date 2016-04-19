//------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//------------------------------------------------------------------------------

#define __HPACC_USING_MULTIPLIES_IN_FUNCTIONAL

#include "NQValue.h"
#include "NQCallStack.h"
#include "NQStringList.h"
#include "NQExceptions.h"
#include "NQDebugUtilities.h"
#include "NQXmlDetailBuilder.h"

#include "AMSDK.h"
#include "AMSDKUtil.h"


extern "C" {

//------------------------------------------------------------------------------
//
// NQXmlDetailBuilder Implementation
//
//------------------------------------------------------------------------------

/* _XmlDetailBuilder_new
 *
 * Construct an SV containing a pointer to a new XmlDetailBuilder object,
 * and return a pointer to the SV.
 *
 * Parameters:
 *   svDetailType     - The detail type
 *   svWriteXmlToFile - If true, the XML will be written to a file
 *
 * Returns:
 *   A new XmlDetailBuilder object instance
 */
SV *
_XmlDetailBuilder_new(
    SV * svDetailType,
    SV * svWriteXmlToFile)
{
    WRAPPER_PROLOG_SV("_XmlDetailBuilder_new");

    NQDetailType detailType = NQ_DATA_DETAIL;
    bool writeXmlToFile = false;

    if (! IsUndef(svDetailType)) {
        detailType = (NQDetailType) SvIV(svDetailType);
    }
    if (! IsUndef(svWriteXmlToFile)) {
        writeXmlToFile = (bool) SvIV(svWriteXmlToFile);
    }

    NQXmlDetailBuilder * xmlDetailBuilder = new NQXmlDetailBuilder(detailType,
                                                               writeXmlToFile);
    svResult = newSViv((IV) xmlDetailBuilder);

    WRAPPER_EPILOG_SV
}


/* _XmlDetailBuilder_delete
 *
 * Destruct the XmlDetailBuilder object pointed to by the SV.
 *
 * Parameters:
 *   svXmlDetailBuilder - The NQXmlDetailBuilder object, wrapped in an SV
 *
 * Returns:
 *   undef
 */
SV *
_XmlDetailBuilder_delete(
    SV * svXmlDetailBuilder)
{
    WRAPPER_PROLOG_SV("_XmlDetailBuilder_delete");

    NQXmlDetailBuilder * xmlDetailBuilder =
            (NQXmlDetailBuilder *) SvIV(svXmlDetailBuilder);

    delete xmlDetailBuilder;

    WRAPPER_EPILOG_SV
}


/* _XmlDetailBuilder_StartNewTable
 *
 * Start creating a new table.
 *
 * Parameters:
 *   svXmlDetailBuilder - The NQXmlDetailBuilder object
 *   svTableName        - The name of the table
 *   svTableUUID        - The UUID of the table
 *   svTableType        - The table type
 *   svDescription      - The table description
 *   svExtendedName     - The extended table name
 *
 * Returns:
 *   undef
 */
SV *
_XmlDetailBuilder_StartNewTable(
    SV * svXmlDetailBuilder,
    SV * svTableName,
    SV * svTableUUID,
    SV * svTableType,
    SV * svDescription,
    SV * svExtendedName)
{
    WRAPPER_PROLOG_SV("_XmlDetailBuilder_StartNewTable");

    NQXmlDetailBuilder * xmlDetailBuilder =
            (NQXmlDetailBuilder *) SvIV(svXmlDetailBuilder);

    const char * tableName = SvPV_nolen(svTableName);
    const char * tableUUID = SvPV_nolen(svTableUUID);

    NQTableType  tableType    = NQ_TABLE_TYPE_ROW_BASED;
    const char * description  = "";
    const char * extendedName = "";

    if (! IsUndef(svTableType)) {
        tableType = (NQTableType) SvIV(svTableType);
    }
    if (! IsUndef(svDescription)) {
        description = SvPV_nolen(svDescription);
    }
    if (! IsUndef(svExtendedName)) {
        extendedName = SvPV_nolen(svExtendedName);
    }

    xmlDetailBuilder->StartNewTable(tableName,
                                    tableUUID,
                                    tableType,
                                    description,
                                    extendedName,
                                    NQCALLEDFROM);

    WRAPPER_EPILOG_SV
}


/* _XmlDetailBuilder_FinishTable
 *
 * Finish creating a table.
 *
 * Parameters:
 *   svXmlDetailBuilder - The NQXmlDetailBuilder object
 *
 * Returns:
 *   undef
 */
SV *
_XmlDetailBuilder_FinishTable(
    SV * svXmlDetailBuilder)
{
    WRAPPER_PROLOG_SV("_XmlDetailBuilder_FinishTable");

    NQXmlDetailBuilder * xmlDetailBuilder =
            (NQXmlDetailBuilder *) SvIV(svXmlDetailBuilder);

    xmlDetailBuilder->FinishTable();

    WRAPPER_EPILOG_SV
}


/* _XmlDetailBuilder_AddColumnDefinition
 *
 * Add a column definition to the detail table.
 *
 * Parameters:
 *   svXmlDetailBuilder - The NQXmlDetailBuilder object
 *   svColumnName       - The column name
 *   svColumnType       - The column type
 *   svMaxLength        - The maximum length of the column
 *   svMaxValue         - The maximum value that can be stored in the column
 *   svMinValue         - The minimum value that can be stored in the column
 *   svKey              - The column key
 *   svDecimalPlaces    - The number of decimal places to show
 *
 * Returns:
 *   undef
 */
SV *
_XmlDetailBuilder_AddColumnDefinition(
    SV * svXmlDetailBuilder,
    SV * svColumnName,
    SV * svColumnType,
    SV * svMaxLength,
    SV * svMaxValue,
    SV * svMinValue,
    SV * svKey,
    SV * svDecimalPlaces)
{
    WRAPPER_PROLOG_SV("_XmlDetailBuilder_AddColumnDefinition");

    NQXmlDetailBuilder * xmlDetailBuilder =
            (NQXmlDetailBuilder *) SvIV(svXmlDetailBuilder);

    const char * columnName    = SvPV_nolen(svColumnName);
    NQCellType   columnType    = NQ_CELL_TYPE_STRING;
    uint         maxLength     = 64;
    NQValue    * maxValue      = NULL;
    NQValue    * minValue      = NULL;
    uint         key           = 0;
    uint         decimalPlaces = 4;

    if (! IsUndef(svColumnType)) {
        columnType = (NQCellType) SvIV(svColumnType);
    }
    if (! IsUndef(svMaxLength)) {
        maxLength = SvIV(svMaxLength);
    }
    if (! IsUndef(svMaxValue)) {
        maxValue = (NQValue *) NewNQValueFromSV(svMaxValue);
    }
    if (! IsUndef(svMinValue)) {
        minValue = (NQValue *) NewNQValueFromSV(svMinValue);
    }
    if (! IsUndef(svKey)) {
        key = SvIV(svKey);
    }
    if (! IsUndef(svDecimalPlaces)) {
        decimalPlaces = SvIV(svDecimalPlaces);
    }

    xmlDetailBuilder->AddColumnDefinition(columnName,
                                     columnType,
                                     maxLength,
                                     maxValue,
                                     minValue,
                                     key,
                                     decimalPlaces,
                                     NQCALLEDFROM);

    WRAPPER_EPILOG_SV
}


/* _XmlDetailBuilder_AddRowDefinition
 *
 * Add a row definition to the detail table.
 *
 * Parameters:
 *   svXmlDetailBuilder - The NQXmlDetailBuilder object
 *   svRowName          - The row name
 *   svRowType          - The row type
 *   svMaxLength        - The maximum length of the row
 *   svMaxValue         - The maximum value that can be stored in the row
 *   svMinValue         - The minimum value that can be stored in the row
 *   svKey              - The row key
 *   svDecimalPlaces    - The number of decimal places to show
 *
 * Returns:
 *   undef
 */
SV *
_XmlDetailBuilder_AddRowDefinition(
    SV * svXmlDetailBuilder,
    SV * svRowName,
    SV * svRowType,
    SV * svMaxLength,
    SV * svMaxValue,
    SV * svMinValue,
    SV * svKey,
    SV * svDecimalPlaces)
{
    WRAPPER_PROLOG_SV("_XmlDetailBuilder_AddRowDefinition");

    NQXmlDetailBuilder * xmlDetailBuilder =
            (NQXmlDetailBuilder *) SvIV(svXmlDetailBuilder);

    const char * rowName       = SvPV_nolen(svRowName);
    NQCellType   rowType       = NQ_CELL_TYPE_STRING;
    uint         maxLength     = 64;
    NQValue    * maxValue      = NULL;
    NQValue    * minValue      = NULL;
    uint         key           = 0;
    uint         decimalPlaces = 4;

    if (! IsUndef(svRowType)) {
        rowType = (NQCellType) SvIV(svRowType);
    }
    if (! IsUndef(svMaxLength)) {
        maxLength = SvIV(svMaxLength);
    }
    if (! IsUndef(svMaxValue)) {
        maxValue = (NQValue *) NewNQValueFromSV(svMaxValue);
    }
    if (! IsUndef(svMinValue)) {
        minValue = (NQValue *) NewNQValueFromSV(svMinValue);
    }
    if (! IsUndef(svKey)) {
        key = SvIV(svKey);
    }
    if (! IsUndef(svDecimalPlaces)) {
        decimalPlaces = SvIV(svDecimalPlaces);
    }

    xmlDetailBuilder->AddRowDefinition(rowName,
                                       rowType,
                                       maxLength,
                                       maxValue,
                                       minValue,
                                       key,
                                       decimalPlaces,
                                       NQCALLEDFROM);

    WRAPPER_EPILOG_SV
}


/* _XmlDetailBuilder_StartRow
 *
 * Start defining a table row.
 *
 * Parameters:
 *   svXmlDetailBuilder - The NQXmlDetailBuilder object
 *
 * Returns:
 *   undef
 */
SV *
_XmlDetailBuilder_StartRow(
    SV * svXmlDetailBuilder)
{
    WRAPPER_PROLOG_SV("_XmlDetailBuilder_StartRow");

    NQXmlDetailBuilder * xmlDetailBuilder =
            (NQXmlDetailBuilder *) SvIV(svXmlDetailBuilder);

    xmlDetailBuilder->StartRow(NQCALLEDFROM);

    WRAPPER_EPILOG_SV
}


/* _XmlDetailBuilder_StartColumn
 *
 * Start defining a table column.
 *
 * Parameters:
 *   svXmlDetailBuilder - The NQXmlDetailBuilder object
 *
 * Returns:
 *   undef
 */
SV *
_XmlDetailBuilder_StartColumn(
    SV * svXmlDetailBuilder)
{
    WRAPPER_PROLOG_SV("_XmlDetailBuilder_StartColumn");

    NQXmlDetailBuilder * xmlDetailBuilder =
            (NQXmlDetailBuilder *) SvIV(svXmlDetailBuilder);

    xmlDetailBuilder->StartColumn(NQCALLEDFROM);

    WRAPPER_EPILOG_SV
}


/* _XmlDetailBuilder_AddCell
 *
 * Add a cell to the current row of the table.
 *
 * Parameters:
 *   svXmlDetailBuilder - The NQXmlDetailBuilder object
 *   svValue            - The cell value
 *   svStyle            - The cell style
 *
 * Returns:
 *   undef
 */
SV *
_XmlDetailBuilder_AddCell(
    SV * svXmlDetailBuilder,
    SV * svValue,
    SV * svStyle)
{
    WRAPPER_PROLOG_SV("_XmlDetailBuilder_AddCell");

    NQXmlDetailBuilder * xmlDetailBuilder =
            (NQXmlDetailBuilder *) SvIV(svXmlDetailBuilder);

    const NQValue * value = NULL;
    const char    * style = NULL;

    if (! IsUndef(svValue)) {
        value = (NQValue *) NewNQValueFromSV(svValue);
    }

    if (! IsUndef(svStyle)) {
        style = (const char *) SvPV_nolen(svStyle);
    }

    xmlDetailBuilder->AddCell(value,
                         style,
                         NQCALLEDFROM);

    WRAPPER_EPILOG_SV
}


/* _XmlDetailBuilder_FinishRow
 *
 * Finish defining a table row.
 *
 * Parameters:
 *   svXmlDetailBuilder - The NQXmlDetailBuilder object
 *
 * Returns:
 *   undef
 */
SV *
_XmlDetailBuilder_FinishRow(
    SV * svXmlDetailBuilder)
{
    WRAPPER_PROLOG_SV("_XmlDetailBuilder_FinishRow");

    NQXmlDetailBuilder * xmlDetailBuilder =
            (NQXmlDetailBuilder *) SvIV(svXmlDetailBuilder);

    xmlDetailBuilder->FinishRow(NQCALLEDFROM);

    WRAPPER_EPILOG_SV
}


/* _XmlDetailBuilder_FinishColumn
 *
 * Finish defining a table column.
 *
 * Parameters:
 *   svXmlDetailBuilder - The NQXmlDetailBuilder object
 *
 * Returns:
 *   undef
 */
SV *
_XmlDetailBuilder_FinishColumn(
    SV * svXmlDetailBuilder)
{
    WRAPPER_PROLOG_SV("_XmlDetailBuilder_FinishColumn");

    NQXmlDetailBuilder * xmlDetailBuilder =
            (NQXmlDetailBuilder *) SvIV(svXmlDetailBuilder);

    xmlDetailBuilder->FinishColumn(NQCALLEDFROM);

    WRAPPER_EPILOG_SV
}


/* _XmlDetailBuilder_AsXml
 *
 * Get an XML string representation of the table.
 *
 * Parameters:
 *   svXmlDetailBuilder - The NQXmlDetailBuilder object
 *
 * Returns:
 *   undef
 */
SV *
_XmlDetailBuilder_AsXml(
    SV * svXmlDetailBuilder)
{
    WRAPPER_PROLOG_SV("_XmlDetailBuilder_AsXml");

    NQXmlDetailBuilder * xmlDetailBuilder =
            (NQXmlDetailBuilder *) SvIV(svXmlDetailBuilder);

    STD_WSTRING str = xmlDetailBuilder->AsXml(NQCALLEDFROM);
    svResult = newSVpv(str.c_str(), str.length());

    WRAPPER_EPILOG_SV
}


/* _XmlDetailBuilder_GetXmlFileName
 *
 * Get the name of a temporary file that contains the XML representation
 * of the table.  It is the caller's responsibility to delete the file
 * when it is no longer needed.
 *
 * Parameters:
 *   svXmlDetailBuilder - The NQXmlDetailBuilder object
 *
 * Returns:
 *   undef
 */
SV *
_XmlDetailBuilder_GetXmlFileName(
    SV * svXmlDetailBuilder)
{
    WRAPPER_PROLOG_SV("_XmlDetailBuilder_GetXmlFileName");

    NQXmlDetailBuilder * xmlDetailBuilder =
            (NQXmlDetailBuilder *) SvIV(svXmlDetailBuilder);

    STD_WSTRING str = xmlDetailBuilder->GetXmlFileName(NQCALLEDFROM);
    svResult = newSVpv(str.c_str(), str.length());

    WRAPPER_EPILOG_SV
}

}
