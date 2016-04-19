//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef NQTreeViewObjectResults_H_INCLUDED
#define NQTreeViewObjectResults_H_INCLUDED

#include "NQPortableTypes.h"
#include "NQValue.h"
#include "NQStringList.h"
#include "NQEventCodes.h"

//-------------------------------------------------------------------------------
//
// This class encapsulates the results of a KS being run on a TreeView object.
//
//-------------------------------------------------------------------------------

class NQTreeViewObjectResults
{
public:
    NQTreeViewObjectResults();
    virtual ~NQTreeViewObjectResults();

    //---------------------------------------------------------------------------
    //
    // This function sets a single property for a TreeView object's results.
    //
    // Parameters:
    // - propertyName
    //     The name of the property to set.
    // - propertyValue
    //     The value of the property.
    // - fromFile
    //     The name of the source code file from which the function was called.
    // - fromLine
    //     The line number within that file.
    //
    // Notes:
    //   For convenience, you may use the NQCALLEDFROM macro for these two
    //   parameters.  The macro expands to "__FILE__, __LINE__".
    //
    //   This object assumes ownership of the NQValue object and is responsible
    //   for deleting it.
    //
    //---------------------------------------------------------------------------

    void
    SetProperty(
        const _TCHAR *  propertyName,
        NQValue *       propertyValue,
        const char *    fromFile = NULL,
        int             fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function returns the number of properties for a result.
    //
    //---------------------------------------------------------------------------

    unsigned int
    GetNumberOfProperties(
        const char *              fromFile = NULL,
        int                       fromLine = 0) const;

    //---------------------------------------------------------------------------
    //
    // This function returns the name of the n-th property.
    //
    // Parameters:
    // - index
    //   A zero-based index into a list of property names.
    //
    //---------------------------------------------------------------------------

    const STD_WSTRING 
    GetPropertyName(
        unsigned int              index,
        const char *              fromFile = NULL,
        int                       fromLine = 0) const;

    //---------------------------------------------------------------------------
    //
    // This function retrieves the value of a single property for a TreeView 
    // object's results.
    //
    // Parameters:
    // - propertyName
    //     The name of the property.
    //
    // Notes:
    //   If the specified property has not been set, a reference to an NQValue
    //   object with a type of NQ_UNDEFINED is returned.
    //
    //---------------------------------------------------------------------------

    const NQValue &
    GetProperty(
        const _TCHAR *  propertyName,
        const char *    fromFile = NULL,
        int             fromLine = 0) const;

    //---------------------------------------------------------------------------
    //
    // The following are convenience functions for getting / setting event 
    // related properties for a TreeView object's results with a single call.
    // 
    // The names of the properties set by this function are the same as the name
    // of the parameters, but with an underscore ("_") as a prefix.
    //
    // Parameters:
    // - eventCode
    //     An indicator of the success or failure of this iteration of the job
    //     for the TreeView object.  See NQEventCodes.h for the set of
    //     values recognized by the SDK.  A value of EVENT_CODE_NO_EVENT
    //     indicates complete success.
    // - eventMsgArguments
    //     A list of arguments that should be substituted into the message
    //     templates for the short and detail event messages.  A single list is
    //     used for both message templates, rather than using two distinct lists
    //     which would require common arguments to be duplicated.
    //
    //---------------------------------------------------------------------------

    void
    SetEventProperties(
        const _TCHAR * eventCode = EVENT_CODE_NO_EVENT,
        NQListValue *  eventMsgArguments = NULL,
        const char *   fromFile = NULL,
        int            fromLine = 0);

    void
    GetEventProperties(
        const _TCHAR * & eventCode,
        NQListValue * &  eventMsgArguments,
        const char *     fromFile = NULL,
        int              fromLine = 0) const;

    //---------------------------------------------------------------------------
    //
    // This function sets a property for a specified datastream in a TreeView
    // object's results.
    //
    // Parameters:
    // - datastreamName
    //     The name of a datastream.
    // - propertyName
    //     The name of the property.
    // - propertyValue
    //     The value of the property.
    //
    // Notes:
    //   This object assumes ownership of the NQValue object and is responsible
    //   for deleting it.
    //
    //---------------------------------------------------------------------------

    void
    SetDatastreamProperty(
        const _TCHAR *  datastreamName,
        const _TCHAR *  propertyName,
        NQValue *       propertyValue,
        const char *    fromFile = NULL,
        int             fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function retrieves the value of a single property for a specified
    // datastream from a TreeView object's results.
    //
    // Parameters:
    // - datastreamName
    //     The name of a datastream.
    // - propertyName
    //     The name of the property.
    //
    // Notes:
    //   If the specified property has not been set, a reference to an NQValue
    //   object with a type of NQ_UNDEFINED is returned.
    //
    //---------------------------------------------------------------------------

    const NQValue &
    GetDatastreamProperty(
        const _TCHAR *  datastreamName,
        const _TCHAR *  propertyName = _T("_value"),
        const char *    fromFile = NULL,
        int             fromLine = 0) const;

    //---------------------------------------------------------------------------
    //
    // This function allows you to set several datastream properties
    // for a TreeView object's results with a single call.
    //
    // Parameters:
    // - datastreamName
    //     The name of a datastream.
    // - legendInstance
    //     A string containing zero or more colon-delimited tokens that uniquely
    //     identify the instance of the datastream.
    // - value
    //     The value of the datastream.
    // - bBaselineEstablished
    //     Indicates whether this sample should be considered a baseline for
    //     the datastream.  This applies only to datastreams whose values are
    //     calculated as the delta between iterations.  A baseline is typically
    //     established on the first iteration or if an application has
    //     restarted between iterations.
    // - eventCode
    //     An indicator of the success or failure of this iteration of the job
    //     for the TreeView object or job.  See NQEventCodes.h for the set of
    //     values recognized by the SDK.  A value of EVENT_CODE_NO_EVENT
    //     indicates complete success.
    // - eventMsgArguments
    //     A list of arguments that should be substituted into the message
    //     templates for the short and detail event messages.  A single list is
    //     used for both message templates, rather than using two distinct lists
    //     which would require common arguments to be duplicated.
    //
    // Notes:
    //   This object assumes ownership of the NQValue and NQListValue objects
    //   and is responsible for deleting them.
    //
    //---------------------------------------------------------------------------

    void
    SetDatastreamProperties(
        const _TCHAR *      datastreamName,
        const _TCHAR *      legendInstance,
        NQValue *           value,
        bool                bBaselineEstablished = false,
        const _TCHAR *      eventCode = EVENT_CODE_NO_EVENT,
        NQListValue *       eventMsgArguments = NULL,
        const char *        fromFile = NULL,
        int                 fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function removes a datastream and all of its properties from a
    // TreeView object's results.
    //
    // Parameters:
    // - datastreamName
    //     The name of a datastream.
    //
    //---------------------------------------------------------------------------

    void
    SetDatastreamToUndefined(
        const _TCHAR *      datastreamName,
        const char *        fromFile = NULL,
        int                 fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function returns the number of datastreams in a result.
    //
    //---------------------------------------------------------------------------

    unsigned int
    GetNumberOfDatastreams(
        const char *              fromFile = NULL,
        int                       fromLine = 0) const;

    //---------------------------------------------------------------------------
    //
    // This function return the name of the nth datastream for a 
    // a TreeView object's results.
    //
    // Parameters:
    // - index
    //   A zero-based index into a list of datastream names.
    //
    //---------------------------------------------------------------------------

    const STD_WSTRING
    GetDatastreamName(
        unsigned int   index,
        const char *   fromFile = NULL,
        int            fromLine = 0) const;

    //---------------------------------------------------------------------------
    //
    // This function returns the number of properties for a datastream in a
    // result.
    //
    // Parameters:
    // - datastreamName
    //   The name of a datastream.
    //
    //---------------------------------------------------------------------------

    unsigned int
    GetNumberOfDatastreamProperties(
        const _TCHAR *            datastreamName,
        const char *              fromFile = NULL,
        int                       fromLine = 0) const;

    //---------------------------------------------------------------------------
    //
    // This function returns the name of the n-th property for a specified 
    // datastream.
    //
    // Parameters:
    // - datastreamName
    //   The name of a datastream.
    // - propertyIndex
    //   A zero-based index into a list of property names.
    //
    //---------------------------------------------------------------------------

    const STD_WSTRING
    GetDatastreamPropertyName(
        const _TCHAR *            datastreamName,
        unsigned int              propertyIndex,
        const char *              fromFile = NULL,
        int                       fromLine = 0) const;

    //---------------------------------------------------------------------------
    //
    // This function adds a related result to a TreeView object's results.
    //
    // Parameters:
    // - dynamicObjectName
    //     The name of a dynamically enumerated object.  Each dynamically 
    //     enumerated object must have a name that is unique within the scope of 
    //     that TreeView object.
    // - dynamicObjectResults
    //     The results for a dynamically enumerated object.
    //
    // Notes:
    //   This object assumes ownership of the "dynamicObjectResults" object and 
    //   is responsible for deleting it.
    //
    //---------------------------------------------------------------------------

    void
    AddDynamicObjectResults(
        const _TCHAR *            dynamicObjectName,
        NQTreeViewObjectResults * dynamicObjectResults,
        const char *              fromFile = NULL,
        int                       fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function returns the number of dynamically enumerated objects.
    //
    //---------------------------------------------------------------------------

    unsigned int
    GetNumberOfDynamicObjectResults(
        const char *              fromFile = NULL,
        int                       fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function returns the results for the n-th dynamically enumerated
    // object.
    //
    // Parameters:
    // - pos
    //   A zero-based index into a list of dynamically enumerated objects.
    //
    //---------------------------------------------------------------------------

    NQTreeViewObjectResults &
    GetDynamicObjectResults(
        unsigned int              pos,
        const char *              fromFile = NULL,
        int                       fromLine = 0);

private:
    //
    // These two functions are intentionally declared private and
    // are not implemented.
    //
    NQTreeViewObjectResults(const NQTreeViewObjectResults &);
    NQTreeViewObjectResults & operator=(const NQTreeViewObjectResults &);

    //---------------------------------------------------------------------------
    //
    // Instance variables:
    // - m_handleProperties
    //     A handle to a structure that maintains the properties for the
    //     TreeView object's or job's results.
    // - m_handleResults
    //     A handle to a structure that maintains the related results.
    // - m_handleDatastreams
    //     A handle to a structure that maintains the properties for the
    //     datastreams.
    //
    //---------------------------------------------------------------------------

    void *       m_handleProperties;
    void *       m_handleResults;
    void *       m_handleDatastreams;
};

#endif /* NQTreeViewObjectResults_H_INCLUDED */
