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
#include "NQTreeViewObjectResults.h"

#include "AMSDK.h"
#include "AMSDKUtil.h"


extern "C" {

//------------------------------------------------------------------------------
//
// NQTreeViewObjectResults Implementation
//
//------------------------------------------------------------------------------

/* _TreeViewObjectResults_new
 *
 * Construct an SV containing a pointer to a new TreeViewObjectResults object,
 * and return a pointer to the SV.
 *
 * Parameters:
 *   None
 *
 * Returns:
 *   A new NQTreeViewObjectResults object instance
 */
SV *
_TreeViewObjectResults_new()
{
    WRAPPER_PROLOG_SV("_TreeViewObjectResults_new");

    NQTreeViewObjectResults * treeViewObjectResults =
                        new NQTreeViewObjectResults();
    svResult = newSViv((IV) treeViewObjectResults);

    WRAPPER_EPILOG_SV
}


/* _TreeViewObjectResults_delete
 *
 * Destruct the TreeViewObjectResults object pointed to by the SV.
 *
 * Parameters:
 *   svTreeViewObjectResults - The NQTreeViewObjectResults object
 *
 * Returns:
 *   undef
 */
SV *
_TreeViewObjectResults_delete(
    SV * svTreeViewObjectResults)
{
    WRAPPER_PROLOG_SV("_TreeViewObjectResults_delete");

    NQTreeViewObjectResults * treeViewObjectResults =
                (NQTreeViewObjectResults *) SvIV(svTreeViewObjectResults);

    delete treeViewObjectResults;

    WRAPPER_EPILOG_SV
}


/* _TreeViewObjectResults_SetProperty
 *
 * Set the value of a TreeViewObjectResults object property.
 *
 * Parameters:
 *   svTreeViewObjectResults - The NQTreeViewObjectResults object
 *   svPropertyName          - The name of the property
 *   svPropertyValue         - The value of the property
 *
 * Returns:
 *   undef
 */
SV *
_TreeViewObjectResults_SetProperty(
    SV * svTreeViewObjectResults,
    SV * svPropertyName,
    SV * svPropertyValue)
{
    WRAPPER_PROLOG_SV("_TreeViewObjectResults_SetProperty");

    NQTreeViewObjectResults * objectResults =
        (NQTreeViewObjectResults *) SvIV(svTreeViewObjectResults);

    char    * propertyName  = SvPV_nolen(svPropertyName);
    NQValue * propertyValue = NewNQValueFromSV(svPropertyValue);

    objectResults->SetProperty(propertyName,
                               propertyValue,
                               NQCALLEDFROM);

    WRAPPER_EPILOG_SV
}


/* _TreeViewObjectResults_GetProperty
 *
 * Get the value of a TreeViewObjectResults object property.
 *
 * Parameters:
 *   svTreeViewObjectResults - The NQTreeViewObjectResults object
 *   svPropertyName          - The name of the property
 *
 * Returns:
 *   The value of the named TreeViewObjectResults property
 */
SV *
_TreeViewObjectResults_GetProperty(
    SV * svTreeViewObjectResults,
    SV * svPropertyName)
{
    WRAPPER_PROLOG_SV("_TreeViewObjectResults_GetProperty");

    NQTreeViewObjectResults * objectResults =
        (NQTreeViewObjectResults *) SvIV(svTreeViewObjectResults);

    char * propertyName  = SvPV_nolen(svPropertyName);

    const NQValue & nqValue = objectResults->GetProperty(propertyName,
                                                         NQCALLEDFROM);
    svResult = NewSVFromNQValue(& nqValue);

    WRAPPER_EPILOG_SV
}


/* _TreeViewObjectResults_GetNumberOfProperties
 *
 * Return the number of TreeViewObjectResults properties.
 *
 * Parameters:
 *   svTreeViewObjectResults - The NQTreeViewObjectResults object
 *
 * Returns:
 *   undef
 */
SV *
_TreeViewObjectResults_GetNumberOfProperties(
    SV * svTreeViewObjectResults)
{
    WRAPPER_PROLOG_SV("_TreeViewObjectResults_GetNumberOfProperties");

    NQTreeViewObjectResults * objectResults =
        (NQTreeViewObjectResults *) SvIV(svTreeViewObjectResults);

    int propertyCount = objectResults->GetNumberOfProperties(NQCALLEDFROM);

    svResult = newSViv(propertyCount);

    WRAPPER_EPILOG_SV
}


/* _TreeViewObjectResults_GetPropertyName
 *
 * Get the name of the property at the given index.
 *
 * Parameters:
 *   svTreeViewObjectResults - The NQTreeViewObjectResults object
 *   svIndex                 - The index of the property
 *
 * Returns:
 *   undef
 */
SV *
_TreeViewObjectResults_GetPropertyName(
    SV * svTreeViewObjectResults,
    SV * svIndex)
{
    WRAPPER_PROLOG_SV("_TreeViewObjectResults_GetPropertyName");

    NQTreeViewObjectResults * objectResults =
        (NQTreeViewObjectResults *) SvIV(svTreeViewObjectResults);

    int index = SvIV(svIndex);

    STD_WSTRING propertyName = objectResults->GetPropertyName(index,
                                                              NQCALLEDFROM);

    svResult = newSVpv(propertyName.c_str(), propertyName.length());

    WRAPPER_EPILOG_SV
}


/* _TreeViewObjectResults_SetEventProperties
 *
 * Set the event properties associated with this TreeViewObjectResults.
 *
 * Parameters:
 *   svTreeViewObjectResults - The NQTreeViewObjectResults object
 *   svEventCode             - The event code identifying the event
 *   svEventMsgArguments     - The detail message arguments (array ref)
 *
 * Returns:
 *   undef
 */
SV *
_TreeViewObjectResults_SetEventProperties(
    SV * svTreeViewObjectResults,
    SV * svEventCode,
    SV * svEventMsgArguments)
{
    WRAPPER_PROLOG_SV("_TreeViewObjectResults_SetEventProperties");

    const char * eventCode          = EVENT_CODE_NO_EVENT;
    NQListValue * eventMsgArguments = NULL;

    try {
	NQTreeViewObjectResults * objectResults =
	    (NQTreeViewObjectResults *) SvIV(svTreeViewObjectResults);

	if (! IsUndef(svEventCode)) {
	    eventCode = SvPV_nolen(svEventCode);
	}
	if (! IsUndef(svEventMsgArguments)) {
	    eventMsgArguments = (NQListValue *)
                    NewNQValueFromSV(svEventMsgArguments);
	}

	objectResults->SetEventProperties(eventCode,
					  eventMsgArguments,
                                          NQCALLEDFROM);
    }
    catch (...) {
	delete eventMsgArguments;	// might be NULL, that's ok
	throw;				// let the EPILOG handle it
    }

    WRAPPER_EPILOG_SV
}


/* _TreeViewObjectResults_GetEventProperties
 *
 * Return the event properties assocatied with the TreeViewObjectResults.
 * The results are returned in an array, in the order shown here.  Note
 * that the eventMsgArguments element is an array reference.
 * 
 *   eventCode         - The event code identifying the event.
 *   eventMsgArguments - The detail message arguments (array ref).
 *
 * Parameters:
 *   svTreeViewObjectResults - The NQTreeViewObjectResults object
 *
 * Returns:
 *   An array containing the various event properties
 */
AV *
_TreeViewObjectResults_GetEventProperties(
    SV * svTreeViewObjectResults)
{
    WRAPPER_PROLOG_AV("_TreeViewObjectResults_GetEventProperties");

    NQTreeViewObjectResults * objectResults =
        (NQTreeViewObjectResults *) SvIV(svTreeViewObjectResults);

    const char * eventCode = NULL;
    NQListValue * eventMsgArguments = NULL;

    objectResults->GetEventProperties(eventCode,
                                      eventMsgArguments,
                                      NQCALLEDFROM);

    SV * svEventCode         = newSVpv(eventCode, strlen(eventCode));
    SV * svEventMsgArguments = NewSVFromNQValue(eventMsgArguments);

    av_push(avResult, svEventCode);
    av_push(avResult, svEventMsgArguments);

    WRAPPER_EPILOG_AV
}


/* _TreeViewObjectResults_SetDatastreamProperty
 *
 * Set the value of a datastream property.
 *
 * Parameters:
 *   svTreeViewObjectResults - The NQTreeViewObjectResults object
 *   svDatastreamName        - The datastream name
 *   svPropertyName          - The property name
 *   svPropertyValue         - The property value
 *
 * Returns:
 *   undef
 */
SV *
_TreeViewObjectResults_SetDatastreamProperty(
    SV * svTreeViewObjectResults,
    SV * svDatastreamName,
    SV * svPropertyName,
    SV * svPropertyValue)
{
    WRAPPER_PROLOG_SV("_TreeViewObjectResults_SetDatastreamProperty");

    NQTreeViewObjectResults * objectResults =
        (NQTreeViewObjectResults *) SvIV(svTreeViewObjectResults);

    char    * datastreamName = SvPV_nolen(svDatastreamName);
    char    * propertyName   = SvPV_nolen(svPropertyName);
    NQValue * propertyValue  = NewNQValueFromSV(svPropertyValue);

    objectResults->SetDatastreamProperty(datastreamName,
                                         propertyName,
                                         propertyValue,
                                         NQCALLEDFROM);

    WRAPPER_EPILOG_SV
}


/* _TreeViewObjectResults_SetDatastreamProperties
 *
 * Set the datastream properties associated with this TreeViewObjectResults.
 *
 * Parameters:
 *   svTreeViewObjectResults - The NQTreeViewObjectResults object
 *   svDatastreamName        - The name of the datastream
 *   svLegendInstance        - The datastream identifier
 *   svValue                 - The value to be set
 *   svIsBaseline            - Is this a baseline for the datastream?
 *   svEventCode             - The event code identifying the event
 *   svEventMsgArguments     - The detail message arguments (array ref)
 *
 * Returns:
 *   undef
 */
SV *
_TreeViewObjectResults_SetDatastreamProperties(
    SV * svTreeViewObjectResults,
    SV * svDatastreamName,
    SV * svLegendInstance,
    SV * svValue,
    SV * svIsBaseline,
    SV * svEventCode,
    SV * svEventMsgArguments)
{
    WRAPPER_PROLOG_SV("_TreeViewObjectResults_SetDatastreamProperties");

    const char  * datastreamName    = "";
    const char  * legendInstance    = "";
    NQValue     * value             = NULL;
    bool          isBaseline        = false;
    const char * eventCode          = EVENT_CODE_NO_EVENT;
    NQListValue * eventMsgArguments = NULL;

    try {
	NQTreeViewObjectResults * objectResults =
	    (NQTreeViewObjectResults *) SvIV(svTreeViewObjectResults);

        datastreamName = SvPV_nolen(svDatastreamName);
        legendInstance = SvPV_nolen(svLegendInstance);

        value = NewNQValueFromSV(svValue);

	if (! IsUndef(svIsBaseline)) {
	    isBaseline = SvIV(svIsBaseline) != 0;
	}
	if (! IsUndef(svEventCode)) {
	    eventCode = SvPV_nolen(svEventCode);
	}
	if (! IsUndef(svEventMsgArguments)) {
	    eventMsgArguments = (NQListValue *)
                    NewNQValueFromSV(svEventMsgArguments);
	}

	objectResults->SetDatastreamProperties(datastreamName,
                                               legendInstance,
                                               value,
                                               isBaseline,
                                               eventCode,
                                               eventMsgArguments,
                                               NQCALLEDFROM);
    }
    catch (...) {
        delete eventMsgArguments;	// might be NULL, that's ok
        throw;				// let the EPILOG handle it
    }

    WRAPPER_EPILOG_SV
}


/* _TreeViewObjectResults_GetDatastreamProperty
 *
 * Get the value of a datastream property.
 *
 * Parameters:
 *   svTreeViewObjectResults - The NQTreeViewObjectResults object
 *   svDatastreamName        - The datastream name
 *   svPropertyName          - The property name
 *
 * Returns:
 *   The value of the property, or undef if the property has is not defined.
 *   Note that the property value might be an array or hash reference.
 */
SV *
_TreeViewObjectResults_GetDatastreamProperty(
    SV * svTreeViewObjectResults,
    SV * svDatastreamName,
    SV * svPropertyName)
{
    WRAPPER_PROLOG_SV("_TreeViewObjectResults_GetDatastreamProperty");

    NQTreeViewObjectResults * objectResults =
        (NQTreeViewObjectResults *) SvIV(svTreeViewObjectResults);

    char * datastreamName = SvPV_nolen(svDatastreamName);
    char * propertyName   = SvPV_nolen(svPropertyName);

    if (propertyName == NULL || propertyName[0] == '\0') {
        propertyName = (char *) "_value";
    }

    const NQValue & nqValue = objectResults->GetDatastreamProperty(datastreamName,
                                                                   propertyName,
                                                                   NQCALLEDFROM);
    svResult = NewSVFromNQValue(& nqValue);

    WRAPPER_EPILOG_SV
}


/* _TreeViewObjectResults_SetDatastreamToUndefined
 *
 * Set the specified datastream to be undefined, removing knowledge of
 * this datastream from the TreeViewObjectResults object.
 *
 * Parameters:
 *   svTreeViewObjectResults - The NQTreeViewObjectResults object
 *   svDatastreamName        - The datastream to be undefined
 *
 * Returns:
 *   undef
 */
SV *
_TreeViewObjectResults_SetDatastreamToUndefined(
    SV * svTreeViewObjectResults,
    SV * svDatastreamName)
{
    WRAPPER_PROLOG_SV("_TreeViewObjectResults_SetDatastreamToUndefined");

    NQTreeViewObjectResults * objectResults =
        (NQTreeViewObjectResults *) SvIV(svTreeViewObjectResults);

    char * datastreamName = SvPV_nolen(svDatastreamName);

    objectResults->SetDatastreamToUndefined(datastreamName,
                                            NQCALLEDFROM);

    WRAPPER_EPILOG_SV
}


/* _TreeViewObjectResults_GetNumberOfDatastreams
 *
 * Return the number of datastreams.
 *
 * Parameters:
 *   svTreeViewObjectResults - The NQTreeViewObjectResults object
 *
 * Returns:
 *   undef
 */
SV *
_TreeViewObjectResults_GetNumberOfDatastreams(
    SV * svTreeViewObjectResults)
{
    WRAPPER_PROLOG_SV("_TreeViewObjectResults_GetNumberOfDatastreams");

    NQTreeViewObjectResults * objectResults =
        (NQTreeViewObjectResults *) SvIV(svTreeViewObjectResults);

    int datastreamCount = objectResults->GetNumberOfDatastreams(NQCALLEDFROM);

    svResult = newSViv(datastreamCount);

    WRAPPER_EPILOG_SV
}


/* _TreeViewObjectResults_GetDatastreamName
 *
 * Get the name of the datastream at the given index.
 *
 * Parameters:
 *   svTreeViewObjectResults - The NQTreeViewObjectResults object
 *   svIndex                 - The index of the datastream
 *
 * Returns:
 *   undef
 */
SV *
_TreeViewObjectResults_GetDatastreamName(
    SV * svTreeViewObjectResults,
    SV * svIndex)
{
    WRAPPER_PROLOG_SV("_TreeViewObjectResults_GetDatastreamName");

    NQTreeViewObjectResults * objectResults =
        (NQTreeViewObjectResults *) SvIV(svTreeViewObjectResults);

    int index = SvIV(svIndex);

    STD_WSTRING datastreamName = objectResults->GetDatastreamName(index,
                                                                  NQCALLEDFROM);

    svResult = newSVpv(datastreamName.c_str(), datastreamName.length());

    WRAPPER_EPILOG_SV
}


/* _TreeViewObjectResults_GetNumberOfDatastreamProperties
 *
 * Return the number of properties for the datastream.
 *
 * Parameters:
 *   svTreeViewObjectResults - The NQTreeViewObjectResults object
 *   svDatastreamName        - The datastream name
 *
 * Returns:
 *   undef
 */
SV *
_TreeViewObjectResults_GetNumberOfDatastreamProperties(
    SV * svTreeViewObjectResults,
    SV * svDatastreamName)
{
    WRAPPER_PROLOG_SV("_TreeViewObjectResults_GetNumberOfDatastreamProperties");

    NQTreeViewObjectResults * objectResults =
        (NQTreeViewObjectResults *) SvIV(svTreeViewObjectResults);

    char * datastreamName = SvPV_nolen(svDatastreamName);

    int propertyCount = objectResults->GetNumberOfDatastreamProperties(
                                                        datastreamName,
                                                        NQCALLEDFROM);
    svResult = newSViv(propertyCount);

    WRAPPER_EPILOG_SV
}


/* _TreeViewObjectResults_GetDatastreamPropertyName
 *
 * Get the name of the datastream property at the given index.
 *
 * Parameters:
 *   svTreeViewObjectResults - The NQTreeViewObjectResults object
 *   svDatastreamName        - The datastream name
 *   svIndex                 - The index of the property
 *
 * Returns:
 *   undef
 */
SV *
_TreeViewObjectResults_GetDatastreamPropertyName(
    SV * svTreeViewObjectResults,
    SV * svDatastreamName,
    SV * svPropertyIndex)
{
    WRAPPER_PROLOG_SV("_TreeViewObjectResults_GetDatastreamPropertyName");

    NQTreeViewObjectResults * objectResults =
        (NQTreeViewObjectResults *) SvIV(svTreeViewObjectResults);

    char * datastreamName = SvPV_nolen(svDatastreamName);
    int    propertyIndex  = SvIV(svPropertyIndex);

    STD_WSTRING propertyName = objectResults->GetDatastreamPropertyName(
                                                         datastreamName,
                                                         propertyIndex,
                                                         NQCALLEDFROM);

    svResult = newSVpv(propertyName.c_str(), propertyName.length());

    WRAPPER_EPILOG_SV
}


/* _TreeViewObjectResults_AddDynamicObjectResults
 *
 * Add a set of results for a dynamic object to the list of dynamic
 * object results for the TreeViewObjectResults object.
 *
 * Parameters:
 *   svTreeViewObjectResults - The NQTreeViewObjectResults object
 *   svDynamicObjectName     - The name of the dynamic object
 *   svNewObjectResults      - The NQTreeViewObjectResults to add
 *
 * Returns:
 *   undef
 */
SV *
_TreeViewObjectResults_AddDynamicObjectResults(
    SV * svTreeViewObjectResults,
    SV * svDynamicObjectName,
    SV * svNewObjectResults)
{
    WRAPPER_PROLOG_SV("_TreeViewObjectResults_AddDynamicObjectResults");

    NQTreeViewObjectResults * objectResults =
        (NQTreeViewObjectResults *) SvIV(svTreeViewObjectResults);

    char * dynamicObjectName = SvPV_nolen(svDynamicObjectName);

    NQTreeViewObjectResults * newObjectResults =
            (NQTreeViewObjectResults *) SvIV(svNewObjectResults);

    objectResults->AddDynamicObjectResults(dynamicObjectName,
                                           newObjectResults,
                                           NQCALLEDFROM);

    WRAPPER_EPILOG_SV
}


/* _TreeViewObjectResults_GetDynamicObjectResults
 *
 * Get the dynamic object results for the dynamic object at the specified
 * index in the list of all dynamic objects.
 *
 * Parameters:
 *   svTreeViewObjectResults - The NQTreeViewObjectResults object
 *   svIndex                 - The index of the dynamic object
 *
 * Returns:
 *   An array of dynamic object results
 */
SV *
_TreeViewObjectResults_GetDynamicObjectResults(
    SV * svTreeViewObjectResults,
    SV * svIndex)
{
    WRAPPER_PROLOG_SV("_TreeViewObjectResults_GetDynamicObjectResults");

    NQTreeViewObjectResults * objectResults =
        (NQTreeViewObjectResults *) SvIV(svTreeViewObjectResults);

    int index = SvIV(svIndex);

    NQTreeViewObjectResults & subResults =
            objectResults->GetDynamicObjectResults(index,
                                                   NQCALLEDFROM);

    SV * sv = newSViv((IV) & subResults); // wrap C++ pointer
    svResult = BlessNQObject(sv, (char *) "NQTreeViewObjectResults", 0);

    WRAPPER_EPILOG_SV
}


/* _TreeViewObjectResults_GetNumberOfDynamicObjectResults
 *
 * Return the number of dynamic object results.
 *
 * Parameters:
 *   svTreeViewObjectResults - The NQTreeViewObjectResults object
 *
 * Returns:
 *   undef
 */
SV *
_TreeViewObjectResults_GetNumberOfDynamicObjectResults(
    SV * svTreeViewObjectResults)
{
    WRAPPER_PROLOG_SV("_TreeViewObjectResults_GetNumberOfDynamicObjectResults");

    NQTreeViewObjectResults * objectResults =
        (NQTreeViewObjectResults *) SvIV(svTreeViewObjectResults);

    int count = objectResults->GetNumberOfDynamicObjectResults(NQCALLEDFROM);

    svResult = newSViv(count);

    WRAPPER_EPILOG_SV
}

}
