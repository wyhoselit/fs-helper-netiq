//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef NQBaseMO_H_INCLUDED
#define NQBaseMO_H_INCLUDED

#include "NQPortableTypes.h"
#include "NQValue.h"
#include "NQTreeViewObjectResults.h"
#include "NQExtWrapper.h"
#include "NQAMEnvironment.h"
#include "NQXmlDetailBuilder.h"

//-------------------------------------------------------------------------------
//
// The following are constants for recognized data types
//
//-------------------------------------------------------------------------------

static const int TYPE_UNDEFINED     = -1;
static const int TYPE_STRING        = 0;
static const int TYPE_INTEGER       = 1;
static const int TYPE_FILENAME      = 2;
static const int TYPE_DIRECTORY     = 3;
static const int TYPE_HOSTNAME      = 4;
static const int TYPE_IPADDRESS     = 5;
static const int TYPE_PORT          = 6;
static const int TYPE_PERCENTAGE    = 7;
static const int TYPE_RESPONSE_TIME = 8;
static const int TYPE_REAL_NUMBER   = 9;
static const int TYPE_BOOLEAN       = 10;
static const int TYPE_DATETIME      = 11;
static const int TYPE_TIME          = 12;

//-------------------------------------------------------------------------------
//
// The following are constants for PLATFORM codes
//
//-------------------------------------------------------------------------------

static const int PLATFORM_WINDOWS   = 0;
static const int PLATFORM_SOLARIS   = 1;
static const int PLATFORM_LINUX     = 2;
static const int PLATFORM_HPUX      = 4;
static const int PLATFORM_AIX       = 8;

//-------------------------------------------------------------------------------
//
// This class is a base class for MOs.  It contains utility functions that are
// needed by most KSes and MOs.
//
//-------------------------------------------------------------------------------

class NQBaseMO
{
public:
    NQBaseMO();
    virtual ~NQBaseMO();

    //---------------------------------------------------------------------------
    //
    // This function returns a reference to an NQAMEnvironment object, which
    // contains many settings for the AppManager environment.
    //
    //---------------------------------------------------------------------------

    NQAMEnvironment & 
    GetAMEnvironment();

    //---------------------------------------------------------------------------
    //
    // This function sets a reference to an NQExtWrapper object, which provides
    // a layer of abstraction between the MO and the NQExt functions.  This
    // wrapper hides the differences between the NQExt functions on Windows and
    // UNIX and makes it possible to run the MO outside the AppManager 
    // environment for easy unit testing.
    //
    //---------------------------------------------------------------------------

    NQExtWrapper &
    GetNQExt();

    //---------------------------------------------------------------------------
    //
    // This function sets a property in the MO.  Subclasses may support 
    // additional properties.  However, to avoid naming collisions, NQBaseMO
    // reserves all property names that begin with an underscore ("_").  
    // Subclass-specific properties should begin with a lowercase letter.
    //
    // Parameters:
    // - propertyName
    //     The name of the property.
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
    //   NQBaseMO assumes ownership of the NQValue object and is responsible
    //   for deleting it.
    //
    //---------------------------------------------------------------------------

    void 
    SetProperty(
        const _TCHAR *   propertyName, 
        NQValue *        propertyValue,
        const char *     fromFile = NULL,
        int              fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function gets a property of the MO.  
    //
    // Parameters:
    // - propertyName
    //     The name of the property.
    //
    // Notes:
    //   If the property has not been set, this function returns a reference
    //   to an NQValue object whose type is NQ_UNDEFINED.
    //
    //---------------------------------------------------------------------------

    const NQValue &
    GetProperty(
        const _TCHAR *   propertyName,
        const char *     fromFile = NULL,
        int              fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function gets a lock for the current thread.  If another thread
    // has the lock for the same "functionName", the current thread will block
    // until the lock is available.
    //
    // A thread cannot hold two locks simultaneously, since doing so can easily
    // lead to deadlocks (e.g., thread 1 locks "a" then "b", thread 2 locks "b"
    // then "a").  To prevent this, this function will throw an assertion if
    // a thread tries to obtain a second lock before releasing the first lock.
    //
    // Parameters:
    // - functionName
    //     The name of the function that should be protected with the lock.
    // - fromFile
    //     The name of the source code file from which the function was called.
    // - fromLine
    //     The line number within that file.
    //
    // Notes:
    //   If an exception occurs and the call to ReleaseThreadLock is bypassed,
    //   the destructor for NQBaseMO is responsible for releasing the lock.
    //
    //---------------------------------------------------------------------------

    void 
    GetThreadLock(
        const char *     functionName, 
        const char *     fromFile = NULL,
        int              fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function releases a lock obtained by a thread.  
    //
    // Parameters:
    // - functionName
    //     The name of the function that has been protected with a lock.
    //
    //---------------------------------------------------------------------------

    void 
    ReleaseThreadLock(
        const char *     functionName,
        const char *     fromFile = NULL,
        int              fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function returns a code for the platform on which the agent
    // is running.
    //
    // Parameters:
    // - none
    //
    // Returns:
    //   An integer that indicates which operating system the agent is
    //   running on.  
    //     Windows - PLATFORM_WINDOWS
    //     Solaris - PLATFORM_SOLARIS
    //     Linux   - PLATFORM_LINUX
    //     HP-UX   - PLATFORM_HPUX
    //     AIX     - PLATFORM_AIX
    //
    //---------------------------------------------------------------------------

    int
    GetPlatformCode(
        const char *     fromFile = NULL,
        int              fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function compares two version strings.
    //
    // Parameters:
    // - versionA
    //   One version string.
    // - versionB
    //   Another version string.
    // - numTokensToCompare
    //   The number of tokens (between 1 and 4) to compare in the version 
    //   strings.  If one of the version strings does not have the specified 
    //   number of tokens, it is padded with ".0" as many times as needed to
    //   reach the specified number of tokens.
    //
    // Returns:
    //   -1 if versionA is earlier than versionB
    //   0 if versionA and versionB are the same
    //   1 if versionA is later than versionB
    //
    //---------------------------------------------------------------------------

    static
    int
    CompareVersionStrings(
        const _TCHAR *   versionA,
        const _TCHAR *   versionB,
        unsigned int     numTokensToCompare = 4,
        const char *     fromFile = NULL,
        int              fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function gets a property that has been set for one of the datastream
    // definitions that has been passed to the MO.
    //
    // Parameters:
    // - datastreamName
    //     The name of a datastream.
    // - propertyName
    //     The name of the property.
    //
    // Notes:
    //   If the property has not been set, this function returns a reference
    //   to an NQValue object whose type is NQ_UNDEFINED.
    //
    //---------------------------------------------------------------------------

    const NQValue &
    GetDatastreamProperty(
        const _TCHAR *   datastreamName,
        const _TCHAR *   propertyName,
        const char *     fromFile = NULL,
        int              fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function gets a property that has been set for one of the thresholds
    // of a datastream.
    //
    // Parameters:
    // - datastreamName
    //     The name of a datastream.
    // - thresholdIndex
    //     A zero-based index into the list of thresholds for the datastream.
    // - propertyName
    //     The name of the property.
    //
    // Notes:
    //   If the property has not been set, this function returns a reference
    //   to an NQValue object whose type is NQ_UNDEFINED.
    //
    //---------------------------------------------------------------------------

    const NQValue &
    GetThresholdProperty(
        const _TCHAR *   datastreamName,
        unsigned int     thresholdIndex,
        const _TCHAR *   propertyName,
        const char *     fromFile = NULL,
        int              fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function gets a property that has been set for one of the event code
    // definitions that has been passed to the MO.
    //
    // Parameters:
    // - eventCode
    //     The event code.
    // - propertyName
    //     The name of the property.
    //
    // Notes:
    //   If the property has not been set, this function returns a reference
    //   to an NQValue object whose type is NQ_UNDEFINED.
    //
    //---------------------------------------------------------------------------

    const NQValue &
    GetEventFlagsProperty(
        const _TCHAR *   eventCode,
        const _TCHAR *   propertyName,
        const char *     fromFile = NULL,
        int              fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function gets a property of one of the Knowledge Script parameter
    // definitions that has been passed to the MO.
    //
    // Parameters:
    // - ksParameterName
    //     The name of a KS parameter.
    // - propertyName
    //     The name of the property.
    //
    // Notes:
    //   If the property has not been set, this function returns a reference
    //   to an NQValue object whose type is NQ_UNDEFINED.
    //
    //---------------------------------------------------------------------------

    const NQValue &
    GetKsParameterProperty(
        const _TCHAR *   ksParameterName,
        const _TCHAR *   propertyName,
        const char *     fromFile = NULL,
        int              fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function returns the message template associated with a symbolic
    // message ID.  
    //
    // Parameters:
    // - messageID
    //     A symbolic name associated with a message template.
    //
    // Notes:
    //   If there is no template associated with the symbolic message ID, an
    //   empty string is returned.
    //
    //---------------------------------------------------------------------------

    const STD_WSTRING
    GetMessageTemplate(
        const _TCHAR *   messageID,
        const char *     fromFile = NULL,
        int              fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function validates the properties and KS parameters that have been
    // passed to the MO.  
    //
    // The return value is a string that contains descriptions of the invalid
    // settings.  If all settings are valid, this function returns an empty 
    // string.
    //
    //---------------------------------------------------------------------------

    virtual
    STD_WSTRING
    Validate(
        const char *     fromFile = NULL,
        int              fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function sets an internal iterator to point to the first of the
    // selected TreeView objects.
    //
    //---------------------------------------------------------------------------

    bool 
    MoveToFirstTreeViewObject(
        const char *     fromFile = NULL,
        int              fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function moves an internal iterator to point to the next 
    // selected TreeView object.
    //
    //---------------------------------------------------------------------------

    bool 
    MoveToNextTreeViewObject(
        const char *     fromFile = NULL,
        int              fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function checks a results object to make sure that the results
    // contains all of the required datastreams and that the values for those 
    // datastreams are of the proper types.  If not, the _eventCode property
    // in the results object is set to EVENT_CODE_INTERNAL_FAILURE and the
    // _eventMsgArguments is set to a single element list containing a string
    // that explains what is invalid in the results object.
    //
    // Parameters:
    // - results
    //     A results object to check.
    //
    //---------------------------------------------------------------------------

    void
    ValidateResults(
        NQTreeViewObjectResults & results,
        const char *              fromFile = NULL,
        int                       fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function calculates the deltas for the datastreams whose 
    // _calculateDelta property is true.
    //
    // As a sanity check, if the value of any of these types of datastreams is
    // less than the value on the previous iteration, a new baseline is 
    // established.
    //
    // Parameters:
    // - results
    //     A reference to the results for a TreeView object.
    //
    //---------------------------------------------------------------------------

    void
    CalculateDeltaBetweenIterations(
        NQTreeViewObjectResults & results,
        const char *              fromFile = NULL,
        int                       fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function checks to see if the threshold(s) for datastreams have
    // been crossed.  If so, it sets the _thresholdCrossed property to true for 
    // that datastream, along with the _threshold and _eventSeverity properties.
    //
    // This function doesn't actually create an event for the threshold crossing.
    // The KS will create the event based on the settings in the results object.
    //
    // Parameters:
    // - results
    //     A reference to the results for a TreeView object.
    //
    //---------------------------------------------------------------------------

    void
    CheckIfThresholdsCrossed(
        NQTreeViewObjectResults & results,
        const char *              fromFile = NULL,
        int                       fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function returns the value of an object detail of the TreeView object
    // that is currently being processed.
    //
    // Parameters:
    // - detailName
    //     The name of the detail that should be retrieved for the TreeView
    //     object.
    //
    //---------------------------------------------------------------------------

    STD_WSTRING  
    GetCurrentTreeViewObjectDetail(
        const _TCHAR *   detailName,
        const char *     fromFile = NULL,
        int              fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function returns the value of an object detail of the TreeView object
    // that is currently being processed.
    //
    // Parameters:
    // - objectTypeIndex
    //     An index into the list of object types for the TreeView object whose
    //     detail will be retrieved.
    // - objectInstanceIndex
    //     An index into the list of instances of the specified object type for
    //     the TreeView object whose detail will be retrieved.
    // - detailName
    //     The name of the detail that should be retrieved for the TreeView
    //     object.
    //
    //---------------------------------------------------------------------------

    STD_WSTRING  
    GetTreeViewObjectDetail(
        long             objectTypeIndex,
        long             objectInstanceIndex,
        const _TCHAR *   detailName,
        const char *     fromFile = NULL,
        int              fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function returns the object type and name for the TreeView object
    // that is currently being processed.  The string will be of the 
    // form:  "OBJECT_TYPE = name". 
    //
    // This function also takes into account whether the name should be
    // fullpath or not.
    //
    //---------------------------------------------------------------------------

    STD_WSTRING
    GetCurrentTreeViewObjectName(
        const char *   fromFile = NULL,
        int            fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function returns the leaf name of the TreeView object that is
    // currently being processed.  It does not include any fullpath information.
    //
    //---------------------------------------------------------------------------

    STD_WSTRING
    GetCurrentTreeViewObjectLeafName(
        const char *   fromFile = NULL,
        int            fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function returns an index for the object type that is currently being
    // processed.
    //
    //---------------------------------------------------------------------------

    long
    GetCurrentObjectTypeIndex(
        const char *   fromFile = NULL,
        int            fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function returns the object type for the TreeView object that is 
    // currently being processed.
    //
    //---------------------------------------------------------------------------

    STD_WSTRING
    GetCurrentObjectTypeAsString(
        const char *   fromFile = NULL,
        int            fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function returns an index for the TreeView object that is currently 
    // being processed.
    //
    //---------------------------------------------------------------------------

    long
    GetCurrentObjectInstanceIndex(
        const char *   fromFile = NULL,
        int            fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function returns the message template to use in the detail table
    // for an internal failure.
    //
    //---------------------------------------------------------------------------

    static
    const STD_WSTRING
    GetMessageTemplateForInternalFailure(
        const char *   fromFile = NULL,
        int            fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function returns the version of the AM SDK that was used to
    // generate the KS
    //
    //---------------------------------------------------------------------------

    static
    const STD_WSTRING
    GetAMSDKVersionUsedByKS(
        const char *   fromFile = NULL,
        int            fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function sets a pointer to the "principal" MO for a KS.  That MO is
    // the one that has all of the properties that were set by the KS and is
    // responsible for most of the functions that KSes will call.  The 
    // "principal" MO will be used to perform those functions.
    //
    // Parameters:
    // - pPrincipalMO
    //   A pointer to the principal MO
    //
    //---------------------------------------------------------------------------

    void
    SetPrincipalMO(
        NQBaseMO *     pPrincipalMO,
        const char *   fromFile = NULL,
        int            fromLine = 0);

protected:
    //---------------------------------------------------------------------------
    //
    // This function validates that the _value property and _type properties
    // do not conflict.  If they do conflict, this function throws an
    // NQInvalidArgument exception.
    //
    // Parameters:
    // - key
    //     The name of a parameter to check.
    // - valuePropertyName
    //     The name of the value property (either _value or _threshold)
    // - functionName
    //     The name of the function in the KS that set the property.
    // - valueProperty
    //     The value for the value property.
    // - typeProperty
    //     The value for the _type property
    // - descrProperty
    //     The value for a property that gives the name of the value property
    //     (either the name of the datastream or the threshold).
    // - ksParm
    //     A map containing the encompassing properties (either a datastream
    //     or a threshold).
    //
    //---------------------------------------------------------------------------

    void 
    ValidateDataType(
        const STD_WSTRING & key,
        const _TCHAR *      valuePropertyName,
        const _TCHAR *      functionName,
        NQValue *           valueProperty,
        NQValue *           typeProperty,
        NQValue *           descrProperty,
        NQMapValue *        ksParm);

    //---------------------------------------------------------------------------
    //
    // These two functions check if a value contains a valid representation of a
    // number.
    //
    // Parameters:
    // - value
    //     The value to check.
    // - bMustBeInteger
    //     If true, makes sure that the value represents an integer and not
    //     a floating point number.
    //
    //---------------------------------------------------------------------------

    bool
    IsValidNumber(
        const _TCHAR * value,
        bool           bMustBeInteger,
        const char *   fromFile = NULL,
        int            fromLine = 0);

    bool
    IsValidNumber(
        NQValue *    value,
        bool         bMustBeInteger,
        const char * fromFile = NULL,
        int          fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function validates that a value is between any specified min and
    // max values.  If it does not, this functions throws an NQInvalidArgument
    // exception.
    //
    // Parameters:
    // - valueProperty
    //     The value to check.
    // - descrProperty
    //     A description of the value property.
    // - ksParm
    //     A map containing the _minValue and _maxValue properties.
    //
    //---------------------------------------------------------------------------

    void
    ValidateWithMinMaxValues(
        NQValue *    valueProperty,
        NQValue *    descrProperty,
        NQMapValue * ksParm,
        const char * fromFile = NULL,
        int          fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function examines the values of datastreams whose values are
    // calculated as the delta between iterations to determine if a new baseline
    // must be established.
    //
    // Parameters:
    // - objectType
    //     The object type of the TreeView object that is currently being
    //     processed.
    // - objectIndex
    //     An index into the list of TreeView objects whose object type is
    //     specified by the objectType parameter.
    // - results
    //     The results object for the current TreeView object.
    // - bIsDynamicObject
    //     Are the results for a dynamic object?
    //
    //---------------------------------------------------------------------------

    void
    CheckValuesToSeeIfBaselineEstablished(
        const _TCHAR *            objectType,
        unsigned long             objectIndex,
        NQTreeViewObjectResults & results,
        bool                      bIsDynamicObject,
        const char *              fromFile = NULL,
        int                       fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // This function calculates the delta between iterations for datastreams
    // whose datastream property _calculateDelta is true.
    //
    // Parameters:
    // - results
    //     The results object for the current TreeView object.
    //
    //---------------------------------------------------------------------------

    void
    CalculateDeltas(
        NQTreeViewObjectResults & results,
        const char *              fromFile = NULL,
        int                       fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // Protected instance variables:
    // - m_amEnvironment
    //     An NQAMEnvironment object, which contains several settings necessary
    //     in the App Manager environment.
    // - m_recognizedDataTypes
    //     A handle to a structure that contains the names of data types
    //     recognized by NQBaseMO.
    // - m_requiredObjectTypeOrder
    //     The object types for the KS in the order in which they must be
    //     processed.
    // - m_objectTypeDelimiter
    //     The character used as a delimiter in the object details passed to
    //     the KS.
    // - m_fullpathDelimiter
    //     The character used as a delimiter between tokens in full path
    //     object names.
    // - m_bIsFullpath
    //     True if the object names passed to the KS are full path object names.
    // - m_principalMO
    //     Used only in cases where a single KS uses multiple MOs.  The
    //     properties that a KS sets will be set in the "principal" MO.
    //     All of the other MOs have a pointer to the "principal" MO so that
    //     they can get properties out of it.
    //
    //---------------------------------------------------------------------------

    NQAMEnvironment           m_amEnvironment;

    void *                    m_recognizedProperties;
    void *                    m_recognizedDatastreamProperties;
    void *                    m_recognizedDataTypes;

    NQStringList              m_requiredObjectTypeOrder;
    _TCHAR                    m_objectTypeDelimiter;
    _TCHAR                    m_fullpathDelimiter;
    bool                      m_bIsFullpath;

    NQBaseMO *                m_principalMO; // no ownership
    
private:
    //
    // These two functions are intentionally declared private and
    // are not implemented.
    //
    NQBaseMO(const NQBaseMO &);
    NQBaseMO & operator=(const NQBaseMO &);

    //---------------------------------------------------------------------------
    //
    // Functions for initializing ...
    //
    //---------------------------------------------------------------------------

    void InitializeRecognizedDataTypes();
    void InitializeMessageTemplates();

    //---------------------------------------------------------------------------
    //
    // Functions for cleaning up ...
    //
    //---------------------------------------------------------------------------

    void CleanUpMessageTemplateMap();
    void CleanUpBaseMOMap();

    //---------------------------------------------------------------------------
    //
    // This function returns a numeric ID assigned to each data type name.
    // The constants for the numeric IDs are defined at the top of this file.
    //
    // Parameters:
    // - dataTypeName
    //     The name of a datatype.
    //
    //--------------------------------------------------------------------------

    int
    GetDataTypeID(
        const STD_WSTRING & dataTypeName,
        const char *        fromFile = NULL,
        int                 fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // Functions for validating properties ...
    //
    //---------------------------------------------------------------------------

    void ValidateProperties();
    void ValidateMessageTemplates();
    void ValidateObjectDetails();
    void ValidateKsParameters();
    void ValidateDatastreams();
    void ValidateEventFlags();

    void
    ValidateDatastreamProperties(
        const STD_WSTRING & key,
        NQMapValue &        datastream);

    //---------------------------------------------------------------------------
    //
    // This function generates a unique ID for a datastream
    //
    //---------------------------------------------------------------------------

    void
    GenerateDatastreamID(
        NQTreeViewObjectResults & results,
        const STD_WSTRING &       datastreamName,
        unsigned int              datastreamIndex,
        const char *              fromFile = NULL,
        int                       fromLine = 0);

    //---------------------------------------------------------------------------
    //
    // Private instance variables:
    // - m_properties
    //     A map that holds the properties of the MO.  These properties
    //     can be set / queried with the SetProperty and GetProperty functions.
    // - m_objectDetails
    //     A map that holds the object details for the TreeView objects
    //     on which the KS was dropped.  These details can be accessed via
    //     the GetObjectDetail function.
    // - m_messageTemplates
    //     A map that holds the message templates.  The message template for
    //     a symbolic message name can be retrieved with the GetMessageTemplate
    //     function.
    // - m_ksParameters
    //     A map that holds the properties of the KS's parameters.  These
    //     properties can be retrieved with the GetKsParameterProperty function.
    // - m_datastreams
    //     A map that holds the properties of a KS's datastreams.  These
    //     properties can be retrieved with the GetDatastreamProperty function.
    // - m_bValidateProperties
    //     Indicates whether the properties have been validated.
    // - m_bTreeViewIteratorSet
    //     Indicates whether the internal iterator for the TreeView objects
    //     has been initialized.
    // - m_bIsCurrentObjectSet
    //     Indicates whether a TreeView object is currently being processed.
    // - m_bCheckIfBaselineEstablished
    //     Indicates if any datastreams have the _calculateDelta property is 1.
    // - m_bLastIterationTimeChecked
    //     Indicates if we've already checked the last iteration time to see
    //     if we've come out of a maintenance window or begun a scheduling
    //     block.
    // - m_bNeedNewBaselines
    //     Indicates that new baselines are needed for datastreams whose
    //     _calcualteDelta property is 1.
    // - m_currentObjectTypeIndex
    //     An index into m_requiredObjectTypeOrder for the current TreeView
    //     object.
    // - m_numObjectTypes
    //     The number of different object types used by the KS.
    // - m_currentObjectIndex
    //     An index into the list of the current object type for the current
    //     TreeView object.
    // - m_numObjectsOfCurrentType
    //     The number of instances of the current object type.
    // - m_threadLockFunction
    //     The name of a function being protected with a lock.
    // - m_threadLockCallStack
    //     A call stack taken at the time a thread lock was requested.
    //     This is only used if a thread attempts to hold more than one lock
    //     at a time.
    // - m_threadLock
    //     A handle to an internal structure used to serialize access to
    //     thread-unsafe functions.
    // - m_amsdkVersionForKS
    //     A string that identifies the version of the AM SDK that was 
    //     used to generate the KS.
    //
    //---------------------------------------------------------------------------

    NQMapValue *              m_properties;
    NQMapValue *              m_objectDetails;
    NQMapValue *              m_messageTemplates;
    NQMapValue *              m_ksParameters; // Points to a map within m_properties
    NQMapValue *              m_datastreams;  // Points to a map within m_properties
    NQMapValue *              m_eventFlags;   // Points to a map within m_properties

    bool                      m_bValidatedProperties;
    bool                      m_bTreeViewIteratorSet;
    bool                      m_bIsCurrentObjectSet;

    bool                      m_bCheckIfBaselineEstablished;
    bool                      m_bLastIterationTimeChecked;
    bool                      m_bNeedNewBaselines;

    unsigned int              m_currentObjectTypeIndex;
    unsigned int              m_numObjectTypes;
    unsigned int              m_currentObjectIndex;
    unsigned int              m_numObjectsOfCurrentType;

    STD_STRING                m_threadLockFunction;
    STD_WSTRING               m_threadLockCallStack;
    void *                    m_threadLock;

    STD_WSTRING               m_amsdkVersionForKS;
};

#endif /* NQBaseMO_H_INCLUDED */
