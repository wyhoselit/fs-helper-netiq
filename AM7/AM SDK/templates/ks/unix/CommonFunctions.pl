##############################################################################
#
# SetObjectDetails
#
##############################################################################

sub SetObjectDetails {
    my $ref_mo = $_[0];

    $ref_mo->Trace(1, "==> SetObjectDetails");

    #
    # The MO uses this to loop through the list of TreeView objects on
    # which the KS was dropped and to get the object details for those
    # objects.
    #
    # If you change this code, the script will not work properly.
    #  
    # You can get an object detail for the TreeView object that
    # is currently being processed by calling the following:
    #
    #     $ref_mo->GetCurrentTreeViewObjectDetail($key)
    #
    # Where "$key" is one of the keys for the inner hashes
    # shown below.
    #
    my %objectDetails = (
@@OBJECT_SET_DETAILS@@
    );

    $ref_mo->SetProperty("_objectDetails", \%objectDetails);
    $ref_mo->Trace(1, "<== SetObjectDetails");
}


##############################################################################
#
# SetEventProperties
#
##############################################################################

sub SetEventProperties {
    my $ref_mo = $_[0];

    $ref_mo->Trace(1, "==> SetEventProperties");

    #
    # This structure tells the MO about properties of each of the
    # possible non-threshold events.   
    #
    # You may change the values for any of the inner hashes.
    #
    # Do not change the keys for the inner or outer hashes, 
    # since the MO is expecting these labels.
    #
    my %eventFlags = (
        $EVENT_CODE_INTERNAL_FAILURE => {
            _doEvent          => 1,
            _eventSeverity    => $PRM_SeverityJobFailure,
            _eventShortMsgID  => "MSG_INTERNAL_FAILURE_SHORT",
            _eventDetailMsgID => "MSG_INTERNAL_FAILURE_DETAIL",
            _doDatastreams    => 0,
        }, 

@@EVENT_SET_DETAILS@@  
    );

    $ref_mo->SetProperty("_eventFlags", \%eventFlags);
    $ref_mo->Trace(1, "<== SetEventProperties");
}


##############################################################################
#
# SetParameterProperties
#
##############################################################################
sub SetParameterProperties {
    my $ref_mo = $_[0];

    $ref_mo->Trace(1, "==> SetDatastreamProperties");

    #
    # This structure tells the MO about properties of each of the
    # non-datastream and non-event script parameters.  
    #
    # You may change the values for any of the inner hashes.
    #
    # Do not change the keys for the inner or outer hashes, 
    # since the MO is expecting these labels.
    #

    my %paramDetails = (
@@MISC_PARAMS_SET_DETAILS@@
    );

    $ref_mo->SetProperty("_ksParameters", \%paramDetails);
    $ref_mo->Trace(1, "<== SetDatastreamProperties");
}


##############################################################################
#
# SetMessageTemplates
#
# These message templates are used to build the text that appears in
# short and detailed event messages.
#
# Parameters may be substituted into the message text where indicated
# by the replacement symbols (%1 for the first parameter, %2 for
# the second parameter, etc.)
#
# You may change the text for a message template as you see fit,
# including the order in which the replace symbols occur.  For example, 
# if a message template is: 
#
#   "The server %1 was restarted at %2." 
#
# You could change it to:
#
#   "At %2, the server %1 was restarted."
#
##############################################################################
sub SetMessageTemplates {

    %messageTemplates = (
@@MESSAGE_SET_DETAILS@@);

}


##############################################################################
#
# AreScriptParametersValid
#
##############################################################################

sub AreScriptParametersValid {
    my $ref_mo = $_[0];

    $ref_mo->Trace(1, "==> AreScriptParametersValid");

    #
    # Assume all parameters are valid
    #
    my $areSettingsValid = 1;

    #
    # Validate does the following:
    # - Checks that all required properties have been set
    # - Checks that parameter values conform to expected formats 
    #   for associated data types (real numbers, IP addresses, etc.)
    # - Checks that parameter values fall within any specified ranges 
    #
    my $invalidParams = $ref_mo->Validate();

    #
    # Add any custom validations here.
    #
    # If any setting is invalid, 
    # add it to the end of the $invalidParams string
    #

    if ($invalidParams ne "") {
        $areSettingsValid = 0;

        #
        # Call function to abort script
        # 
        HandleInvalidScriptParams($ref_mo, $invalidParams);
    }

    $ref_mo->Trace(1, "<== AreScriptParametersValid");

    return $areSettingsValid;
}


##############################################################################
#
# HandleInvalidScriptParams
#
##############################################################################
sub HandleInvalidScriptParams {
    my $ref_mo                = $_[0];
    my $invalidParams         = $_[1];
    
    my $explanation = FormatMessageXML("MSG_INVALID_KS_PARMS_DETAIL", $invalidParams);

    my $detailXML = "<?xml version='1.0'?>" .
                   "<APPMANAGER>"    .
                     "<EVENTDETAIL>" .
                       "<TABLE NAME=\"Invalid Parameter Value(s)\" TRANSPOSED=\"1\" UUID=\"{E5E3FA36-07F2-4c3b-8A19-20C790D1EA08}\">" .
                         "<RDEF>" .
                           "<R1 NAME=\"Details\" TYPE=\"String\"/>" .
                         "</RDEF>" .
                         "<C>" .
                           "<R1>$explanation</R1>" .
                         "</C>" .
                       "</TABLE>" .
                     "</EVENTDETAIL>" .
                   "</APPMANAGER>";
    
    WrapperAbortScript(
        $ref_mo,
        "@@KBID_PREFIX@@/Event/InvalidParams",
        $currentObjectName,
        $detailXML,
        $PRM_SeverityJobFailure,
        1);
}


##############################################################################
#
# FormatErrorDetailsXML
#
##############################################################################
sub FormatErrorDetailsXML {
    my $errorMessage = $_[0];

    my $ref_xmlBuilder = @@MO_PACKAGE_DIR@@::@@MO_PACKAGE_NAME@@::NQXmlDetailBuilder->new($NQ_EVENT_DETAIL, 0);

    $ref_xmlBuilder->StartNewTable(
        "Job Error Report",
        $NQ_INTERNAL_FAILURE_GUID,
        $NQ_TABLE_TYPE_COLUMN_BASED,
        "Internal failure occurred", "");

    $ref_xmlBuilder->AddColumnDefinition(
        "Error Message", $NQ_CELL_TYPE_STRING, 64, undef, undef, 0, 4);

    $errorMessage =~ s/\n/<BR>/g;

    $ref_xmlBuilder->StartRow();
    $ref_xmlBuilder->AddCell($errorMessage, "");
    $ref_xmlBuilder->FinishRow();
    $ref_xmlBuilder->FinishTable();

    return $ref_xmlBuilder->AsXml();                                    
}                                  


##############################################################################
#
# FormatMessage
#
##############################################################################

sub FormatMessage {
    my $messageID    = shift;
    my @replacements = @_;

    my $message = $messageTemplates{$messageID};
    
    for (my $i = $#replacements; $i >= 0; $i--) {
        my $indicatorID = $i + 1;
        my $indicator = "\%" . $indicatorID;
        $message =~ s/$indicator/$replacements[$i]/g;
    }

    return $message;
}


##############################################################################
#
# FormatMessageXML
#
##############################################################################
sub FormatMessageXML {
    my $messageID    = shift;
    my @replacements = @_;

    my $message = FormatMessage($messageID, @replacements);

    #
    # Escape XML sensitive characters
    #
    $message =~ s/\n/<BR>/g;
    $message =~ s/&/&amp;/g;
    $message =~ s/</&lt;/g;
    $message =~ s/>/&gt;/g;
    $message =~ s/\'/&apos;/g;
    $message =~ s/\"/&quot;/g;

    return $message;
}


##############################################################################
#
# ConvertToBool
#
##############################################################################
sub ConvertToBool {
    my $strYN = $_[0];

    my $boolVal;

    if (lc($strYN) eq "y") {
        $boolVal = 1;
    }
    else {
        $boolVal = 0;
    }

    return $boolVal;
}

##############################################################################
#
# CreateEvent
#
##############################################################################
sub CreateEvent {
    my $kbid              = $_[0];
    my $severity          = $_[1];
    my $shortMessage      = $_[2];
    my $action            = $_[3];
    my $treeViewObject    = $_[4];
    my $value             = $_[5];
    my $detailMessage     = $_[6];
    my $eventSource       = $_[7];
    my $eventID           = $_[8];
    my $areDetailsInFile  = $_[9];
    my $deleteDetailsFile = $_[10];

    my $agentVersion = NetIQ::Nqext::GetVersion();

    if (substr($agentVersion, 0, 2) ne "2.") {
        NetIQ::Nqext::CreateEventEx(
            $kbid, "", $severity, $shortMessage, $action, $treeViewObject, $value,
            $detailMessage, $eventSource, $eventID, $areDetailsInFile, $deleteDetailsFile);
    }
    else {
        NetIQ::Nqext::CreateEvent(
            $severity, $shortMessage, $action, $treeViewObject, $value,
            $detailMessage, $eventSource, $eventID, $areDetailsInFile, $deleteDetailsFile);
    }
}

#############################################################################
#
# WrapperCreateEvent
#
##############################################################################
sub WrapperCreateEvent {
    my $ref_mo            = $_[0];
    my $kbid              = $_[1];
    my $severity          = $_[2];
    my $shortMessage      = $_[3];
    my $action            = $_[4];
    my $treeViewObject    = $_[5];
    my $value             = $_[6];
    my $detailMessage     = $_[7];
    my $eventSource       = $_[8];
    my $eventID           = $_[9];
    my $areDetailsInFile  = $_[10];
    my $deleteDetailsFile = $_[11];

    my $sdkVersionForMO = $ref_mo->GetProperty("_amsdkVersionForMO");

    if (length($sdkVersionForMO) > 0) {
        $ref_mo->GetNQExtWrapper()->CreateEventEx(
            $kbid, "", $severity, $shortMessage, $action, $treeViewObject, $value,
            $detailMessage, $eventSource, $eventID, $areDetailsInFile, $deleteDetailsFile);
    }
    else {
        $ref_mo->GetNQExtWrapper()->CreateEvent(
            $severity, $shortMessage, $action, $treeViewObject, $value,
            $detailMessage, $eventSource, $eventID, $areDetailsInFile, $deleteDetailsFile);
    }
}

##############################################################################
#
# AbortScript
#
##############################################################################
sub AbortScript {
    my $kbid           = $_[0];
    my $treeViewObject = $_[1];
    my $abortMessage   = $_[2];
    my $severity       = $_[3];
    my $raiseError     = $_[4];

    my $agentVersion = NetIQ::Nqext::GetVersion();

    if (substr($agentVersion, 0, 2) ne "2.") {
        NetIQ::Nqext::AbortScriptEx($kbid, "", $treeViewObject, $abortMessage, $severity, $raiseError);
    }
    else {
        NetIQ::Nqext::AbortScript($treeViewObject, $abortMessage, $severity, $raiseError);
    }
}

##############################################################################
#
# WrapperAbortScript
#
##############################################################################
sub WrapperAbortScript {
    my $ref_mo         = $_[0];
    my $kbid           = $_[1];
    my $treeViewObject = $_[2];
    my $abortMessage   = $_[3];
    my $severity       = $_[4];
    my $raiseError     = $_[5];

    my $sdkVersionForMO = $ref_mo->GetProperty("_amsdkVersionForMO");

    if (length($sdkVersionForMO) > 0) {
        $ref_mo->GetNQExtWrapper()->AbortScriptEx($kbid, "", $treeViewObject, $abortMessage, $severity, $raiseError);
    }
    else {
        $ref_mo->GetNQExtWrapper()->AbortScript($treeViewObject, $abortMessage, $severity, $raiseError);
    }
}
