##############################################################################
#
# Global Constants and Variables
#
##############################################################################

#
# Global map for message templates
#
my %messageTemplates;

#
# Global name of current object
#     used in various create event/abort script calls
#
my $currentObjectName;

#
# Constants for the application module
#
my $MODULE_NAME = "@@MODULE_NAME@@";
my $APPLICATION_NAME = "@@APPLICATION_NAME@@";
my $MODULE_VERSION = "@@MODULE_VERSION@@";

#
# Constants for the XML detail builder
#
my $NQ_DATA_DETAIL             = 0;
my $NQ_EVENT_DETAIL            = 1;

my $NQ_CELL_TYPE_STRING        = 0;
my $NQ_CELL_TYPE_BOOLEAN       = 1;
my $NQ_CELL_TYPE_LONG          = 2;
my $NQ_CELL_TYPE_DOUBLE        = 3;
my $NQ_CELL_TYPE_DATETIME      = 4;
my $NQ_CELL_TYPE_URL           = 5;

my $NQ_TABLE_TYPE_ROW_BASED    = 0;
my $NQ_TABLE_TYPE_COLUMN_BASED = 1;

my $NQ_INTERNAL_FAILURE_GUID   = "{B34A3DCD-2515-471e-B226-9EB31AE02143}";

#
# Constants for event codes
#
# - Common
#
my $EVENT_CODE_NO_EVENT          = "EVENT_CODE_NO_EVENT";
my $EVENT_CODE_INTERNAL_FAILURE  = "EVENT_CODE_INTERNAL_FAILURE";

#
# - Script-specific
#
@@EVENT_SET_CONSTANTS@@
