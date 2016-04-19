##############################################################################
#
# SetProperties
#
##############################################################################

sub SetProperties {
    my $ref_mo = $_[0];

    $ref_mo->SetProperty("_messageTemplates", \%messageTemplates);
    $ref_mo->SetProperty("_amsdkVersion", "@@AM_SDK_VERSION@@");
    
    SetObjectDetails($ref_mo);
    SetEventProperties($ref_mo);
    SetParameterProperties($ref_mo);

    $ref_mo->SetProperty("_objectTypeDelimiter", ",");
    $ref_mo->SetProperty("_fullpath", 1);
    $ref_mo->SetProperty("_fullpathDelimiter", ":");

    my $requiredObjectTypeOrder = 
        "@@OBJECT_SET_ORDER@@";

    $ref_mo->SetProperty("_requiredObjectTypeOrder", $requiredObjectTypeOrder);
}


##############################################################################
#
# InitializeCurrentObjectName
#
##############################################################################
sub InitializeCurrentObjectName {
    my $ref_mo = $_[0];

    my $tmpObjName;

    # Handle errors locally
    eval {
    
        # Attempt to move to the first tree view object
        if ($ref_mo->MoveToFirstTreeViewObject()) {
            $tmpObjName = $ref_mo->GetCurrentTreeViewObjectName();
        }
    };
    
    # If the object name was retrieved successfully,  
    #    record it in the global variable
    if (!($@)) {
       $currentObjectName = $tmpObjName;    
    }  
}


##############################################################################
#
# HandleEventOnCurrentObject
#
##############################################################################

sub HandleEventOnCurrentObject {
    my $ref_mo      = $_[0];
    my $ref_results = $_[1];

    my $ref_eventMsgArgs = $ref_results->GetProperty("_eventMsgArguments");
    
    my $eventShortMsg =
        FormatMessage(
            $ref_results->GetProperty("_eventShortMsgID"), 
            $ref_eventMsgArgs);

    my $eventCode = $ref_results->GetProperty("_eventCode");

    my $eventDetailMsg = BuildEventDetailMessage($ref_mo, $eventCode, $ref_eventMsgArgs);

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
}


