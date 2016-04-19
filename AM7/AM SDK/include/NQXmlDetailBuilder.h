//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef NQXmlDetailBuilder_H_INCLUDED
#define NQXmlDetailBuilder_H_INCLUDED

#include "NQPortableTypes.h"
#include "NQValue.h"

//-------------------------------------------------------------------------------
//
// Enumeration for data types of cell values
//
//-------------------------------------------------------------------------------

enum NQCellType {
    NQ_CELL_TYPE_STRING,
    NQ_CELL_TYPE_BOOLEAN,
    NQ_CELL_TYPE_LONG,
    NQ_CELL_TYPE_DOUBLE,
    NQ_CELL_TYPE_DATETIME,
    NQ_CELL_TYPE_URL
};

//-------------------------------------------------------------------------------
//
// Enumeration for type of details
//
//-------------------------------------------------------------------------------

enum NQDetailType {
    NQ_DATA_DETAIL,
    NQ_EVENT_DETAIL
};

//-------------------------------------------------------------------------------
//
// Enumeration for type of table
//
//-------------------------------------------------------------------------------

enum NQTableType {
    NQ_TABLE_TYPE_ROW_BASED,
    NQ_TABLE_TYPE_COLUMN_BASED
};

//-------------------------------------------------------------------------------
//
// This class helps build XML representations of tables that are used
// as the data details for datastreams in CreateData or event details in
// CreateEvent.
//
// The tables may be either row-based:
//
//      +----------+----------+----------+
//      | Header 1 | Header 2 | Header 3 |
//      +----------+----------+----------+
//      |  value   |  value   |  value   |   |
//      +----------+----------+----------+   |  new rows added in
//      |  value   |  value   |  value   |   |  this direction
//      +----------+----------+----------+   V
//
// or column-based:
//
//      +----------+----------+----------+
//      | Header 1 |  value   |  value   |
//      +----------+----------+----------+
//      | Header 2 |  value   |  value   |
//      +----------+----------+----------+
//      | Header 3 |  value   |  value   |
//      +----------+----------+----------+
//
//       new columns added -------------->
//       in this direction
//
//-------------------------------------------------------------------------------

//-------------------------------------------------------------------------------
//
//  NQXmlDetailBuilder
//
//-------------------------------------------------------------------------------

class NQXmlDetailBuilder
{
public:
    NQXmlDetailBuilder(
        enum NQDetailType detailType      = NQ_DATA_DETAIL,
        bool              bWriteXmlToFile = false);

    virtual ~NQXmlDetailBuilder();

    //---------------------------------------------------------------------------
    //
    // This function starts a new detail table.
    //
    // Parameters:
    // - tableName
    //     The name of the table.
    // - tableUUID
    //     A string containing an UUID for the table.  The string must be of
    //     the form: "{xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx}", where "x" is
    //     a hexadecimal digit.
    // - tableType
    //     Indicates whether the table is row-based or column-based.
    // - description
    //     A description for the table.
    // - extendedName
    //     An extended name for the table.
    // - fromFile
    //     The name of the source code file from which the function was called.
    // - fromLine
    //     The line number within that file.
    //
    // Notes:
    //   For convenience, you may use the NQCALLEDFROM macro for the last two
    //   parameters.  The macro expands to "__FILE__, __LINE__".
    //
    //   The combination of the tableName, description and extendedName parameters
    //   determines the title of the table:
    //
    //   +-------------+--------------+-----------------------------+
    //   | description | extendedName | Title                       |
    //   +-------------+--------------+-----------------------------+
    //   | ""          | ""           | "tableName"                 |
    //   +-------------+--------------+-----------------------------+
    //   | ""          | not ""       | "extendedName"              |
    //   +-------------+--------------+-----------------------------+
    //   | not ""      | ""           | "tableName: description"    |
    //   +-------------+--------------+-----------------------------+
    //   | not ""      | not ""       | "extendedName: description" | 
    //   +-------------+--------------+-----------------------------+
    //
    //---------------------------------------------------------------------------

    void
    StartNewTable(
        const _TCHAR *   tableName,
        const _TCHAR *   tableUUID,
        enum NQTableType tableType    = NQ_TABLE_TYPE_ROW_BASED,
        const _TCHAR *   description  = _T(""),
        const _TCHAR *   extendedName = _T(""),
        const char *     fromFile     = NULL,
        int              fromLine     = 0);

    //---------------------------------------------------------------------------
    //
    // This function finishes a detail table.
    //
    //---------------------------------------------------------------------------

    void
    FinishTable(
        const char *     fromFile     = NULL,
        int              fromLine     = 0);

    //---------------------------------------------------------------------------
    //
    // This function adds a column definition to a row-based table.
    //
    // Parameters:
    // - columnName
    //     A string for the column header.
    // - columnType
    //     The type of values that will be added to that column.
    // - maxLength
    //     For CELL_TYPE_STRING, the maximum length of strings in that column.
    // - maxValue
    //     For numeric types, the largest value allowed for that column.
    // - minValue
    //     For numeric types, the smallest value allowed for that column.
    // - key
    //     Indicates whether the column is considered as a part of a key
    //     that uniquely identifies the row.  If multiple columns are needed
    //     to uniquely identify a row, the key for the most significant column
    //     should be 1, the next most significant column 2, and so on.  If a
    //     column is not part of a key, this parameter should be 0.
    // - numberOfDecimalPlaces
    //     For CELL_TYPE_DOUBLE, the number of digits that should be included
    //     after the decimal point.
    // - fromFile
    //     The name of the source code file from which the function was called.
    // - fromLine
    //     The line number within that file.
    //
    // Notes:
    //   For convenience, you may use the NQCALLEDFROM macro for the last two
    //   parameters.  The macro expands to "__FILE__, __LINE__".
    //
    //---------------------------------------------------------------------------

    void
    AddColumnDefinition(
        const _TCHAR *  columnName,
        enum NQCellType columnType            = NQ_CELL_TYPE_STRING,
        unsigned int    maxLength             = 64,
        NQValue *       maxValue              = NULL,
        NQValue *       minValue              = NULL,
        unsigned int    key                   = 0,
        unsigned int    numberOfDecimalPlaces = 4,
        const char *    fromFile              = NULL,
        int             fromLine              = 0);

    //---------------------------------------------------------------------------
    //
    // This function adds a row definition to a column-based table.
    //
    // Parameters:
    // - rowName
    //     A string for the row header.
    // - rowType
    //     The type of values that will be added to that row.
    // - maxLength
    //     For CELL_TYPE_STRING, the maximum length of strings in that row.
    // - maxValue
    //     For numeric types, the largest value allowed for that row.
    // - minValue
    //     For numeric types, the smallest value allowed for that row.
    // - key
    //     Indicates whether the row is considered as a part of a key
    //     that uniquely identifies the column.  If multiple rows are needed
    //     to uniquely identify a column, the key for the most significant row
    //     should be 1, the next most significant row 2, and so on.  If a
    //     row is not part of a key, this parameter should be 0.
    // - numberOfDecimalPlaces
    //     For CELL_TYPE_DOUBLE, the number of digits that should be included
    //     after the decimal point.
    // - fromFile
    //     The name of the source code file from which the function was called.
    // - fromLine
    //     The line number within that file.
    //
    // Notes:
    //   For convenience, you may use the NQCALLEDFROM macro for the last two
    //   parameters.  The macro expands to "__FILE__, __LINE__".
    //
    //---------------------------------------------------------------------------

    void
    AddRowDefinition(
        const _TCHAR *  rowName,
        enum NQCellType rowType               = NQ_CELL_TYPE_STRING,
        unsigned int    maxLength             = 64,
        NQValue *       maxValue              = NULL,
        NQValue *       minValue              = NULL,
        unsigned int    key                   = 0,
        unsigned int    numberOfDecimalPlaces = 4,
        const char *    fromFile              = NULL,
        int             fromLine              = 0);

    //---------------------------------------------------------------------------
    //
    // This function starts a new row in a row-based table.
    //
    //---------------------------------------------------------------------------

    void
    StartRow(
        const char *    fromFile = NULL,
        int             fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function starts a new column in a column-based table.
    //
    //---------------------------------------------------------------------------

    void
    StartColumn(
        const char *    fromFile = NULL,
        int             fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function adds a cell to a row in a row-based table or a column in a
    // column-based table.  You should call this once for each column or row
    // definition.
    //
    // To leave a cell blank, call AddCell with value = NULL.  The style
    // cannot be set on the cell.
    //
    // Parameters:
    // - value
    //     An NQValue object containing the value for the cell.
    // - style
    //     A string describing the style for the cell.  See NQCellTypes.h
    //     for allowed values.  If this parameter is NULL, no style is
    //     applied to the cell.
    //
    // Notes:
    //   The caller retains ownership of the NQValue object.
    //
    //---------------------------------------------------------------------------

    void
    AddCell(
        const NQValue * value    = NULL,
        const _TCHAR *  style    = NULL,
        const char *    fromFile = NULL,
        int             fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function ends a row in a row-based table.
    //
    //---------------------------------------------------------------------------

    void
    FinishRow(
        const char *    fromFile = NULL,
        int             fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function ends a column in a column-based table.
    //
    //---------------------------------------------------------------------------

    void
    FinishColumn(
        const char *    fromFile = NULL,
        int             fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function returns a string containing an XML representation of all
    // of the detail tables that have been added.
    //
    //---------------------------------------------------------------------------

    STD_WSTRING 
    AsXml(
        const char * fromFile = NULL,
        int          fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function returns the name of a file that contains an XML 
    // representation of all of the detail tables that have been added.
    //
    // Notes:
    //   This function should be called after you have finished building all
    //   all of the XML tables.
    //
    //   As a side-effect, the caller assumes ownership of the file and
    //   is responsible for deleting it.
    //
    //---------------------------------------------------------------------------

    STD_WSTRING 
    GetXmlFileName(
        const char * fromFile = NULL,
        int          fromLine = 0);

private:
    //
    // These two functions are intentionally declared private and
    // are not implemented.
    //
    NQXmlDetailBuilder(const NQXmlDetailBuilder &);
    NQXmlDetailBuilder & operator=(const NQXmlDetailBuilder &);

    bool              m_bAnyTableAdded;
    bool              m_bTableStarted;
    bool              m_bWriteXmlToFile;
    bool              m_bDeleteFile;
    bool              m_bClosingAdded;
    STD_STRING        m_tempFileName;
    void *            m_handle;
    void *            m_fileHandle;
    STD_WSTRING       m_xml;
    enum NQDetailType m_detailType;
};

#endif /* NQXmlDetailBuilder_H_INCLUDED */
