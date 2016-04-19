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
            my $headerLabel = FormatMessageXML("MSG_NOT_INSTALLED_HEADER", $APPLICATION_NAME);
            my $cellValue = FormatMessageXML("MSG_NOT_INSTALLED_CELL", $APPLICATION_NAME);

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
                $PRM_SeverityJobFailure,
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
                $errorDetails = FormatMessage("MSG_INTERNAL_FAILURE_DETAIL", $errorDetails);
                $errorDetails = FormatErrorDetailsXML($errorDetails);
            }
        }
        else {
            $errorDetails = FormatMessage("MSG_INTERNAL_FAILURE_DETAIL", $errorDetails);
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


