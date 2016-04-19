<PROLOGUE>
<![CDATA[

###
### Copyright (c) 2004  NetIQ Corporation. All rights reserved.
###

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>@@FILE_NAME@@</Name>
  <Desc>@@SCRIPT_DESC@@</Desc>
  <Version>
    <AppManID>4.6.204.0</AppManID>
    <KSVerID>1.0</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>1</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>@@PLATFORMS@@</Platform>
</KSID>

<ObjType fullpath="1" dropfolderlist="0" styleversion="4">
@@OBJECT_TYPES@@</ObjType>

@@SCHEDULE@@

<DataSrc></DataSrc>

<Parameter>
  <Desc>@@PARAMS_DESC@@</Desc>
@@PARAMETERS@@
  <Param name="$AKPID">
    <Desc>Action taken</Desc>
    <Value>AKP_NULL</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<ScriptDef>
  <Script language="perl">
<![CDATA[

use strict;
use NetIQ::Nqext;

##############################################################################
#
# How to make typical customizations to this KS:
#
# - Changing the text of a short or detailed event message:
#
#   Based on the text that you see for the short or detailed event message,
#   find the message template in the SetMessageTemplates function that was 
#   used to produce that text and change it as you see fit.
#
##############################################################################

#include "CommonVariables.pl"

##############################################################################
#
# Main
#
##############################################################################

my $ref_mo = undef;
@@ADDITIONAL_MO_DEFS@@
# Initialize current object name
$currentObjectName = "";

#
# Message templates must be available immediately
#
SetMessageTemplates();

eval 'require "@@MO_PACKAGE_DIR@@/@@MO_PACKAGE_NAME@@.pm"';
@@ADDITIONAL_MO_INSTALLED_CHECKS@@
#
# Check to make sure the MO has been installed
#
if (! AnyInternalErrorsOccurred($ref_mo)) {
    eval {
        $ref_mo = @@MO_PACKAGE_DIR@@::@@MO_PACKAGE_NAME@@::@@MO_CLASS_NAME@@->new();

        #
        # Change the trace level to a value > 0
        # to turn on tracing
        #
        $ref_mo->SetTraceLevel(0);
@@ADDITIONAL_MO_CREATES@@        
        #
        # Tell the MO about the properties for this KS
        #
        SetProperties($ref_mo);

        #
        # Validate the parameters for the KS
        #
        if (AreScriptParametersValid($ref_mo)) {
            # 
            # Perform operation and create events
            #
            PerformOperationAndHandleResults($ref_mo);
        }
    };

    #
    # Handle any internal errors in the code that occurred
    # within the scope of the eval block.
    #
    AnyInternalErrorsOccurred($ref_mo);

    eval {
        if ($ref_mo) {
            $ref_mo->DESTROY();
            $ref_mo = undef;
        }
@@ADDITIONAL_MO_DELETES@@
    };
}


##############################################################################
#
# PerformOperationAndHandleResults
#
##############################################################################

sub PerformOperationAndHandleResults {
    my $ref_mo = $_[0];

    $ref_mo->Trace(1, "==> PerformOperationAndHandleResults");

    my $anyMoreTreeViewObjects = $ref_mo->MoveToFirstTreeViewObject();

    #
    # Loop through the list of TreeView objects on which
    # the KS was dropped
    #
    while ($anyMoreTreeViewObjects) {

        # 
        # Update current tree view object
        # 
        $currentObjectName = $ref_mo->GetCurrentTreeViewObjectName();
        $ref_mo->Trace(2, "    currentObjectName = $currentObjectName");

        #
        # Create the results object
        #
        my $ref_results = @@MO_PACKAGE_DIR@@::@@MO_PACKAGE_NAME@@::NQTreeViewObjectResults->new();

        #
        # Perform the operation on the application
        #
@@MO_FUNCTION_CALLS@@

        #
        # Check the results to make sure the required properties
        # are present and the values are of the correct type
        #
        $ref_mo->ValidateResults($ref_results);

        #
        # If any events occurred while performing the operation,
        # create the appropriate events
        #
        if ($ref_results->GetProperty("_eventCode") ne 
                $EVENT_CODE_NO_EVENT) {
            if ($ref_results->GetProperty("_doEvent")) {
                HandleEventOnCurrentObject($ref_mo, $ref_results);
            }
        }        

        $anyMoreTreeViewObjects = $ref_mo->MoveToNextTreeViewObject();
    }

    $ref_mo->Trace(1, "<== PerformOperationAndHandleResults");
}


#include "CommonFunctions.pl"
#include "CommonDetailFunction.pl"
#include "CommonErrorFunctions.pl"
#include "CommonOperationFunctions.pl"
@@INCLUDE_FILES@@

]]>
</Script>
</ScriptDef>

