##############################################################################
#
# BuildEventDetailMessage
#
##############################################################################

sub BuildEventDetailMessage {
    my $ref_mo           = $_[0];
    my $eventCode        = $_[1];
    my $ref_eventMsgArgs = $_[2];

    $ref_mo->Trace(2, "==> BuildEventDetailMessage");

    my $anyDetailsAdded = 0;
    my $detailXML = 
        "<?xml version='1.0'?>" .
          "<APPMANAGER>" .
            "<EVENTDETAIL>";

    my $tableNumber = 1;
    my $titleID = $ref_mo->GetEventFlagsProperty($eventCode, "_table$tableNumber" . "_title");

    while (length($titleID) > 0) {
        $anyDetailsAdded = 1;
        my $descriptionID = $ref_mo->GetEventFlagsProperty($eventCode, "_table$tableNumber" . "_description");
        my $guid = $ref_mo->GetEventFlagsProperty($eventCode, "_table$tableNumber" . "_guid");

        my $title = FormatMessageXML($titleID, @{$ref_eventMsgArgs});
        my $description = FormatMessageXML($descriptionID, @{$ref_eventMsgArgs});

        my $defType    = "RDEF";
        my $defElement = "R";
        my $groupFlag  = "C";
        my $columnBased = $ref_mo->GetEventFlagsProperty($eventCode, "_table$tableNumber" . "_columnBased");

        if ($columnBased == 0) {
            $defType    = "CDEF";
            $defElement = "C";
            $groupFlag  = "R";
        }

        $detailXML .= 
            "<TABLE NAME=\"$title\" DESCRIPTION=\"$description\" TRANSPOSED=\"$columnBased\" UUID=\"$guid\">" .
              "<$defType>";

        my $detailNumber = 1;
        my $headerID = $ref_mo->GetEventFlagsProperty($eventCode, "_table$tableNumber" . "_detail$detailNumber" . "_headerID");

        while (length($headerID) > 0) {
            my $headerLabel = FormatMessageXML($headerID, @{$ref_eventMsgArgs});
            $detailXML .= 
                "<$defElement$detailNumber NAME=\"$headerLabel\" TYPE=\"String\"/>";

            $detailNumber++;
            $headerID = $ref_mo->GetEventFlagsProperty($eventCode, "_table$tableNumber" . "_detail$detailNumber" . "_headerID");
        }

        $detailXML .= 
            "</$defType>" .
            "<$groupFlag>";

        $detailNumber = 1;
        my $cellID = $ref_mo->GetEventFlagsProperty($eventCode, "_table$tableNumber" . "_detail$detailNumber" . "_cellID");

        while (length($cellID) > 0) {
            my $cellValue = FormatMessageXML($cellID, @{$ref_eventMsgArgs});

            $detailXML .= 
                "<$defElement$detailNumber>$cellValue</R$detailNumber>";

            $detailNumber++;
            $cellID = $ref_mo->GetEventFlagsProperty($eventCode, "_table$tableNumber" . "_detail$detailNumber" . "_cellID");
        }

        $detailXML .=
            "</$groupFlag>" .
            "</TABLE>";

        $tableNumber++;
        $titleID = $ref_mo->GetEventFlagsProperty($eventCode, "_table$tableNumber" . "_title");
    }

    $detailXML .= 
        "</EVENTDETAIL>" .
        "</APPMANAGER>";

    if (! $anyDetailsAdded) {
        $detailXML = "";
    }

    $ref_mo->Trace(2, "<== BuildEventDetailMessage");

    return $detailXML;
}


