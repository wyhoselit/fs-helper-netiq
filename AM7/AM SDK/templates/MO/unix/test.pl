
use strict;
use Test;

use Test::BaseMO;

our(@tests);

BEGIN
{
    @tests =
    (
        "TestSetTraceLevel",
        "TestSetTraceSections",
        "TestTrace",
        "TestTraceSection",
        "TestLogInfo",
        "TestAssert",
        "TestGetPlatformCode",
        "TestGetNQExtWrapper",
        "TestSetProperty",
        "TestValidate",
        "TestGetProperty",
        "TestGetDatastreamProperty",
        "TestGetKsParameterProperty",
        "TestGetThresholdProperty",
        "TestGetEventFlagsProperty",

        "TestTVORNew",
        "TestTVORSetProperty",
        "TestTVORGetProperty",
        "TestTVORGetNumberOfProperties",
        "TestTVORSetEventProperties",
        "TestTVORGetEventProperties",
        "TestTVORSetDatastreamProperty",
        "TestTVORSetDatastreamProperties",
        "TestTVORGetDatastreamProperty",
        "TestTVORGetNumberOfDatastreamProperties",
        "TestTVORGetDatastreamPropertyName",
        "TestTVORGetNumberOfDatastreams",
        "TestTVORGetDatastreamName",
        "TestTVORSetDatastreamToUndefined",
        "TestTVORAddDynamicObjectResults",
        "TestTVORGetDynamicObjectResults",
        "TestTVORGetNumberOfDynamicObjectResults",

        "TestMoveToFirstTreeViewObject",
        "TestMoveToNextTreeViewObject",
        "TestValidateResults",
        "TestCalculateDeltaBetweenIterations",
        "TestCheckIfThresholdsCrossed",
        "TestGetCurrentTreeViewObjectDetail",
        "TestGetCurrentTreeViewObjectName",
        "TestGetCurrentObjectTypeIndex",
        "TestGetCurrentObjectInstanceIndex",
        "TestGetTreeViewObjectDetail",
        "TestGetMessageTemplate",

      # "TestNQAMEnvSetLogFile",
        "TestNQAMEnvSetJobID",
        "TestNQAMEnvGetJobID",
        "TestNQAMEnvSetMachineName",
        "TestNQAMEnvGetMachineName",
        "TestNQAMEnvSetScriptInterval",
        "TestNQAMEnvGetScriptInterval",
        "TestNQAMEnvSetIterationCount",
        "TestNQAMEnvGetIterationCount",
        "TestNQAMEnvSetSecurityContext",
        "TestNQAMEnvGetSecurityContext",

        "TestNQEWAbortScript",
        "TestNQEWCreateData",
        "TestNQEWCreateEvent",
        "TestNQEWExportData",
        "TestNQEWExportHugeData",
        "TestNQEWImportData",
        "TestNQEWImportHugeData",
        "TestNQEWGetJobID",
        "TestNQEWGetMachineName",
        "TestNQEWGetScriptInterval",
        "TestNQEWGetSecurityContext",
        "TestNQEWGetTempFileName",
        "TestNQEWGetIterationCount",
        "TestNQEWTrace",

        "TestValue",
        "TestValueCleanup",
    );

    # @tests = ("TestValue");

    plan tests => scalar(@tests)
}

my $count = $ARGV[0] || 1;

for (1 .. $count) {
    runTests();
}

sub runTests
{
    my $baseMOTest = Test::BaseMO->new("./Test.log");
    Test::Util::SetBaseMO($baseMOTest->{BaseMO});

    for my $test (@tests) {
        my $testSub = eval('\&Test::BaseMO::'.$test);
        ok(&$testSub($baseMOTest), 1, $test);
    }
}
