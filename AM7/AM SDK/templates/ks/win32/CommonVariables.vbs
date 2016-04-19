'##############################################################################
'#
'# Global Constants and Variables
'#
'##############################################################################

'#
'# Global map for message templates
'#
Dim gobjMessageTemplates

'#
'# Global name of current object
'#     used in various create event/abort script calls
'#
Dim gstrCurrentObjectName
@@ADDITIONAL_MO_DEFS@@
'#
'# Global variables for tracing stack
'#
Dim garrTraceLabels
Dim gintIndex
Redim garrTraceLabels(20)
gintIndex = -1
'#
'# Constants for the application module
'#
Const gstrModuleName = "@@MODULE_NAME@@"
Const gstrApplicationName = "@@APPLICATION_NAME@@"
Const gstrModuleVersion = "@@MODULE_VERSION@@"

'#
'# Constants for the XML detail builder
'#
Const gintNQ_DATA_DETAIL             = 0
Const gintNQ_EVENT_DETAIL            = 1

Const gintNQ_CELL_TYPE_STRING        = 0
Const gintNQ_CELL_TYPE_BOOLEAN       = 1
Const gintNQ_CELL_TYPE_LONG          = 2
Const gintNQ_CELL_TYPE_DOUBLE        = 3
Const gintNQ_CELL_TYPE_DATETIME      = 4
Const gintNQ_CELL_TYPE_URL           = 5

Const gintNQ_TABLE_TYPE_ROW_BASED    = 0
Const gintNQ_TABLE_TYPE_COLUMN_BASED = 1

Const gintNQ_INTERNAL_FAILURE_GUID = "{B34A3DCD-2515-471e-B226-9EB31AE02143}"

'#
'# Constants for event codes
'#
'# - Common
'#
Const EVENT_CODE_NO_EVENT         = "EVENT_CODE_NO_EVENT"
Const EVENT_CODE_INTERNAL_FAILURE = "EVENT_CODE_INTERNAL_FAILURE"

'#
'# - Script-specific
'#
@@EVENT_SET_CONSTANTS@@
