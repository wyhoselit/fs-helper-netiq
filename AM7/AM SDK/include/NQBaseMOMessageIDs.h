//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef NQBaseMOMessageIDs_H_INCLUDED
#define NQBaseMOMessageIDs_H_INCLUDED

//-------------------------------------------------------------------------------
//
// These constants are values that are used to initialize message templates
//
//-------------------------------------------------------------------------------

static const unsigned long MSG_VALUE_TOO_SMALL                     = 0;
static const unsigned long MSG_VALUE_TOO_LARGE                     = 1;
static const unsigned long MSG_VALUE_NOT_INTEGER                   = 2;
static const unsigned long MSG_INVALID_PORT_VALUE                  = 3;
static const unsigned long MSG_INVALID_FILENAME                    = 4;
static const unsigned long MSG_INVALID_DIRECTORY_NAME              = 5;
static const unsigned long MSG_INVALID_FILE_SINGLE_BACKSLASH       = 6;
static const unsigned long MSG_INVALID_FILE_DRIVE                  = 7;
static const unsigned long MSG_INVALID_FILE_TWO_BACKSLASHES        = 8;
static const unsigned long MSG_INVALID_FILE_ENDS_WITH_BACKSLASH    = 9;
static const unsigned long MSG_INVALID_FILE_ILLEGAL_CHARACTER      = 10;
static const unsigned long MSG_INVALID_FILE_TWO_SLASHES            = 11;
static const unsigned long MSG_INVALID_FILE_ENDS_WITH_SLASH        = 12;
static const unsigned long MSG_INVALID_HOSTNAME                    = 13;
static const unsigned long MSG_INVALID_HOSTNAME_TOO_LONG           = 14;
static const unsigned long MSG_INVALID_HOSTNAME_BEGIN_END_PERIOD   = 15;
static const unsigned long MSG_INVALID_HOSTNAME_TWO_PERIODS        = 16;
static const unsigned long MSG_INVALID_HOSTNAME_BEGIN_END_DASH     = 17;
static const unsigned long MSG_INVALID_HOSTNAME_ILLEGAL_CHARACTER  = 18;
static const unsigned long MSG_INVALID_IP_ADDRESS                  = 19;
static const unsigned long MSG_INVALID_IP_ADDRESS_MORE_THAN_4      = 20;
static const unsigned long MSG_INVALID_IP_ADDRESS_OUTSIDE_RANGE    = 21;
static const unsigned long MSG_INVALID_IP_ADDRESS_TOKEN_NOT_NUMBER = 22;
static const unsigned long MSG_INVALID_IP_ADDRESS_LESS_THAN_4      = 23;
static const unsigned long MSG_INVALID_PERCENTAGE                  = 24;
static const unsigned long MSG_INVALID_REAL_NUMBER                 = 25;
static const unsigned long MSG_INVALID_DATE_TIME                   = 26;
static const unsigned long MSG_INVALID_TIME                        = 27;
static const unsigned long MSG_INTERNAL_FAILURE_DETAIL2            = 28;
static const unsigned long MSG_INVALID_BOOLEAN                     = 29;

static const unsigned long NQBASEMO_FIRST_MESSAGE_ID = MSG_VALUE_TOO_SMALL;
static const unsigned long NQBASEMO_LAST_MESSAGE_ID  = MSG_INVALID_BOOLEAN;

#endif /* NQBaseMOMessageIDs_H_INCLUDED */
