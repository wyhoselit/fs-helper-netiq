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
# - Changing a datastream legend:
#
#   A datastream legend is created by taking a prefix for the legend, 
#   adding instance-specific qualifiers, and finally adding units for the
#   datastream.  
#
#   The legend is built using the MSG_DATASTREAM_LEGEND message template.
#   You may change this template to change the text that separates the
#   legend prefix, the instance-specific qualifiers, and the units.  You
#   may even switch the order of the legend prefix and instance-specific
#   qualifiers.  
#
#   To change a legend prefix, look in the SetDatastreamProperties
#   function for the legend prefix and change it as you see fit.
#
#   If the combination of these two steps does not produce the legend that
#   you would like, you will need to make the following change:
#
#   - In the HandleCreateData function, add your customized code to
#     build the datastream legend and pass it as the second parameter
#     in the call to CreateData.
#
##############################################################################

#include "CommonVariables.pl"
#include "CommonMonitorVariables.pl"

##############################################################################
#
# Main
#
##############################################################################

my $ref_mo = undef;
@@ADDITIONAL_MO_DEFS@@
my $nqacutilInstalled = 1;
eval 'require "NetIQ/NQACUtil.pm"';

if ($@) {
    $nqacutilInstalled = 0;
}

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
            # Collect data and create events
            #
            CollectDataAndHandleResults($ref_mo);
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
# CollectDataAndHandleResults
#
##############################################################################

sub CollectDataAndHandleResults {
    my $ref_mo = $_[0];

    $ref_mo->Trace(1, "==> CollectDataAndHandleResults");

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

        #
        # Create the results object
        #
        my $ref_results = @@MO_PACKAGE_DIR@@::@@MO_PACKAGE_NAME@@::NQTreeViewObjectResults->new();

        #
        # Retrieve raw values from the application being monitored
        #
@@MO_FUNCTION_CALLS@@

        #
        # Check the results to make sure the required datastreams 
        # are present and the values are of the correct type
        #
        $ref_mo->ValidateResults($ref_results);

        #
        # Get the number of dynamic object results
        #
        my $numDynamicResults = $ref_results->GetNumberOfDynamicObjectResults;

        #
        # Loop through the dynamic object results
        #
        for (my $i = 0; $i < $numDynamicResults; $i++) {
            my $ref_dynamicResults = $ref_results->GetDynamicObjectResults($i);

            #
            # If any events occurred while collecting data,
            # create the appropriate events
            #
            if ($ref_dynamicResults->GetProperty("_eventCode") ne 
                    $EVENT_CODE_NO_EVENT) {
                if ($ref_dynamicResults->GetProperty("_doEvent")) {
                    HandleEventOnCurrentObject($ref_mo, $ref_dynamicResults);
                }
            }        

            #
            # If the data was collected successfully,
            #     calculate delta values as needed
            #     check for threshold crossings
            #     create datastreams and threshold events as needed
            #
            if ($ref_dynamicResults->GetProperty("_doDatastreams")) {
                $ref_mo->CalculateDeltaBetweenIterations($ref_dynamicResults);
                $ref_mo->CheckIfThresholdsCrossed($ref_dynamicResults);
                HandleResults($ref_mo, $ref_dynamicResults);
            }
        }

        $anyMoreTreeViewObjects = $ref_mo->MoveToNextTreeViewObject();
    }

    $ref_mo->Trace(1, "<== CollectDataAndHandleResults");
}


##############################################################################
#
# FormatThresholdDetailsXML
#
##############################################################################

sub FormatThresholdDetailsXML {
    my $ref_mo                = $_[0];
    my $ref_results           = $_[1];
    my $datastreamName        = $_[2];

    $ref_mo->Trace(2, "==> FormatThresholdDetailsXML");

    my $datastreamType = 
        $ref_mo->GetDatastreamProperty($datastreamName, "_type");

    my $valueCellType;
    if ($datastreamType eq "Integer") {
        $valueCellType = $NQ_CELL_TYPE_LONG;
    }
    else {
        $valueCellType = $NQ_CELL_TYPE_DOUBLE;
    }  

    my $ref_xmlBuilder = @@MO_PACKAGE_DIR@@::@@MO_PACKAGE_NAME@@::NQXmlDetailBuilder->new($NQ_EVENT_DETAIL, 0);

    $ref_xmlBuilder->StartNewTable(
        "Threshold",
        $ref_mo->GetThresholdProperty(
            $datastreamName, 
            $ref_results->GetDatastreamProperty(
                $datastreamName, "_thresholdIndex"), 
            "_xmlGUID"), 
        $NQ_TABLE_TYPE_ROW_BASED,
        "", "Threshold Crossed");

    $ref_xmlBuilder->AddColumnDefinition(
        "Object", $NQ_CELL_TYPE_STRING, 64, undef, undef, 0, 4);
    $ref_xmlBuilder->AddColumnDefinition(
        $ref_mo->GetDatastreamProperty($datastreamName, "_legendPrefix"), 
        $valueCellType, 64, undef, undef, 0, 4);
    $ref_xmlBuilder->AddColumnDefinition(
        "Threshold", $valueCellType, 64, undef, undef, 0, 4);
    $ref_xmlBuilder->AddColumnDefinition(
        "Units", $NQ_CELL_TYPE_STRING, 64, undef, undef, 0, 4);

    $ref_xmlBuilder->StartRow();

    my $msgArgsRef = 
        $ref_results->GetDatastreamProperty($datastreamName, 
                                            "_eventMsgArguments");
    my $objectName = $msgArgsRef->[1];
        
    $ref_xmlBuilder->AddCell($objectName, "");
        
    $ref_xmlBuilder->AddCell(
        $ref_results->GetDatastreamProperty($datastreamName, "_value"), "");  
    $ref_xmlBuilder->AddCell(
        $ref_results->GetDatastreamProperty($datastreamName, "_threshold"), "");    
    $ref_xmlBuilder->AddCell(
        $ref_mo->GetDatastreamProperty($datastreamName, "_units"), ""); 

    $ref_xmlBuilder->FinishRow();

    $ref_xmlBuilder->FinishTable();

    $ref_mo->Trace(2, "<== FormatThresholdDetailsXML");

    return $ref_xmlBuilder->AsXml();                                    
}

#include "CommonFunctions.pl"
#include "CommonDetailFunction.pl"
#include "CommonErrorFunctions.pl"
#include "CommonMonitorFunctions.pl"
@@INCLUDE_FILES@@
]]>
</Script>
</ScriptDef>

