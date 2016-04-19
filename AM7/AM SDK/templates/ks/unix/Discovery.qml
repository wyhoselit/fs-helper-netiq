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
$currentObjectName = $UNIX_MachineFolder;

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
            # Discover information and create events
            #
            DiscoverInfoAndHandleResults($ref_mo);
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
# SetProperties
#
##############################################################################

sub SetProperties {
    my $ref_mo = $_[0];

    $ref_mo->Trace(1, "==> SetProperties");

    $ref_mo->SetProperty("_messageTemplates", \%messageTemplates);
    $ref_mo->SetProperty("_amsdkVersion", "@@AM_SDK_VERSION@@");
    $ref_mo->SetProperty("_moduleVersion", "@@MODULE_VERSION@@");
    $ref_mo->SetProperty("_fullpath", 1);
    $ref_mo->SetProperty("_fullpathDelimiter", ":");
    
    SetObjectDetails($ref_mo);
    SetEventProperties($ref_mo);
    SetParameterProperties($ref_mo);

    my $requiredObjectTypeOrder = 
        "@@OBJECT_SET_ORDER@@";

    $ref_mo->SetProperty("_requiredObjectTypeOrder", $requiredObjectTypeOrder);
    $ref_mo->Trace(1, "<== SetProperties");
}


##############################################################################
#
# DiscoverInfoAndHandleResults
#
##############################################################################

sub DiscoverInfoAndHandleResults {
    my $ref_mo = $_[0];

    $ref_mo->Trace(1, "==> DiscoverInfoAndHandleResults");

    #
    # Create the results object
    #
    my $ref_results = @@MO_PACKAGE_DIR@@::@@MO_PACKAGE_NAME@@::NQTreeViewObjectResults->new();

    #
    # Gather the discovery results
    #
@@MO_FUNCTION_CALLS@@
    #
    # Validate discovery results
    #
    $ref_mo->ValidateResults($ref_results);

    #
    # If the discovery was successful,
    #     insert the results into the AppManager database
    #
    if ($ref_results->GetProperty("_eventCode") eq 
            $EVENT_CODE_DISCOVERY_SUCCESSFUL) {
        HandleDiscoveryResults($ref_mo, $ref_results);
    }   

    #
    # If any events occurred during discovery,
    #     create the appropriate AppManager events
    #
    if ($ref_results->GetProperty("_doEvent")) {
        HandleEventOnCurrentObject($ref_mo, $ref_results);
    }
  
    $ref_mo->Trace(1, "<== DiscoverInfoAndHandleResults");
}


##############################################################################
#
# HandleDiscoveryResults
#
##############################################################################

sub HandleDiscoveryResults {
    my $ref_mo      = $_[0];
    my $ref_results = $_[1];

    $ref_mo->Trace(1, "==> HandleDiscoveryResults");

    my $discoveryResults;

    $discoveryResults = $ref_results->GetProperty("_xmlDiscoveryDocument");

    $ref_mo->GetNQExtWrapper()->CreateEvent(
        $PRM_SeverityDiscoverySuccessful,
        $ref_mo->GetMOVersion(),
        "AKP_DISCOVERY",
        "@@VIEW_NAME@@",
        0,
        $discoveryResults,
        "",
        0,
        0,
        0);

    $ref_mo->GetNQExtWrapper()->Trace($discoveryResults); 
    $ref_mo->Trace(1, "<== HandleDiscoveryResults");
}


##############################################################################
#
# HandleEventOnCurrentObject
#
##############################################################################

sub HandleEventOnCurrentObject {
    my $ref_mo      = $_[0];
    my $ref_results = $_[1];

    $ref_mo->Trace(1, "==> HandleEventOnCurrentObject");

    my $ref_eventMsgArgs = $ref_results->GetProperty("_eventMsgArguments");
    
    my $eventShortMsg =
        FormatMessage(
            $ref_results->GetProperty("_eventShortMsgID"), 
            $APPLICATION_NAME);

    my $eventDetailMsg = "";
    my $eventCode = $ref_results->GetProperty("_eventCode");

    if ($eventCode ne $EVENT_CODE_DISCOVERY_SUCCESSFUL) {
        my $detailXML = 
            "<?xml version='1.0'?>" .
              "<APPMANAGER>" .
                "<EVENTDETAIL>";

        my $tableNumber = 1;
        my $titleID = $ref_mo->GetEventFlagsProperty($eventCode, "_table$tableNumber" . "_title");

        while (length($titleID) > 0) {
            my $descriptionID = $ref_mo->GetEventFlagsProperty($eventCode, "_table$tableNumber" . "_description");

            my $title;

            if ($tableNumber == 1) {
                $title = FormatMessageXML($titleID, $APPLICATION_NAME);
            }
            else {
                $title = FormatMessageXML($titleID, @{$ref_eventMsgArgs});
            }

            my $description = FormatMessageXML($descriptionID, @{$ref_eventMsgArgs});

            $detailXML .= 
                "<TABLE NAME=\"$title\" DESCRIPTION=\"$description\" TRANSPOSED=\"1\" UUID=\"{E5E3FA36-07F2-4c3b-8A19-20C790D1EA08}\">" .
                  "<RDEF>";

            my $detailNumber = 1;
            my $headerID = $ref_mo->GetEventFlagsProperty($eventCode, "_table$tableNumber" . "_detail$detailNumber" . "_headerID");

            while (length($headerID) > 0) {
                my $headerLabel = FormatMessageXML($headerID, @{$ref_eventMsgArgs});
                $detailXML .= 
                    "<R$detailNumber NAME=\"$headerLabel\" TYPE=\"String\"/>";

                $detailNumber++;
                $headerID = $ref_mo->GetEventFlagsProperty($eventCode, "_table$tableNumber" . "_detail$detailNumber" . "_headerID");
            }

            $detailXML .= 
                "</RDEF>" .
                "<C>";

            $detailNumber = 1;
            my $cellID = $ref_mo->GetEventFlagsProperty($eventCode, "_table$tableNumber" . "_detail$detailNumber" . "_cellID");

            while (length($cellID) > 0) {
                my $cellValue = FormatMessageXML($cellID, @{$ref_eventMsgArgs});

                $detailXML .= 
                    "<R$detailNumber>$cellValue</R$detailNumber>";

                $detailNumber++;
                $cellID = $ref_mo->GetEventFlagsProperty($eventCode, "_table$tableNumber" . "_detail$detailNumber" . "_cellID");
            }

            $detailXML .=
                "</C>" .
                "</TABLE>";

            $tableNumber++;
            $titleID = $ref_mo->GetEventFlagsProperty($eventCode, "_table$tableNumber" . "_title");
        }

        $detailXML .= 
            "</EVENTDETAIL>" .
            "</APPMANAGER>";

        $eventDetailMsg = $detailXML;
    }

    WrapperCreateEvent(
        $ref_mo,
        $ref_results->GetProperty("_eventKBID"),
        $ref_results->GetProperty("_eventSeverity"),
        $eventShortMsg,
        $AKPID,
        $currentObjectName,
        0,
        $eventDetailMsg,
        "",
        0,
        0,
        0);

    $ref_mo->Trace(1, "<== HandleEventOnCurrentObject");
}

##############################################################################
#
# AnyInternalErrorsOccurred
#
##############################################################################
sub AnyInternalErrorsOccurred {
    my $ref_mo = $_[0];

    if ($@) {
        my $errorDetails = $@;
        my $errorString = sprintf("%s", $errorDetails);

        if (index($errorString, "Can't locate ") != -1) {
            my $title = FormatMessageXML("MSG_NOT_INSTALLED_TITLE", $APPLICATION_NAME);
            my $headerLabel = FormatMessageXML("MSG_NOT_INSTALLED_HEADER");
            my $cellValue = FormatMessageXML("MSG_NOT_INSTALLED_CELL");

            my $detailXML = 
                   "<?xml version='1.0'?>" .
                   "<APPMANAGER>"    .
                     "<EVENTDETAIL>" .
                       "<TABLE NAME=\"$title\" TRANSPOSED=\"1\" UUID=\"{E5E3FA36-07F2-4c3b-8A19-20C790D1EA08}\">" .
                         "<RDEF>" .
                           "<R1 NAME=\"$headerLabel\" TYPE=\"String\"/>" .
                         "</RDEF>" .
                         "<C>" .
                           "<R1>$cellValue</R1>" .
                         "</C>" .
                       "</TABLE>" .
                     "</EVENTDETAIL>" .
                   "</APPMANAGER>"; 

            CreateEvent(
                "AppManager/@@MODULE_NAME@@//Event/NotInstalled",
                $PRM_SeverityNotInstalled,
                FormatMessage("MSG_NOT_INSTALLED2", $APPLICATION_NAME),
                $AKPID,
                $currentObjectName,
                0.0,
                $detailXML,
                "",
                0,
                0);

            return 1;
        }

        if ((substr($errorString, 0, 4) eq "HASH") ||
            (index($errorString, "::Exception=HASH") != -1)) {
            if (defined($errorDetails->{DetailXML})) {
                $errorDetails = $errorDetails->{DetailXML};
            }
            else {
                $errorDetails = "Type = $errorDetails->{Type}\n" . 
                                "Details = $errorDetails->{Details}\n" . 
                                "$errorDetails->{CallStack}";
                $errorDetails = FormatMessage("MESSAGE_INTERNAL_FAILURE_DETAIL", $errorDetails);
                $errorDetails = FormatErrorDetailsXML($errorDetails);
            }
        }
        else {
            $errorDetails = FormatMessage("MESSAGE_INTERNAL_FAILURE_DETAIL", $errorDetails);
            $errorDetails = FormatErrorDetailsXML($errorDetails);
        }

        CreateEvent(
            "AppManager///Event/InternalFailure",
            $PRM_SeverityJobFailure,
            FormatMessage("MSG_INTERNAL_FAILURE_SHORT"),
            $AKPID,
            $currentObjectName,
            0,
            $errorDetails,
            "",
            0,
            0);

        return 1;
    }

    return 0;
}


#include "CommonFunctions.pl"
@@INCLUDE_FILES@@

]]>
</Script>
</ScriptDef>

