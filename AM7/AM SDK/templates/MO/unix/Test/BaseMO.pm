#-------------------------------------------------------------------------------
#
#  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
#
#-------------------------------------------------------------------------------

package Test::BaseMO;

use strict;
use Test;

use NetIQ::AMSDK;
use Test::Util;


our($DEBUG_LOG_FILE) = "Test.log";
our($DEBUG_TMP_FILE) = "Test.tmp";

# our($MSG_FIRST_SAMPLE)                  = 1;
# our($MSG_FIRST_SAMPLE_DETAILS)          = 2;
# our($MSG_SERVER_STOPPED)                = 3;
# our($MSG_SERVER_STOPPED_DETAILS)        = 4;
# our($MSG_THRESHOLD_CROSSED)             = 5;
# our($MSG_THRESHOLD_CROSSED_DETAILS)     = 6;

our($EVENT_CODE_SERVER_STOPPED)         = "EVENT_CODE_SERVER_STOPPED";
our($EVENT_CODE_FIRST_SAMPLE)           = "EVENT_CODE_FIRST_SAMPLE";


sub new
{
    my $proto   = shift;
    my $logFile = $_[0];

    my $class = ref($proto) || $proto;

    my $self = {};

    eval {
        $self->{BaseMO} = NetIQ::AMSDK::UnitTestTestMO->new(1);
    };
    Test::Util::HandleException("BaseMO::new");

    eval {
        $self->{AMEnvironment} = $self->{BaseMO}->GetAMEnvironment();
    };
    Test::Util::HandleException("BaseMO::GetAMEnvironment");

    eval {
        unlink($logFile);
        $self->{LogFile} = $logFile;
        $self->{AMEnvironment}->SetLogFile($logFile);
    };
    Test::Util::HandleException("AMEnvironment::SetLogFile");

    eval {
        $self->{ExtWrapper} = $self->{BaseMO}->GetNQExtWrapper();
    };
    Test::Util::HandleException("BaseMO::GetExtWrapper");

    return bless($self, $class);
}


sub TestSetTraceLevel
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};

    my $status = 1;

    eval {
        unlink($self->{LogFile});
        $baseMO->SetTraceLevel("two");
    };
    $status &&= Test::Util::HandleException("BaseMO::SetTraceLevel",
                                                  "AssertionFailed");

    eval {
        $baseMO->SetTraceLevel(2);
    };
    $status &&= Test::Util::HandleException("BaseMO::SetTraceLevel");

    return $status;
}


sub TestSetTraceSections
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};

    my $status = 1;

    eval {
        $baseMO->SetTraceSections(5);
    };
    $status &&= Test::Util::HandleException("BaseMO::SetTraceSections");
}


sub TestTrace
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};

    my $status = 1;

    eval {
        $baseMO->Trace(1, "This is a trace with a % sign in it");
        $baseMO->Trace(2, "This is a trace with a %s in it");
        $baseMO->Trace(3, "This trace should NOT appear");
    };
    $status &&= Test::Util::HandleException("BaseMO::Trace");

    my $fh = new FileHandle("< $DEBUG_LOG_FILE");
    my @lines = <$fh>;
    $fh = undef;

    if (grep(/with a % sign|with a %s in/, @lines) != 2) {
        $baseMO->LogInfo("A trace that should have been written to the "
                                                 . "trace file, wasn't.");
        $status = 0;
    }
    if (grep(/should NOT appear/, @lines) != 0) {
        $baseMO->LogInfo("A trace that shouldn't have been written to the "
                                                       . "trace file, was.");
        $status = 0;
    }

    return $status;
}


sub TestTraceSection
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};

    my $status = 1;

    eval {
        $baseMO->TraceSection(1, "This is a section trace with a % sign in it");
        $baseMO->TraceSection(2, "This section trace should NOT appear");
        $baseMO->TraceSection(4, "This is another section trace");
    };
    $status &&= Test::Util::HandleException("BaseMO::TraceSection");

    my $fh = new FileHandle("< $DEBUG_LOG_FILE");
    my @lines = <$fh>;
    $fh = undef;

    if (grep(/section trace with|another section/, @lines) != 2) {
        $baseMO->LogInfo("A trace that should have been written to the "
                                                 . "trace file, wasn't.");
        $status = 0;
    }
    if (grep(/should NOT appear/, @lines) != 0) {
        $baseMO->LogInfo("A trace that shouldn't have been written to the "
                                                       . "trace file, was.");
        $status = 0;
    }

    return $status;
}


sub TestLogInfo
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};

    my $status = 1;

    eval {
        $baseMO->LogInfo("This is a log with a % sign in it");
    };
    $status &&= Test::Util::HandleException("BaseMO::LogInfo");

    my $fh = new FileHandle("< $DEBUG_LOG_FILE");
    my @lines = <$fh>;
    $fh = undef;

    if (grep(/log with a % sign/, @lines) != 1) {
        $baseMO->LogInfo("A message that should have been written to the "
                                                     . "log file, wasn't.");
        $status = 0;
    }

    return $status;
}


sub TestAssert
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};

    my $status = 1;

    eval {
        $baseMO->Assert(0, "This is an assert with a % sign in it");
        $baseMO->Assert(1, "This assert should NOT appear");
    };
    $status &&= Test::Util::HandleException("BaseMO::Assert", "assert with a %");

    my $fh = new FileHandle("< $DEBUG_LOG_FILE");
    my @lines = <$fh>;
    $fh = undef;

    return $status;
}


sub TestGetPlatformCode
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};

    my $status = 1;

    eval {
        my $platformCode = $baseMO->GetPlatformCode("two");
        my $os = `uname`;
        chomp($os);
        my $expectedCode = ($os eq "SunOS") ? 1
                         : ($os eq "Linux") ? 2
                         : ($os eq "HP-UX") ? 4
                         : ($os eq "AIX"  ) ? 8
                         : 0;
        if ($platformCode != $expectedCode) {
            $baseMO->LogInfo("Got unexpected platform code"
                . " (expected $expectedCode, got $platformCode)");
        }
    };
    $status &&= Test::Util::HandleException("BaseMO::GetPlatformCode");

    return $status;
}


sub TestGetNQExtWrapper
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};

    my $status = 1;

    eval {
        $baseMO->GetNQExtWrapper();
    };
    $status &&= Test::Util::HandleException("BaseMO::GetNQExtWrapper");

    return $status;
}


sub TestSetProperty
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};

    my $status = 1;

    eval {
        my $ksParameters =
        {
            ks1 => {
                _value       => "ks1 Parameter Value",
                _type        => "String",
                _description => "ks1 Parameter Description",
            },
            ks2 => {
                _value       => "ks2 Parameter Value",
                _type        => "String",
                _description => "ks2 Parameter Description",
            },
        };

        my $thresholdInfo =
        {
            _threshold          => 10,
            _thresholdTest      => 0,
            _eventSeverity      => 23,
            _thresholdParmDescr => "Threshold parameter description",
            _eventShortMsgID    => "MSG_THRESHOLD_CROSSED",
        };

        my $datastreamProperties =
        {
            ds1 => {
                _collectData            => 0,
                _legendPrefix           => "ds1 Legend Prefix",
            },
            ds2 => {
                _collectData            => 1,
                _legendPrefix           => "ds2 Legend Prefix",
                _calculateDelta         => 1,
                _type                   => "Integer",
                _units                  => "s",
                _baselineEventCode      => $EVENT_CODE_FIRST_SAMPLE,
                _thresholdList          =>
                [ 
                    {
                        _threshold          => 10,
                        _thresholdTest      => 0,
                        _checkThreshold     => 1,
                        _eventSeverity      => 23,
                        _thresholdParmDescr => "Threshold parm description",
                        _eventShortMsgID    => "MSG_THRESHOLD_CROSSED",
                        _xmlGUID            => "XYZ",
                    },
                ],
            },
        };

        my $objectDetails =
        {
            object1 => {
                _numDelimiters  => 0,
                _instance       => "XXX:YYY:ZZZ",
                _this           => "THIS",
                _that           => "THAT",
            },
            object2 => {
                _numDelimiters  => 0,
                _instance       => "XXX:YYY:WWW",
                _this           => "THIS AGAIN",
                _that           => "THAT AGAIN",
            },
        };

        my $messageTemplates =
        {
            MSG_FIRST_SAMPLE              => "First sample for %1.",
            MSG_FIRST_SAMPLE_DETAILS      => "First sample for %1 %2.",
            MSG_SERVER_STOPPED            => "Server %1 stopped.",
            MSG_SERVER_STOPPED_DETAILS    => "Server %1 stopped %2.",
            MSG_THRESHOLD_CROSSED         => "Threshold %1 crossed.",
            MSG_THRESHOLD_CROSSED_DETAILS => "Threshold %1 crossed.",
        };

        my $eventFlags =
        {
            $EVENT_CODE_FIRST_SAMPLE =>
            {
                _doEvent          => 1,
                _eventSeverity    => 26,
                _eventShortMsgID  => "MSG_SERVER_STOPPED",
                _eventDetailMsgID => "MSG_SERVER_STOPPED_DETAILS",
            },
            $EVENT_CODE_SERVER_STOPPED =>
            {
                _doEvent          => 1,
                _eventSeverity    => 27,
                _eventShortMsgID  => "MSG_SERVER_STOPPED",
                _eventDetailMsgID => "MSG_SERVER_STOPPED_DETAILS",
            },
        };

        $baseMO->SetProperty("_objectDetails",    $objectDetails);
        $baseMO->SetProperty("_ksParameters",     $ksParameters);
        $baseMO->SetProperty("_datastreams",      $datastreamProperties);
        $baseMO->SetProperty("_messageTemplates", $messageTemplates);
        $baseMO->SetProperty("_eventFlags",       $eventFlags);
        $baseMO->SetProperty("_fullpath",         0);
    };
    $status &&= Test::Util::HandleException("BaseMO::SetProperty");

    return $status;
}


sub TestGetProperty
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};

    my $status = 1;

    eval {
        my $value1 = $baseMO->GetProperty("_datastreams");

        if ($value1->{ds1}->{_legendPrefix} ne "ds1 Legend Prefix") {
            $baseMO->LogInfo("Got bad result for property _datastreams");
            $status = 0;
        }

        my $value2 = $baseMO->GetProperty("_objectDetails");

        if ($value2->{object1}->{_instance} ne "XXX:YYY:ZZZ") {
            $baseMO->LogInfo("Got bad result for property _objectDetails");
            $status = 0;
        }

        my $value3 = $baseMO->GetProperty("foo");

        if (defined($value3)) {
            $baseMO->LogInfo("Got result for unknown property \"foo\"");
            $status = 0;
        }
    };
    $status &= Test::Util::HandleException("BaseMO::GetProperty");

    return $status;
}


sub TestGetDatastreamProperty
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};

    my $status = 1;

    eval {
        my $value = $baseMO->GetDatastreamProperty("ds1", "_legendPrefix");

        if ($value ne "ds1 Legend Prefix") {
            $baseMO->LogInfo("Got bad result for ds1 property _legendPrefix");
            $status = 0;
        }
    };
    $status &= Test::Util::HandleException("BaseMO::GetDatastreamProperty");

    eval {
        my $value = $baseMO->GetDatastreamProperty("foo", "bogus", "mumble");
    };
    $status &&= Test::Util::HandleException("BaseMO::GetDatastreamProperty",
                                                   "not 3");

    return $status;
}


sub TestGetKsParameterProperty
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};

    my $status = 1;

    eval {
        my $value = $baseMO->GetKsParameterProperty("ks1", "_type");

        if ($value ne "String") {
            $baseMO->LogInfo("Got bad result for ks1 property _type");
            $status = 0;
        }
    };
    $status &= Test::Util::HandleException("BaseMO::GetKsParameterProperty");

    eval {
        my $value = $baseMO->GetKsParameterProperty("foo");
    };
    $status &&= Test::Util::HandleException("BaseMO::GetKsParameterProperty",
                                                                   "not 1");

    return $status;
}


sub TestGetThresholdProperty
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};

    my $status = 1;

    eval {
        my $value = $baseMO->GetThresholdProperty("foo", 2, "baz");
    };
    $status &&= Test::Util::HandleException("BaseMO::GetThresholdProperty");

    eval {
        my $value = $baseMO->GetThresholdProperty("foo", "bar", "baz");
    };
    $status &&= Test::Util::HandleException("BaseMO::GetThresholdProperty",
                                                    "must be an INTEGER");

    return $status;
}


sub TestGetEventFlagsProperty
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};

    my $status = 1;

    eval {
        my $value = $baseMO->GetEventFlagsProperty(
                $NetIQ::AMSDK::EVENT_CODE_NO_EVENT, "foo");
    };
    $status &&= Test::Util::HandleException("BaseMO::GetEventFlagsProperty");

    eval {
        my $value = $baseMO->GetEventFlagsProperty($EVENT_CODE_FIRST_SAMPLE,
                                                            "_eventSeverity");
        if ($value != 26) {
            $baseMO->LogInfo("_eventSeverity is $value, but should be 26");
        }
    };
    $status &&= Test::Util::HandleException("BaseMO::GetEventFlagsProperty");

    eval {
        my $foo = 10;
        my $value = $baseMO->GetEventFlagsProperty(\$foo, "foo");
    };
    $status &&= Test::Util::HandleException("BaseMO::GetEventFlagsProperty",
                                                     "must be a STRING");

    return $status;
}


sub TestValidate
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};

    my $status = 1;

    eval {
        my $value = $baseMO->Validate();
    };
    $status &&= Test::Util::HandleException("BaseMO::Validate");

    return $status;
}


sub TestTVORNew
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};

    my $status = 1;

    eval {
        $self->{TreeViewObjectResults} =
            NetIQ::AMSDK::NQTreeViewObjectResults->new();
    };
    $status &&= Test::Util::HandleException("TreeViewObjectResults::new");

    return $status;
}


sub TestTVORSetProperty
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};
    my $tvor   = $self->{TreeViewObjectResults};

    my $status = 1;

    eval {
        $tvor->SetProperty("_objectName", "ThisTreeViewObjectResults");
        $tvor->SetProperty("_objectTypeIndex", 0);
        $tvor->SetProperty("_objectInstanceIndex", 0);
        $tvor->SetProperty("_eventCode", $EVENT_CODE_FIRST_SAMPLE);
        $tvor->SetProperty("_eventMsgArguments", [ "this", "test" ]);
    };
    $status &&= Test::Util::HandleException("TreeViewObjectResults::SetProperty");

    return $status;
}


sub TestTVORGetProperty
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};
    my $tvor   = $self->{TreeViewObjectResults};

    my $status = 1;

    eval {
        my $value = $tvor->GetProperty("_objectName");
        if ($value ne "ThisTreeViewObjectResults") {
            $baseMO->LogInfo("Got incorrect value for _objectName property");
            $status = 0;
        }
    };
    $status &&= Test::Util::HandleException("TreeViewObjectResults::GetProperty");

    return $status;
}


sub TestTVORGetNumberOfProperties
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};
    my $tvor   = $self->{TreeViewObjectResults};

    my $status = 1;

    eval {
        my $value = $tvor->GetNumberOfProperties();
        if ($value != 5) {
            $baseMO->LogInfo("Got incorrect number of properties");
            $status = 0;
        }
    };
    $status &&= Test::Util::HandleException("TreeViewObjectResults::GetNumberOfProperties");

    return $status;
}


sub TestTVORSetEventProperties
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};
    my $tvor   = $self->{TreeViewObjectResults};

    my $status = 1;

    eval {
        $tvor->SetEventProperties($EVENT_CODE_FIRST_SAMPLE,
                                   [ "this", "that" ]);
    };
    $status &&= Test::Util::HandleException("TreeViewObjectResults::SetEventProperties");

    eval {
        $tvor->SetEventProperties($EVENT_CODE_FIRST_SAMPLE,
                                   [ "this", "that" ],
                                   0);
    };
    $status &&= Test::Util::HandleException("TreeViewObjectResults::SetEventProperties", "not 3");

    return $status;
}


sub TestTVORGetEventProperties
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};
    my $tvor   = $self->{TreeViewObjectResults};

    my $status = 1;

    eval {
        my @stuff = $tvor->GetEventProperties();

        if (@stuff != 2) {
            $baseMO->LogInfo("Expected 2 event properties, but got "
                                                    . scalar(@stuff));
            $status = 0;
        }
        if ($stuff[0] != $EVENT_CODE_FIRST_SAMPLE) {
            $baseMO->LogInfo("Got unexpected event code $stuff[0]");
            $status = 0;
        }
        if (ref($stuff[1]) ne "ARRAY") {
            my $what = ref($stuff[1]) || "SCALAR";
            $baseMO->LogInfo("Expected ARRAY, but got $what");
            $status = 0;
        }
        if ($stuff[1]->[0] ne "this" || $stuff[1]->[1] ne "that") {
            $baseMO->LogInfo("Unexpected values returned for message args");
            $status = 0;
        }
    };
    $status &&= Test::Util::HandleException("TreeViewObjectResults::GetEventProperties");

    return $status;
}


sub TestTVORSetDatastreamProperty
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};
    my $tvor   = $self->{TreeViewObjectResults};

    my $status = 1;

    eval {
        $tvor->SetDatastreamProperty("ds1", "bumpkin", "popkin");
        $tvor->SetDatastreamProperty("ds1", "_datastreamName", "ds1");
        $tvor->SetDatastreamProperty("ds1", "_datastreamID", "ds1");
        $tvor->SetDatastreamProperty("ds1", "_legendInstance", "XXX:YYY");
        $tvor->SetDatastreamProperty("ds1", "_baselineEstablished", 1);
        $tvor->SetDatastreamProperty("ds1", "_value", 12);

        $tvor->SetDatastreamProperty("ds2", "_datastreamName", "ds2");
        $tvor->SetDatastreamProperty("ds2", "_datastreamID", "ds2");
        $tvor->SetDatastreamProperty("ds2", "_legendInstance", "XXX:YYY");
        $tvor->SetDatastreamProperty("ds2", "_baselineEstablished", 1);
        $tvor->SetDatastreamProperty("ds2", "_value", 12);
    };
    $status &&= Test::Util::HandleException("TreeViewObjectResults::SetDatastreamProperty");

    eval {
        $tvor->SetDatastreamProperty("ds1", "cracker");
    };
    $status &&= Test::Util::HandleException("TreeViewObjectResults::SetDatastreamProperty", "not 2");

    return $status;
}


sub TestTVORSetDatastreamProperties
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};
    my $tvor   = $self->{TreeViewObjectResults};

    my $status = 1;

    eval {
        $tvor->SetDatastreamProperties("ds1", "ds1", 12, 1);
    };
    $status &&= Test::Util::HandleException("TreeViewObjectResults::SetDatastreamProperties");

    eval {
        $tvor->SetDatastreamProperties("ds1", "ds1", 12, 1, "EVENT_CODE_TEST", [], 0, 0, 0);
    };
    $status &&= Test::Util::HandleException("TreeViewObjectResults::SetDatastreamProperties", "not 9");

    return $status;
}


sub TestTVORGetDatastreamProperty
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};
    my $tvor   = $self->{TreeViewObjectResults};

    my $status = 1;

    eval {
        my $value = $tvor->GetDatastreamProperty("ds1", "_datastreamID");
        if ($value ne "ds1") {
            $baseMO->LogInfo("Got bad value ($value) for _datastreamID");
            $status = 0;
        }
    };
    $status &&= Test::Util::HandleException("TreeViewObjectResults::GetDatastreamProperty");

    return $status;
}


sub TestTVORGetNumberOfDatastreamProperties
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};
    my $tvor   = $self->{TreeViewObjectResults};

    my $status = 1;

    eval {
        my $value = $tvor->GetNumberOfDatastreamProperties("ds1");
        if ($value != 7) {
            $baseMO->LogInfo("Got incorrect number of datastream properties"
                                               . " (expected 7, got $value)");
            $status = 0;
        }
    };
    $status &&= Test::Util::HandleException("TreeViewObjectResults::GetNumberOfDatastreamProperties");

    return $status;
}


sub TestTVORGetDatastreamPropertyName
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};
    my $tvor   = $self->{TreeViewObjectResults};

    my $status = 1;

    eval {
        my $value = $tvor->GetDatastreamPropertyName("ds1", 0);
        if (! defined($value)) {
            $baseMO->LogInfo("Got undef for datastream property name");
            $status = 0;
        }
    };
    $status &&= Test::Util::HandleException("TreeViewObjectResults::GetDatastreamPropertyName");

    return $status;
}


sub TestTVORGetNumberOfDatastreams
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};
    my $tvor   = $self->{TreeViewObjectResults};

    my $status = 1;

    eval {
        my $value = $tvor->GetNumberOfDatastreams();
        if ($value != 2) {
            $baseMO->LogInfo("Got invalid value for datastream count"
                                        . " (expected 2, got $value)");
            $status = 0;
        }
    };
    $status &&= Test::Util::HandleException("TreeViewObjectResults::GetNumberOfDatastreams");

    return $status;
}


sub TestTVORGetDatastreamName
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};
    my $tvor   = $self->{TreeViewObjectResults};

    my $status = 1;

    eval {
        my $value = $tvor->GetDatastreamName(0);
        if ($value ne "ds1" && $value ne "ds2") {
            $baseMO->LogInfo("Got invalid datastream name");
            $status = 0;
        }
    };
    $status &&= Test::Util::HandleException("TreeViewObjectResults::GetDatastreamName");

    return $status;
}


sub TestTVORSetDatastreamToUndefined
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};
    my $tvor   = $self->{TreeViewObjectResults};

    my $status = 1;

    eval {
        $tvor->SetDatastreamToUndefined("ds2");
        if ($tvor->GetNumberOfDatastreams() != 1) {
            $baseMO->LogInfo("Datastream ds2 is not undefined as expected");
            $status = 0;
        }
    };
    $status &&= Test::Util::HandleException("TreeViewObjectResults::SetDatastreamToUndefined");

    return $status;
}


sub TestTVORAddDynamicObjectResults
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};
    my $tvor   = $self->{TreeViewObjectResults};

    my $status = 1;

    eval {
        my $tvorTemp = NetIQ::AMSDK::NQTreeViewObjectResults->new();
        $tvor->AddDynamicObjectResults("tvor3", $tvorTemp);
    };
    $status &&= Test::Util::HandleException("TreeViewObjectResults::AddDynamicObjectResults");

    return $status;
}


sub TestTVORGetDynamicObjectResults
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};
    my $tvor   = $self->{TreeViewObjectResults};

    my $status = 1;

    eval {
        my $tvorTemp = $tvor->GetDynamicObjectResults(0);
        if (ref($tvorTemp) ne "NetIQ::AMSDK::NQTreeViewObjectResults") {
            $baseMO->LogInfo("Did not get a TreeViewObjectResults object");
            $status = 0;
        }
    };
    $status &&= Test::Util::HandleException("TreeViewObjectResults::GetDynamicObjectResults");

    return $status;
}


sub TestTVORGetNumberOfDynamicObjectResults
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};
    my $tvor   = $self->{TreeViewObjectResults};

    my $status = 1;

    eval {
        my $value = $tvor->GetNumberOfDynamicObjectResults();
        if ($value != 1) {
            $baseMO->LogInfo("Got the wrong number of dynamic object results"
                                                . " (expected 1, got $value)");
            $status = 0;
        }
    };
    $status &&= Test::Util::HandleException("TreeViewObjectResults::GetNumberOfDynamicObjectResults");

    return $status;
}


sub TestMoveToFirstTreeViewObject
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};

    my $status = 1;

    eval {
        my $value = $baseMO->MoveToFirstTreeViewObject();
    };
    $status &&= Test::Util::HandleException("BaseMO::MoveToFirstTreeViewObject");

    return $status;
}


sub TestMoveToNextTreeViewObject
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};

    my $status = 1;

    eval {
        my $value = $baseMO->MoveToNextTreeViewObject();
    };
    $status &&= Test::Util::HandleException("BaseMO::MoveToNextTreeViewObject");

    return $status;
}


sub TestValidateResults
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};
    my $tvor   = $self->{TreeViewObjectResults};

    my $status = 1;

    eval {
        $baseMO->ValidateResults($tvor);
    };
    $status &&= Test::Util::HandleException("BaseMO::ValidateResults");

    return $status;
}


sub TestCalculateDeltaBetweenIterations
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};
    my $tvor   = $self->{TreeViewObjectResults};

    my $status = 1;

    eval {
        $baseMO->CalculateDeltaBetweenIterations($tvor);
    };
    $status &&= Test::Util::HandleException("BaseMO::CalculateDeltaBetweenIterations");

    return $status;
}


sub TestCheckIfThresholdsCrossed
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};
    my $tvor   = $self->{TreeViewObjectResults};

    my $status = 1;

    eval {
        $baseMO->CheckIfThresholdsCrossed($tvor);
    };
    $status &&= Test::Util::HandleException("BaseMO::CheckIfThresholdsCrossed");

    return $status;
}


sub TestGetCurrentTreeViewObjectDetail
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};

    my $status = 1;

    eval {
        my $value = $baseMO->GetCurrentTreeViewObjectDetail("_this");
        if ($value ne "THIS AGAIN") {
            $baseMO->LogInfo("Got unexpected value for object1");
            $status = 0;
        }
    };
    $status &&= Test::Util::HandleException("BaseMO::GetCurrentTreeViewObjectDetail");

    return $status;
}


sub TestGetCurrentTreeViewObjectName
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};

    my $status = 1;

    eval {
        my $value = $baseMO->GetCurrentTreeViewObjectName();
        if ($value ne "object2 = XXX:YYY:WWW") {
            $baseMO->LogInfo("Got unexpected value for instance: $value");
            $status = 0;
        }
    };
    $status &&= Test::Util::HandleException("BaseMO::GetCurrentTreeViewObjectName");

    return $status;
}


sub TestGetCurrentObjectTypeIndex
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};

    my $status = 1;

    eval {
        my $value = $baseMO->GetCurrentObjectTypeIndex();
        if ($value != 1) {
            $baseMO->LogInfo("Got unexpected value for object type index"
                                            . " (expected 1, got $value)");
            $status = 0;
        }
    };
    $status &&= Test::Util::HandleException("BaseMO::GetCurrentObjectTypeIndex");

    return $status;
}


sub TestGetCurrentObjectInstanceIndex
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};

    my $status = 1;

    eval {
        my $value = $baseMO->GetCurrentObjectInstanceIndex();
        if ($value != 0) {
            $baseMO->LogInfo("Got unexpected value for object instance index"
                                                . " (expected 1, got $value)");
            $status = 0;
        }
    };
    $status &&= Test::Util::HandleException("BaseMO::GetCurrentObjectInstanceIndex");

    return $status;
}


sub TestGetTreeViewObjectDetail
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};

    my $status = 1;

    eval {
        my $value = $baseMO->GetTreeViewObjectDetail(1, 0, "_this");
        if ($value ne "THIS AGAIN") {
            $baseMO->LogInfo("Got unexpected value for object detail"
                           . " (expected \"THIS AGAIN\", got $value)");
            $status = 0;
        }
    };
    $status &&= Test::Util::HandleException("BaseMO::GetTreeViewObjectDetail");

    return $status;
}


sub TestGetMessageTemplate
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};

    my $status = 1;

    eval {
        my $value = $baseMO->GetMessageTemplate("MSG_FIRST_SAMPLE");
        if ($value ne "First sample for %1.") {
            $baseMO->LogInfo("Got unexpected value for message template"
                    . " (expected \"First sample for %1.\", got $value)");
            $status = 0;
        }
    };
    $status &&= Test::Util::HandleException("BaseMO::GetMessageTemplate");

    return $status;
}


sub TestNQAMEnvSetJobID
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};
    my $amEnv  = $self->{AMEnvironment};

    my $status = 1;

    eval {
        $amEnv->SetJobID(27);
    };
    $status &&= Test::Util::HandleException("AMEnvironment::SetJobID");

    return $status;
}


sub TestNQAMEnvGetJobID
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};
    my $amEnv  = $self->{AMEnvironment};

    my $status = 1;

    eval {
        my $jobID = $amEnv->GetJobID();
        if ($jobID != 27) {
            $baseMO->LogInfo("Got unexpected value for job id"
                               . " (expected 27, got $jobID)");
            $status = 0;
        }
    };
    $status &&= Test::Util::HandleException("AMEnvironment::GetJobID");

    return $status;
}


sub TestNQAMEnvSetMachineName
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};
    my $amEnv  = $self->{AMEnvironment};

    my $status = 1;

    eval {
        $amEnv->SetMachineName("MACHINE");
    };
    $status &&= Test::Util::HandleException("AMEnvironment::SetMachineName");

    return $status;
}


sub TestNQAMEnvGetMachineName
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};
    my $amEnv  = $self->{AMEnvironment};

    my $status = 1;

    eval {
        my $machineName = $amEnv->GetMachineName();
        if ($machineName ne "MACHINE") {
            $baseMO->LogInfo("Got unexpected value for machine name"
                      . " (expected \"MACHINE\", got $machineName)");
            $status = 0;
        }
    };
    $status &&= Test::Util::HandleException("AMEnvironment::GetMachineName");

    return $status;
}


sub TestNQAMEnvSetScriptInterval
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};
    my $amEnv  = $self->{AMEnvironment};

    my $status = 1;

    eval {
        $amEnv->SetScriptInterval(150);
    };
    $status &&= Test::Util::HandleException("AMEnvironment::SetScriptInterval");

    return $status;
}


sub TestNQAMEnvGetScriptInterval
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};
    my $amEnv  = $self->{AMEnvironment};

    my $status = 1;

    eval {
        my $interval = $amEnv->GetScriptInterval();
        if ($interval != 150) {
            $baseMO->LogInfo("Got unexpected value for script interval"
                                    . " (expected 150, got $interval)");
            $status = 0;
        }
    };
    $status &&= Test::Util::HandleException("AMEnvironment::GetScriptInterval");

    return $status;
}


sub TestNQAMEnvSetIterationCount
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};
    my $amEnv  = $self->{AMEnvironment};

    my $status = 1;

    eval {
        $amEnv->SetIterationCount(5);
    };
    $status &&= Test::Util::HandleException("AMEnvironment::SetIterationCount");

    return $status;
}


sub TestNQAMEnvGetIterationCount
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};
    my $amEnv  = $self->{AMEnvironment};

    my $status = 1;

    eval {
        my $iterationCount = $amEnv->GetIterationCount();
        if ($iterationCount != 5) {
            $baseMO->LogInfo("Got unexpected value for script interval"
                                . " (expected 5, got $iterationCount)");
            $status = 0;
        };
    };
    $status &&= Test::Util::HandleException("AMEnvironment::GetIterationCount");

    return $status;
}


sub TestNQAMEnvSetSecurityContext
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};
    my $amEnv  = $self->{AMEnvironment};

    my $status = 1;

    eval {
        $amEnv->SetSecurityContext("LABEL",
                                   "SUBLABEL",
                                   "VALUE1",
                                   "VALUE2",
                                   "VALUE3",
                                   0);
    };
    $status &&= Test::Util::HandleException("AMEnvironment::SetSecurityContext");

    return $status;
}


sub TestNQAMEnvGetSecurityContext
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};
    my $amEnv  = $self->{AMEnvironment};

    my $status = 1;

    eval {
        my @values = $amEnv->GetSecurityContext("LABEL", "SUBLABEL");
        if (@values != 4 || $values[0] ne "VALUE1"
                         || $values[1] ne "VALUE2"
                         || $values[2] ne "VALUE3"
                         || $values[3] != 0) {
            $baseMO->LogInfo("Got unexpected value for security context"
                        . " (expected \"VALUE1, VALUE2, VALUE3, 0\", got "
                        . "\"" . join(", ", @values) . "\"");
        }
    };
    $status &&= Test::Util::HandleException("AMEnvironment::GetSecurityContext");

    return $status;
}


sub TestNQEWAbortScript
{
    my $self       = shift;
    my $baseMO     = $self->{BaseMO};
    my $extWrapper = $self->{ExtWrapper};
    my $tvor       = $self->{TreeViewObjectResults};

    my $status = 1;

    open(OLDOUT, ">& STDOUT");
    open(STDOUT, "> $DEBUG_TMP_FILE");

    eval {
        my $tvorName = $baseMO->GetCurrentTreeViewObjectName();
        $extWrapper->AbortScript($tvorName, "Abort!", 6, 0);
        $extWrapper->AbortScript($tvorName, "Abort!", 6, 1);
    };
    $status &&= Test::Util::HandleException("ExtWrapper::AbortScript");

    open(STDOUT, ">& OLDOUT");

    local $/ = undef;
    my $fh = new FileHandle("< $DEBUG_TMP_FILE");
    my $lines = <$fh>;
    $fh = undef;

    if ($lines ne "AbortScript:\n"
                . "  treeViewObject: object2 = XXX:YYY:WWW\n"
                . "  abortMessage: Abort!\n"
                . "  severity: 6\n"
                . "  raiseError: 0\n"
                . "\n"
                . "AbortScript:\n"
                . "  treeViewObject: object2 = XXX:YYY:WWW\n"
                . "  abortMessage: Abort!\n"
                . "  severity: 10\n"
                . "  raiseError: 1\n"
                . "\n") {
        $baseMO->LogInfo("Got unexpected AbortScript output");
        $status = 0;
    }


    return $status;
}


sub TestNQEWCreateData
{
    my $self       = shift;
    my $baseMO     = $self->{BaseMO};
    my $extWrapper = $self->{ExtWrapper};
    my $tvor       = $self->{TreeViewObjectResults};

    my $status = 1;

    open(OLDOUT, ">& STDOUT");
    open(STDOUT, "> $DEBUG_TMP_FILE");

    eval {
        my $tvorName = $baseMO->GetCurrentTreeViewObjectName();
        $extWrapper->CreateData("ds1",
                                "Datastream Legend",
                                "Dynamic Legend",
                                $tvorName,
                                121.3,
                                "Data details",
                                0);
    };
    $status &&= Test::Util::HandleException("ExtWrapper::CreateData");

    open(STDOUT, ">& OLDOUT");

    local $/ = undef;
    my $fh = new FileHandle("< $DEBUG_TMP_FILE");
    my $lines = <$fh>;
    $fh = undef;

    if ($lines ne "CreateData:\n"
                . "  datastreamID: ds1\n"
                . "  legend: Datastream Legend\n"
                . "  dynamicLegend: Dynamic Legend\n"
                . "  treeViewObject: object2 = XXX:YYY:WWW\n"
                . "  value: 121.3\n"
                . "  dataDetails: Data details\n"
                . "  areDetailsInFile: 0\n"
                . "  dynamicTableSchema: \n"
                . "  logLimitInDays: -1\n"
                . "  deleteDetailsFile: 1\n"
                . "\n") {
        $baseMO->LogInfo("Got unexpected CreateData output");
        $status = 0;
    }

    return $status;
}


sub TestNQEWCreateEvent
{
    my $self       = shift;
    my $baseMO     = $self->{BaseMO};
    my $extWrapper = $self->{ExtWrapper};
    my $tvor       = $self->{TreeViewObjectResults};

    my $status = 1;

    open(OLDOUT, ">& STDOUT");
    open(STDOUT, "> $DEBUG_TMP_FILE");

    eval {
        my $tvorName = $baseMO->GetCurrentTreeViewObjectName();
        $extWrapper->CreateEvent(12,
                                 "Short Event Message",
                                 "Bogus Action",
                                 $tvorName,
                                 14.3,
                                 "Event Details",
                                 "Event Source",
                                 10001,
                                 0,
                                 0);
    };
    $status &&= Test::Util::HandleException("ExtWrapper::CreateEvent");

    open(STDOUT, ">& OLDOUT");

    local $/ = undef;
    my $fh = new FileHandle("< $DEBUG_TMP_FILE");
    my $lines = <$fh>;
    $fh = undef;

    if ($lines ne "CreateEvent:\n"
                . "  severity: 12\n"
                . "  shortMessage: Short Event Message\n"
                . "  actionName: Bogus Action\n"
                . "  treeViewObject: object2 = XXX:YYY:WWW\n"
                . "  value: 14.3\n"
                . "  eventDetails: Event Details\n"
                . "  eventSource: Event Source\n"
                . "  eventID: 10001\n"
                . "  areDetailsInFile: 0\n"
                . "  deleteDetailsFile: 0\n"
                . "\n") {
        $baseMO->LogInfo("Got unexpected CreateData output");
        $status = 0;
    }

    return $status;
}


sub TestNQEWExportData
{
    my $self       = shift;
    my $baseMO     = $self->{BaseMO};
    my $extWrapper = $self->{ExtWrapper};

    my $status = 1;

    eval {
        $extWrapper->ExportData("Data Key", "Data Value");
    };
    $status &&= Test::Util::HandleException("ExtWrapper::ExportData");

    return $status;
}


sub TestNQEWExportHugeData
{
    my $self       = shift;
    my $baseMO     = $self->{BaseMO};
    my $extWrapper = $self->{ExtWrapper};

    my $status = 1;

    eval {
        $extWrapper->ExportHugeData("Huge Data Key", "Huge Data Value");
    };
    $status &&= Test::Util::HandleException("ExtWrapper::ExportHugeData");

    return $status;
}


sub TestNQEWImportData
{
    my $self       = shift;
    my $baseMO     = $self->{BaseMO};
    my $extWrapper = $self->{ExtWrapper};

    my $status = 1;

    eval {
        my $data = $extWrapper->ImportData("Data Key");
        if ($data ne "Data Value") {
            $baseMO->LogInfo("Got unexpected value for Data Key"
                      . " (expected \"Data Value\", got $data)");
            $status = 0;
        }
    };
    $status &&= Test::Util::HandleException("ExtWrapper::ImportData");

    return $status;
}


sub TestNQEWImportHugeData
{
    my $self       = shift;
    my $baseMO     = $self->{BaseMO};
    my $extWrapper = $self->{ExtWrapper};

    my $status = 1;

    eval {
        my $data = $extWrapper->ImportHugeData("Huge Data Key");
        if ($data ne "Huge Data Value") {
            $baseMO->LogInfo("Got unexpected value for Data Key"
                      . " (expected \"Data Value\", got $data)");
            $status = 0;
        }
    };
    $status &&= Test::Util::HandleException("ExtWrapper::ImportHugeData");

    return $status;
}


sub TestNQEWGetJobID
{
    my $self       = shift;
    my $baseMO     = $self->{BaseMO};
    my $extWrapper = $self->{ExtWrapper};

    my $status = 1;

    eval {
        my $jobID = $extWrapper->GetJobID();
        if ($jobID != 27) {
            $baseMO->LogInfo("Got unexpected value for job id"
                               . " (expected 27, got $jobID)");
            $status = 0;
        }
    };
    $status &&= Test::Util::HandleException("ExtWrapper::GetJobID");

    return $status;
}


sub TestNQEWGetMachineName
{
    my $self       = shift;
    my $baseMO     = $self->{BaseMO};
    my $extWrapper = $self->{ExtWrapper};

    my $status = 1;

    eval {
        my $machineName = $extWrapper->GetMachineName();
    };
    $status &&= Test::Util::HandleException("ExtWrapper::GetMachineName");

    return $status;
}


sub TestNQEWGetScriptInterval
{
    my $self       = shift;
    my $baseMO     = $self->{BaseMO};
    my $extWrapper = $self->{ExtWrapper};

    my $status = 1;

    eval {
        my $interval = $extWrapper->GetScriptInterval();
        if ($interval != 150) {
            $baseMO->LogInfo("Got unexpected value for script interval"
                                    . " (expected 150, got $interval)");
            $status = 0;
        }
    };
    $status &&= Test::Util::HandleException("ExtWrapper::GetScriptInterval");

    return $status;
}


sub TestNQEWGetSecurityContext
{
    my $self       = shift;
    my $baseMO     = $self->{BaseMO};
    my $extWrapper = $self->{ExtWrapper};

    my $status = 1;

    eval {
        my @values = $extWrapper->GetSecurityContext("LABEL", "SUBLABEL");
        if (@values != 3 || $values[0] ne "VALUE1"
                         || $values[1] ne "VALUE2"
                         || $values[2] ne "VALUE3") {
            $baseMO->LogInfo("Got unexpected value for security context"
                        . " (expected \"VALUE1, VALUE2, VALUE3\", got "
                        . "\"" . join(", ", @values) . "\"");
            $status = 0;
        }
    };
    $status &&= Test::Util::HandleException("ExtWrapper::GetSecurityContext");

    return $status;
}


sub TestNQEWGetTempFileName
{
    my $self       = shift;
    my $baseMO     = $self->{BaseMO};
    my $extWrapper = $self->{ExtWrapper};

    my $status = 1;

    eval {
        my $value = $extWrapper->GetTempFileName("/foo/bar", "mumble", 12);
        if ($value ne "/foo/bar/mumble12") {
            $baseMO->LogInfo("Got unexpected value for temp file name"
                    . " (expected \"/foo/bar/mumble12\", got $value)");
            $status = 0;
        }
    };
    $status &&= Test::Util::HandleException("ExtWrapper::GetTempFileName");

    return $status;
}


sub TestNQEWGetIterationCount
{
    my $self       = shift;
    my $baseMO     = $self->{BaseMO};
    my $extWrapper = $self->{ExtWrapper};

    my $status = 1;

    eval {
        my $iterationCount = $extWrapper->GetIterationCount();
        if ($iterationCount != 5) {
            $baseMO->LogInfo("Got unexpected value for script interval"
                                . " (expected 5, got $iterationCount)");
            $status = 0;
        };
    };
    $status &&= Test::Util::HandleException("ExtWrapper::GetIterationCount");

    return $status;
}


sub TestNQEWTrace
{
    my $self       = shift;
    my $baseMO     = $self->{BaseMO};
    my $extWrapper = $self->{ExtWrapper};

    my $status = 1;

    eval {
        $extWrapper->Trace("This is an ExtWrapper trace with a % sign in it");
        $extWrapper->Trace("This is an ExtWrapper trace with a %s in it");
    };
    $status &&= Test::Util::HandleException("ExtWrapper::Trace");

    my $fh = new FileHandle("< $DEBUG_LOG_FILE");
    my @lines = <$fh>;
    $fh = undef;

    if (grep(/ExtWrapper trace/, @lines) != 2) {
        $baseMO->LogInfo("A trace that should have been written to the "
                                                 . "trace file, wasn't.");
        $status = 0;
    }

    return $status;
}


sub TestValue
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};

    my $status = 1;

    my ($octetStringValue,
        $oidValue1,
        $oidValue2,
        $ipAddressValue1,
        $ipAddressValue2,
        $timeValue,
        $dateTimeValue1,
        $dateTimeValue2);

    eval {
        $octetStringValue = NetIQ::AMSDK::NQOctetStringValue->new("a\x00b");
        $oidValue1        = NetIQ::AMSDK::NQOIDValue->new(".1.22.333.4444");
        $oidValue2        = NetIQ::AMSDK::NQOIDValue->new([ 1, 22, 333, 4444 ]);
        $ipAddressValue1  = NetIQ::AMSDK::NQIPAddressValue->new("1.2.3.4");
        $ipAddressValue2  = NetIQ::AMSDK::NQIPAddressValue->new(16909060);
        $timeValue        = NetIQ::AMSDK::NQTimeValue->new("13:31:55");
        $dateTimeValue1   = NetIQ::AMSDK::NQDateTimeValue->new(1071023085);
        $dateTimeValue2   = NetIQ::AMSDK::NQDateTimeValue->new("2003-12-09 21:24:45");
    };
    $status &&= Test::Util::HandleException("Value Construction");

    my $oldValue =
    {
        Integer         => 1,
        Float           => 2.7,
        String          => "string",
        OctetString     => $octetStringValue,
        OID1            => $oidValue1,
        OID2            => $oidValue2,
        IPAddress1      => $ipAddressValue1,
        IPAddress2      => $ipAddressValue2,
        Time            => $timeValue,
        DateTime1       => $dateTimeValue1,
        DateTime2       => $dateTimeValue2,
    };

    my $newValue = NetIQ::AMSDK::TestValue($oldValue);

    my @oldKeys = sort(keys(%$oldValue));
    my @newKeys = sort(keys(%$newValue));

    if (@oldKeys != @newKeys) {
        $baseMO->LogInfo("Conversion changed hash key count");
        $status = 0;
    }
    else {
        for my $i (0..$#oldKeys-1) {
            if ($oldKeys[$i] ne $newKeys[$i]) {
                $baseMO->LogInfo("Hash key mismatch: "
                      . "$oldKeys[$i] != $newKeys[$i]");
                $status = 0;
            }
        }
    }

    if ($newValue->{Integer} != 1) {
        $baseMO->LogInfo("Bad value for key Integer: $newValue->{Integer}");
        $status = 0;
    }
    if ($newValue->{Float} != 2.7) {
        $baseMO->LogInfo("Bad value for key Float: $newValue->{Float}");
        $status = 0;
    }
    if ($newValue->{String} ne "string") {
        $baseMO->LogInfo("Bad value for key String: $newValue->{String}");
        $status = 0;
    }

    if ($newValue->{OctetString}->AsString() ne "610062") {
        $baseMO->LogInfo("Bad string for OctetString");
        $status = 0;
    }
    if ($newValue->{OID1}->AsString() ne ".1.22.333.4444") {
        $baseMO->LogInfo("Bad string for first OID");
        $status = 0;
    }
    if ($newValue->{OID1}->AsString() ne ".1.22.333.4444") {
        $baseMO->LogInfo("Bad string for second OID");
        $status = 0;
    }
    if ($newValue->{IPAddress1}->AsString() ne "1.2.3.4") {
        $baseMO->LogInfo("Bad string for first IPAddress");
        $status = 0;
    }
    if ($newValue->{IPAddress2}->AsString() ne "1.2.3.4") {
        $baseMO->LogInfo("Bad string for second IPAddress");
        $status = 0;
    }
    if ($newValue->{Time}->AsString() ne "13:31:55") {
        $baseMO->LogInfo("Bad string for Time");
        $status = 0;
    }
    if ($newValue->{DateTime1}->AsString() ne "2003-12-09 21:24:45") {
        $baseMO->LogInfo("Bad string for first DateTime");
        $status = 0;
    }
    if ($newValue->{DateTime2}->AsString() ne "2003-12-09 21:24:45") {
        $baseMO->LogInfo("Bad string for second DateTime");
        $status = 0;
    }

  # print "OctetString: ", $newValue->{OctetString}->AsString(), "\n";
  # print "OID1:        ", $newValue->{OID1}->AsString(),        "\n";
  # print "OID2:        ", $newValue->{OID2}->AsString(),        "\n";
  # print "IPAddress1:  ", $newValue->{IPAddress1}->AsString(),  "\n";
  # print "IPAddress2:  ", $newValue->{IPAddress2}->AsString(),  "\n";
  # print "Time:        ", $newValue->{Time}->AsString(),        "\n";
  # print "DateTime1:   ", $newValue->{DateTime1}->AsString(),   "\n";
  # print "DateTime2:   ", $newValue->{DateTime2}->AsString(),   "\n";

    my $octetString = $newValue->{OctetString}->GetOctets();
    my $octetLength = length($octetString);

    my $time = join(":", $newValue->{Time}->GetHourMinSec());

    my $oid1 = "." . join(".", $newValue->{OID1}->GetOID());
    my $oid2 = "." . join(".", $newValue->{OID2}->GetOID());

    if ($octetString ne "a\x00b") {
        $baseMO->LogInfo("Bad value for OctetString");
        $status = 0;
    }
    if ($oid1 ne ".1.22.333.4444") {
        $baseMO->LogInfo("Bad value for first OID");
        $status = 0;
    }
    if ($oid2 ne ".1.22.333.4444") {
        $baseMO->LogInfo("Bad value for second OID");
        $status = 0;
    }
    if ($newValue->{IPAddress1}->AsLong() != 16909060) {
        $baseMO->LogInfo("Bad value for first IPAddress");
        $status = 0;
    }
    if ($newValue->{IPAddress2}->AsLong() != 16909060) {
        $baseMO->LogInfo("Bad value for second IPAddress");
        $status = 0;
    }
    if ($time ne "13:31:55") {
        $baseMO->LogInfo("Bad value for Time");
        $status = 0;
    }
    if ($newValue->{DateTime1}->GetSecondsSinceEpoch() != 1071023085) {
        $baseMO->LogInfo("Bad value for first DateTime");
        $status = 0;
    }
    if ($newValue->{DateTime2}->GetSecondsSinceEpoch() != 1071023085) {
        $baseMO->LogInfo("Bad value for second DateTime");
        $status = 0;
    }

  # print "OctetString: ", $octetString, " (length=$octetLength)",         "\n";
  # print "OID1:        ", $oid1,                                          "\n";
  # print "OID2:        ", $oid2,                                          "\n";
  # print "IPAddress1:  ", $newValue->{IPAddress1}->AsLong(),              "\n";
  # print "IPAddress2:  ", $newValue->{IPAddress2}->AsLong(),              "\n";
  # print "Time:        ", $time,                                          "\n";
  # print "DateTime1:   ", $newValue->{DateTime1}->GetSecondsSinceEpoch(), "\n";
  # print "DateTime2:   ", $newValue->{DateTime2}->GetSecondsSinceEpoch(), "\n";

    return $status;
}


sub TestValueCleanup
{
    my $self   = shift;
    my $baseMO = $self->{BaseMO};

    NetIQ::AMSDK::TestValue(undef);

    return 1;
}

1;

