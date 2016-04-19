//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef NQBaseMOMessageTemplates_H_INCLUDED
#define NQBaseMOMessageTemplates_H_INCLUDED

#include "NQPortableTypes.h"

//-------------------------------------------------------------------------------
//
// These constants map message IDs to symbolic names for the message IDs.
//
//-------------------------------------------------------------------------------

static const _TCHAR * messageNames [] = {
    _T("MSG_VALUE_TOO_SMALL"),
    _T("MSG_VALUE_TOO_LARGE"),
    _T("MSG_VALUE_NOT_INTEGER"),
    _T("MSG_INVALID_PORT_VALUE"),
    _T("MSG_INVALID_FILENAME"),
    _T("MSG_INVALID_DIRECTORY_NAME"),
    _T("MSG_INVALID_FILE_SINGLE_BACKSLASH"),
    _T("MSG_INVALID_FILE_DRIVE"),
    _T("MSG_INVALID_FILE_TWO_BACKSLASHES"),
    _T("MSG_INVALID_FILE_ENDS_WITH_BACKSLASH"),
    _T("MSG_INVALID_FILE_ILLEGAL_CHARACTER"),
    _T("MSG_INVALID_FILE_TWO_SLASHES"),
    _T("MSG_INVALID_FILE_ENDS_WITH_SLASH"),
    _T("MSG_INVALID_HOSTNAME"),
    _T("MSG_INVALID_HOSTNAME_TOO_LONG"),
    _T("MSG_INVALID_HOSTNAME_BEGIN_END_PERIOD"),
    _T("MSG_INVALID_HOSTNAME_TWO_PERIODS"),
    _T("MSG_INVALID_HOSTNAME_BEGIN_END_DASH"),
    _T("MSG_INVALID_HOSTNAME_ILLEGAL_CHARACTER"),
    _T("MSG_INVALID_IP_ADDRESS"),
    _T("MSG_INVALID_IP_ADDRESS_MORE_THAN_4"),
    _T("MSG_INVALID_IP_ADDRESS_OUTSIDE_RANGE"),
    _T("MSG_INVALID_IP_ADDRESS_TOKEN_NOT_NUMBER"),
    _T("MSG_INVALID_IP_ADDRESS_LESS_THAN_4"),
    _T("MSG_INVALID_PERCENTAGE"),
    _T("MSG_INVALID_REAL_NUMBER"),
    _T("MSG_INVALID_DATE_TIME"),
    _T("MSG_INVALID_TIME"),
    _T("MSG_INTERNAL_FAILURE_DETAIL2"),
    _T("MSG_INVALID_BOOLEAN"),
};

//-------------------------------------------------------------------------------
//
// These constants are default values that will be used for message templates
// unless overridden by a Knowledge Script or subclass of NQBaseMO.
//
// These constants are necessary to handle extreme cases where something fails
// before a Knowledge Script or subclass has a chance to set the 
// "_messageTemplates" property, or if a Knowledge Script or subclass simply
// does not set the "_messageTemplates" property.
//
//-------------------------------------------------------------------------------

static const _TCHAR * messageTemplates [] = {
    _T("The smallest value allowed for the \"%1\" parameter (\"%2\") is %3."),
    _T("The largest value allowed for the \"%1\" parameter (\"%2\") is %3."),
    _T("The value for the \"%1\" parameter (\"%2\") must be an integer."),
    _T("The value for the \"%1\" parameter (\"%2\") must be a port number ")
        _T("between 1 and 65535."),
    _T("The value for the \"%1\" parameter (\"%2\") is an invalid filename.  %3"),
    _T("The value for the \"%1\" parameter (\"%2\") is an invalid directory name.  %3"),
    _T("It cannot be a single backslash (\"\\\")."),
    _T("The drive name is invalid.  You may have forgotten a backslash (\"\\\") ")
        _T("after the colon (\":\")."),
    _T("It cannot contain two backslashes (\"\\\") in a row."),
    _T("It cannot end with a backslash (\"\\\")."),
    _T("It contains an illegal character (\"%1\")."),
    _T("It cannot contain two slashes (\"/\") in a row."),
    _T("It cannot end with a slash (\"/\")."),
    _T("The value for the \"%1\" parameter (\"%2\") is an invalid hostname.  %3"),
    _T("It must be between 1 and 254 characters long."),
    _T("It cannot begin or end with a period (\".\")."),
    _T("It cannot contain two periods (\".\") in a row."),
    _T("It cannot contain a token that begins or ends with a dash (\"-\")."),
    _T("It contains an illegal character (\"%1\")."),
    _T("The value for the \"%1\" parameter (\"%2\") is an invalid IP address.  %3"),
    _T("It contains more than 4 numbers separated by periods."),
    _T("One of the numbers (\"%1\") is outside the range of 0 - 255."),
    _T("One of the tokens (\"%1\") is not a number."),
    _T("It contains less than 4 numbers separated by periods."),
    _T("The value for the \"%1\" parameter (\"%2\") is an invalid percentage."),
    _T("The value for the \"%1\" parameter (\"%2\") is an invalid real number."),
    _T("The value for the \"%1\" parameter (\"%2\") must be ")
        _T("of the form YYYY-MM-DD HH:MM:SS."),
    _T("The value for the \"%1\" parameter (\"%2\") must be ")
        _T("of the form HH:MM:SS."),
    _T("An internal failure occurred that prevented the current iteration of the ")
        _T("job from completing.  The following information should be provided to NetIQ Support."),
    _T("The value for the \"%1\" parameter (\"%2\") must be either 0 or 1."),
};

#endif /* NQBaseMOMessageTemplates_H_INCLUDED */
