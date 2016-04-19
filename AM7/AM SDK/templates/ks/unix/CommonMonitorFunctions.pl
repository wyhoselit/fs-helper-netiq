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
    
    SetDatastreamProperties($ref_mo);
    SetObjectDetails($ref_mo);
    SetEventProperties($ref_mo);
    SetParameterProperties($ref_mo);

    $ref_mo->SetProperty("_objectTypeDelimiter", ",");
    $ref_mo->SetProperty("_fullpath", 1);
    $ref_mo->SetProperty("_fullpathDelimiter", ":");

    my $requiredObjectTypeOrder = 
        "@@OBJECT_SET_ORDER@@";

    $ref_mo->SetProperty("_requiredObjectTypeOrder", $requiredObjectTypeOrder);

    $ref_mo->Trace(1, "<== SetProperties");
}


##############################################################################
#
# SetDatastreamProperties
#
##############################################################################

sub SetDatastreamProperties {
    my $ref_mo = $_[0];

    $ref_mo->Trace(1, "==> SetDatastreamProperties");

    #
    # This structure tells the MO about properties of each of the
    # datastreams.  
    #
    # You may change the values for any of the inner hashes.
    #
    # Do not change the keys for the inner or outer hashes, 
    # since the MO is expecting these labels.
    #
    my %datastreams = (
@@DATASTREAM_SET_DETAILS@@
    );

   $ref_mo->SetProperty("_datastreams", \%datastreams);

    $ref_mo->Trace(1, "<== SetDatastreamProperties");
}


##############################################################################
#
# InitializeCurrentObjectName
#
##############################################################################
sub InitializeCurrentObjectName {
    my $ref_mo = $_[0];

    my $tmpObjName;

    eval {
        if ($ref_mo->MoveToFirstTreeViewObject()) {
            $tmpObjName = $ref_mo->GetCurrentTreeViewObjectName();
        }
    };
    
    if (!($@)) {
       $currentObjectName = $tmpObjName;    
    }  
}


##############################################################################
#
# HandleResults
#
##############################################################################

sub HandleResults {

    my $ref_mo      = $_[0];
    my $ref_results = $_[1];

    $ref_mo->Trace(2, "==> HandleResults");

    my $numDatastreams = $ref_results->GetNumberOfDatastreams();
    my $datastreamName;
    my $i;

    #
    # Loop through the datastreams for this result
    #
    for ($i=0; $i<$numDatastreams; $i++) {

        $datastreamName = $ref_results->GetDatastreamName($i);

        if ($ref_results->GetDatastreamProperty($datastreamName, 
                                                "_eventCode") ne 
            $EVENT_CODE_NO_EVENT) {

            if ($ref_results->GetDatastreamProperty($datastreamName, 
                                                    "_doEvent")) {
                HandleEventOnDatastream($ref_mo, 
                                        $ref_results, 
                                        $datastreamName);
            }
        }
        else {
            #
            # Create threshold events as needed
            #
            HandleThresholdEvents($ref_mo, $ref_results, $datastreamName);
            
            #
            # Create datastreams as needed
            #
            HandleCreateData($ref_mo, $ref_results, $datastreamName);
        }
    }

    $ref_mo->Trace(2, "<== HandleResults");
}


##############################################################################
#
# HandleCreateData
#
##############################################################################

sub HandleCreateData {
    my $ref_mo                = $_[0];
    my $ref_results           = $_[1];
    my $datastreamName        = $_[2];

    $ref_mo->Trace(2, "==> HandleCreateData");

    if ($ref_mo->GetDatastreamProperty($datastreamName, "_collectData")) {
        my $legend = 
            FormatMessage(
                    "MSG_DATASTREAM_LEGEND",
                    $ref_mo->GetDatastreamProperty($datastreamName,
                                                   "_legendPrefix"),
                    $ref_results->GetDatastreamProperty($datastreamName,
                                                        "_legendInstance"), 
                    $ref_mo->GetDatastreamProperty($datastreamName,
                                                   "_units"));

        my $dynamicLegend = BuildDynamicLegend($ref_mo, $ref_results, $datastreamName);
        my $dataDetails   = "";

        my $sdkVersionForMO = $ref_mo->GetProperty("_amsdkVersionForMO");

        if (length($sdkVersionForMO) > 0) {
            $ref_mo->GetNQExtWrapper()->CreateDataEx(
                "@@KBID_PREFIX@@" . "/Datastream/" . $datastreamName,
                "",
                $ref_results->GetDatastreamProperty($datastreamName, 
                                                    "_datastreamID"),
                $legend,
                $dynamicLegend,
                $currentObjectName,
                $ref_results->GetDatastreamProperty($datastreamName, 
                                                    "_value"),
                $dataDetails,
                0);
        }
        else {
            $ref_mo->GetNQExtWrapper()->CreateData(
                $ref_results->GetDatastreamProperty($datastreamName, 
                                                    "_datastreamID"),
                $legend,
                $dynamicLegend,
                $currentObjectName,
                $ref_results->GetDatastreamProperty($datastreamName, 
                                                    "_value"),
                $dataDetails,
                0);
        }
    }

    $ref_mo->Trace(2, "<== HandleCreateData");
}


##############################################################################
#
# BuildDynamicLegend
#
##############################################################################
sub BuildDynamicLegend {
    my $ref_mo                = $_[0];
    my $ref_results           = $_[1];
    my $datastreamName        = $_[2];

    if (! $nqacutilInstalled) {
        return "";
    }

    $ref_mo->Trace(3, "==> BuildDynamicLegend");

    my $ksName      = "@@FILE_NAME@@";
    my $application = "@@AC_APPLICATION@@";

    my $fullPathObjectName;
    my $fullPathDelimiter;

    my $dynamicDescription = BuildDynamicDataDescription($ref_mo, 
                                                         $ref_results, 
                                                         $datastreamName);

    my $staticDescription = $ref_mo->GetDatastreamProperty($datastreamName, 
                                                           "_acDescription");
    my $units = $ref_mo->GetDatastreamProperty($datastreamName, 
                                               "_units");

    my $objectName = $ref_mo->GetCurrentObjectTypeAsString() . " = " .
                     $ref_mo->GetCurrentTreeViewObjectLeafName();
    
    if ($ref_mo->GetProperty("_fullpath")) {
        $fullPathObjectName = $ref_mo->GetCurrentTreeViewObjectDetail("_instance");
        $fullPathDelimiter  = $ref_mo->GetProperty("_fullpathDelimiter");
    }
    else {
        $fullPathObjectName = "";
        $fullPathDelimiter  = "";
    }

    my $ref_dynamicLegend = NetIQ::NQACUtil::NQDynamicLegend->new();
    $ref_dynamicLegend->Initialize($staticDescription,
                                   $dynamicDescription,
                                   $ksName,
                                   $application,
                                   $objectName,
                                   $units,
                                   $fullPathObjectName,
                                   $fullPathDelimiter);

    my $dynamicLegend = $ref_dynamicLegend->AsXML();

    $ref_mo->Trace(3, "<== BuildDynamicLegend");

    return $dynamicLegend;
}


##############################################################################
#
# BuildDynamicDataDescription
#
##############################################################################
sub BuildDynamicDataDescription {
    my $ref_mo                = $_[0];
    my $ref_results           = $_[1];
    my $datastreamName        = $_[2];

    $ref_mo->Trace(3, "==> BuildDynamicDataDescription");

    my @replacements = ();
    my $template = $ref_mo->GetDatastreamProperty($datastreamName, "_dynamicDataTemplate");
    my $instanceInfo = $ref_results->GetDatastreamProperty($datastreamName, 
                                                           "_legendInstance");
    push @replacements, $instanceInfo;

    for (my $i = $#replacements; $i >= 0; $i--) {
        my $indicatorID = $i + 1;
        my $indicator = "\%" . $indicatorID;
        $template =~ s/$indicator/$replacements[$i]/g;
    }

    $ref_mo->Trace(3, "<== BuildDynamicDataDescription");

    return $template;
}


##############################################################################
#
# HandleThresholdEvents
#
##############################################################################

sub HandleThresholdEvents {
    my $ref_mo                = $_[0];
    my $ref_results           = $_[1];
    my $datastreamName        = $_[2];

    $ref_mo->Trace(2, "==> HandleThresholdEvents");

    if ($ref_results->GetDatastreamProperty($datastreamName, 
                                            "_thresholdCrossed")) {

        my $specialEventCode = 
            $ref_results->GetDatastreamProperty($datastreamName,
                                                "_specialEventCode");

        if (length($specialEventCode) == 0) {
            my $msgArgsRef = 
                $ref_results->GetDatastreamProperty($datastreamName, 
                                                    "_eventMsgArguments");

            my $eventShortMsg =
                FormatMessage(
                    $ref_results->GetDatastreamProperty($datastreamName, 
                                                        "_eventShortMsgID"),
                    @{$msgArgsRef});

            my $eventDetailMsg =
                FormatThresholdDetailsXML($ref_mo, 
                                          $ref_results, 
                                          $datastreamName);

            WrapperCreateEvent(
                $ref_mo,
                "@@KBID_PREFIX@@" . "/Event/" . $datastreamName,
                $ref_results->GetDatastreamProperty($datastreamName, 
                                                    "_eventSeverity"),
                $eventShortMsg,
                $AKPID,
                $currentObjectName,
                $ref_results->GetDatastreamProperty($datastreamName, 
                                                    "_value"),
                $eventDetailMsg,
                "",
                0,
                0,
                0);
        }
        else {
            $ref_results->SetDatastreamProperty($datastreamName,
                                                "_eventCode",
                                                $specialEventCode);

            HandleEventOnDatastream($ref_mo, $ref_results, $datastreamName);
        }
    }

    $ref_mo->Trace(2, "<== HandleThresholdEvents");
}


##############################################################################
#
# HandleEventOnCurrentObject
#
##############################################################################

sub HandleEventOnCurrentObject {
    my $ref_mo      = $_[0];
    my $ref_results = $_[1];

    $ref_mo->Trace(2, "==> HandleEventOnCurrentObject");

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

    $ref_mo->Trace(2, "<== HandleEventOnCurrentObject");
}


##############################################################################
#
# HandleEventOnDatastream
#
##############################################################################

sub HandleEventOnDatastream {
    my $ref_mo                = $_[0];
    my $ref_results           = $_[1];
    my $datastreamName        = $_[2];

    $ref_mo->Trace(2, "==> HandleEventOnDatastream");

    my $ref_eventMsgArgs = 
        $ref_results->GetDatastreamProperty($datastreamName, 
                                            "_eventMsgArguments");
    
    my $eventShortMsg =
        FormatMessage(
            $ref_results->GetDatastreamProperty($datastreamName, 
                                                "_eventShortMsgID"),
            @{$ref_eventMsgArgs});

    my $eventDetailMsg = 
        BuildEventDetailMessage(
            $ref_mo,
            $ref_results->GetDatastreamProperty($datastreamName,
                                                "_eventCode"),
            $ref_eventMsgArgs);

    WrapperCreateEvent(
        $ref_mo,
        $ref_results->GetDatastreamProperty($datastreamName,
                                            "_eventKBID"),
        $ref_results->GetDatastreamProperty($datastreamName, 
                                            "_eventSeverity"),
        $eventShortMsg,
        $AKPID,
        $currentObjectName,
        0,
        $eventDetailMsg,
        "",
        0,
        0,
        0);

    $ref_mo->Trace(2, "<== HandleEventOnDatastream");
}
