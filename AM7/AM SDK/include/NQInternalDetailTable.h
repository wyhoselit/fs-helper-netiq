//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef NQInternalDetailTable_H_INCLUDED
#define NQInternalDetailTable_H_INCLUDED

#include "NQPortableTypes.h"
#include "NQXmlDetailBuilder.h"
#include <stdio.h>

#if ! defined(HPUX)
#pragma warning(disable : 4284)
#pragma warning(disable : 4663)
#pragma warning(disable : 4018)
#endif

#include <vector>

//-------------------------------------------------------------------------------
//
// This class represents the information about an "entry" in a table.  An
// "entry" can be either a column, for the NQDetailTable class, or a row,
// for the NQDetailTableTransposed class.
//
//-------------------------------------------------------------------------------

class NQEntryDefinition
{
public:
    //---------------------------------------------------------------------------
    //
    // Parameters:
    // - entryName
    //     A string for the column / row header.
    // - entryType
    //     The type of values that will be added to that column / row.
    // - maxLength
    //     For CELL_TYPE_STRING, the maximum length of strings in that column / row.
    // - maxValue
    //     For numeric types, the largest value allowed for that column / row.
    // - minValue
    //     For numeric types, the smallest value allowed for that column / row.
    // - key
    //     TBD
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

    NQEntryDefinition(
        STD_WSTRING        entryName,
        enum NQCellType    entryType,
        unsigned int       maxLength,
        enum NQValueType   maxValueType,
        union NQValueUnion maxValue,
        enum NQValueType   minValueType,
        union NQValueUnion minValue,
        unsigned int       key,
        unsigned int       numberOfDecimalPlaces,
        const char *       fromFile = NULL,
        int                fromLine = 0);
    virtual ~NQEntryDefinition();

    //---------------------------------------------------------------------------
    //
    // Since this class is local to this file, the members variables are declared
    // for ease of use.
    //
    //---------------------------------------------------------------------------

    STD_WSTRING        m_entryName;
    enum NQCellType    m_entryType;
    unsigned int       m_maxLength;
    enum NQValueType   m_maxValueType;
    enum NQValueType   m_minValueType;
    union NQValueUnion m_maxValue;
    union NQValueUnion m_minValue;
    unsigned int       m_key;
    unsigned int       m_numberOfDecimalPlaces;
};

//-------------------------------------------------------------------------------
//
// This type represents a list of entry definitions
//
//-------------------------------------------------------------------------------

typedef STD_VECTOR<NQEntryDefinition *> NQEntryDefinitionList;

//-------------------------------------------------------------------------------
//
// This class does the real work for NQDetailTable and NQDetailTableTransposed.
// 
//-------------------------------------------------------------------------------

class NQInternalDetailTable
{
public:
    //---------------------------------------------------------------------------
    //
    // Parameters:
    // - xmlFile
    //     The file to which the XML representation should be written.
    // - xml
    //     A reference to a string to which the XML representation should
    //     be appended.
    // - isRowBased
    //     The value of this parameter should be true for NQDetailTable and
    //     false for NQDetailTableTransposed.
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

    NQInternalDetailTable(
        FILE *        xmlFile,
        STD_WSTRING & xml,
        bool          isRowBased = true,
        const char *  fromFile = NULL,
        int           fromLine = 0);
    
    virtual ~NQInternalDetailTable();

    //---------------------------------------------------------------------------
    //
    // This function sets some properties of the table.
    //
    // Parameters:
    // - tableName
    //     The name of the table.
    // - tableUUID
    //     A string containing an UUID for the table.  The string must be of
    //     the form: "{xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx}", where "x" is
    //     a hexadecimal digit.
    // - description
    //     TBD
    // - extendedName
    //     TBD
    //
    //---------------------------------------------------------------------------

    void
    SetProperties(
        const _TCHAR *  tableName,
        const _TCHAR *  tableUUID,
        const _TCHAR *  description = _T(""),
        const _TCHAR *  extendedName = _T(""),
        const char *    fromFile = NULL,
        int             fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function adds a column / row definition to the table.
    //
    // Parameters:
    // - entryName
    //     A string for the column / row header.
    // - entryType
    //     The type of values that will be added to that column / row.
    // - maxLength
    //     For CELL_TYPE_STRING, the maximum length of strings in that 
    //     column / row.
    // - maxValue
    //     For numeric types, the largest value allowed for that column / row.
    // - minValue
    //     For numeric types, the smallest value allowed for that column / row.
    // - key
    //     TBD
    // - numberOfDecimalPlaces
    //     For CELL_TYPE_DOUBLE, the number of digits that should be included
    //     after the decimal point.
    //
    //---------------------------------------------------------------------------

    void
    AddEntryDefinition(
        const _TCHAR *  entryName,
        enum NQCellType entryType = NQ_CELL_TYPE_STRING,
        unsigned int    maxLength = 64,
        NQValue *       maxValue = NULL,
        NQValue *       minValue = NULL,
        unsigned int    key = 0,
        unsigned int    numberOfDecimalPlaces = 4,
        const char *    fromFile = NULL,
        int             fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function starts a new row / column in the table.
    //
    //---------------------------------------------------------------------------

    void
    StartEntry(
        const char *    fromFile = NULL,
        int             fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function adds a cell to a row / column in a table.  You should call 
    // this function once for each column / row definition.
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
        const NQValue * value = NULL,
        const _TCHAR *  style = NULL,
        const char *    fromFile = NULL,
        int             fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function ends a row / column in a table.
    //
    //---------------------------------------------------------------------------

    void
    EndEntry(
        const char *    fromFile = NULL,
        int             fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This is a convenience function that adds an entire row / column to a table
    // in a single call.  It is effectively the same as calling StartEntry,
    // AddCell "n" times, and lastly EndEntry.
    //
    // Parameters:
    // - values
    //     An array of pointers to NQValue objects.  An element of the array
    //     may be NULL to indicate that a cell should be skipped.
    // - styles
    //     An array of strings that describe the styles of the cells.  If
    //     this parameter is NULL, no styles are applied to the cells.
    //
    // Notes:
    //   The arrays must contain the same number of elements as the number 
    //   of columns / rows in the table.
    //
    //---------------------------------------------------------------------------

    void
    AddEntry(
        const NQValue ** values,
        const _TCHAR **  styles = NULL,
        const char *     fromFile = NULL,
        int              fromLine = 0);

    const STD_WSTRING  &
    GetXml() const;

    //---------------------------------------------------------------------------
    //
    // This function appends a string to the XML representation of the detail
    // table.
    //
    // Parameters:
    // - xmlToAdd
    //     A string to append to the XML representation.
    //
    //---------------------------------------------------------------------------

    void
    AddToXml(
        const _TCHAR *      xmlToAdd,
        const char *        fromFile = NULL,
        int                 fromLine = 0);

private:
    //---------------------------------------------------------------------------
    //
    // Instance variables:
    // - m_entryDefinition
    //     A list of definitions for the columns or rows of the table.
    // - m_bEntryStarted
    //     A flag that is set to true when "StartEntry" is called and set to
    //     false when "EndEntry" is called.  This is used to make sure that
    //     StartEntry, AddCell, and EndEntry are called in the proper order.
    // - m_bIsRowBased
    //     True for NQDetailTable, false for NQDetailTableTransposed.
    // - m_bPropertiesSet
    //     A flag that indicates whether SetProperties has been called.
    // - m_bAnyEntryStarted
    //     A flag that indicates whether "StartEntry" has ever been called.
    // - m_entryIndex
    //     An index into the m_entryDefinition list.  This is used to make
    //     sure that AddCell is not called too many times for a row / column.
    // - m_xmlFile
    //     A file that contains the XML representation of the table.  The
    //     creator of this object has ownership of the file and is responsible
    //     for closing it.
    // - m_xml
    //     A string containing the XML representation of the table.  This
    //     string is built as the various functions of this class are called.
    // 
    // The next three variables are used in asserts to make it look like
    // the code is actually in NQDetailTable or NQDetailTableTransposed.
    //
    // - m_actualClass
    //     "NQDetailTable" or "NQDetailTableTransposed"
    // - m_entryTypeUC
    //     The type of entry definition, starting with an uppercase letter.  The
    //     value will be either "Column" or "Row".
    // - m_entryTypeLC
    //     The type of entry definition, starting with an uppercase letter.  The
    //     value will be either "column" or "row".
    //
    // The next three variables are used to build the tags for the table.
    // 
    // - m_entryDefChar
    //     The character used in the <xDEF> tags.  
    //     For row-based tables, "C", for column-based tables, "R".
    // - m_entryStartChar
    //     The character used for starting a new row or column (<R> or <C>).
    //     For row-based tables, "R", for column-based tables, "C".
    // - m_cellChar
    //     The character used for starting a new cell (<Cn> or <Rn>).
    //     For row-based tables, "C", for column-based tables, "R".
    //
    //---------------------------------------------------------------------------

    NQEntryDefinitionList  m_entryDefinition;
    bool                   m_bEntryStarted;
    bool                   m_bIsRowBased;
    bool                   m_bPropertiesSet;
    bool                   m_bAnyEntryStarted;
    unsigned int           m_entryIndex;

    FILE *                 m_xmlFile;
    STD_WSTRING &          m_xml;

    const _TCHAR *         m_actualClass;
    const _TCHAR *         m_entryTypeUC;
    const _TCHAR *         m_entryTypeLC;
    _TCHAR                 m_entryDefChar;
    _TCHAR                 m_entryStartChar;
    _TCHAR                 m_cellChar;
};

#endif /* NQInternalDetailTable_H_INCLUDED */
