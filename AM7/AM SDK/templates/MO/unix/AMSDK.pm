################################################################################
#
# Copyright (c) 2004  NetIQ Corporation. All rights reserved.
#
# NetIQ::AMSDK.pm - Perl interface to the AppManager SDK
#
# This file contains all of the Perl packages that make up the AppManager SDK
# Perl interface.  This code works in conjunction with the XS code in AMSDK.xs,
# and the C++ code in BaseMO.cpp, TreeViewObjectResults.cpp, etc.
#
################################################################################

package NetIQ::AMSDK;

require 5.005;

use strict;
use vars qw($VERSION @ISA @EXPORT);

require Exporter;
require DynaLoader;

our @ISA    = qw(Exporter DynaLoader);
our @EXPORT = qw();

our $VERSION = '1.0';

bootstrap NetIQ::AMSDK $VERSION;


################################################################################
#
# Package NetIQ::AMSDK
#
################################################################################
package NetIQ::AMSDK;


# Event Codes
#
# These are the event code values.
#
#
our($EVENT_CODE_NO_EVENT)            = "EVENT_CODE_NO_EVENT";
our($EVENT_CODE_INTERNAL_FAILURE)    = "EVENT_CODE_INTERNAL_FAILURE";


################################################################################
#
# Package NetIQ::AMSDK::NQBaseMO
#
################################################################################
package NetIQ::AMSDK::NQBaseMO;


# NetIQ::AMSDK::NQBaseMO::new
#
# Constructs a new NQBaseMO instance.  The $testMode parameter can be used
# to specify that the MO should run in test mode, outside of the AppManager
# environment.
#
# Parameters:
#   $testMode - True to run in test mode, false (the default) otherwise
#
# Returns:
#   A blessed reference to a new NQBaseMO object
#
sub new
{
    my $proto    = shift;
    my $testMode = $_[0];

    my $class = ref($proto) || $proto;

    my $self =
    {
        _NQBaseMO => BaseMO_new($testMode),
        _TestMode => $testMode ? 1 : 0,
        _Delete   => 1,
    };

    return bless($self, $class);
}


# NetIQ::AMSDK::NQBaseMO::DESTROY
#
# Destroys a NQBaseMO object.  This method is called implicitly when
# the NQBaseMO object goes out of scope and is no longer referenced.
#
# Parameters:
#   None
#
# Returns:
#   undef
#
sub DESTROY
{
    my $self = shift;

    if ($self->{_Delete}) {
        $self->{_Delete} = 0;
        BaseMO_delete($self->{_NQBaseMO});
    }
}


# NetIQ::AMSDK::NQBaseMO::GetNQExtWrapper
#
# Gets the NQExtWrapper object that is associated with the NQBaseMO.  The
# NQExtWrapper provides access to core AppManager facilities, such as for
# creating datastreams or events, or for importing or exporting data.
#
# Paramters:
#   None
#
# Returns:
#   A blessed reference to the ExtWrapper object used by the NQBaseMO
#
sub GetNQExtWrapper
{
    my $self = shift;

    my $_self = $self->{_NQBaseMO};

    if (! defined($self->{_NQExtWrapper})) {
        $self->{_NQExtWrapper} = BaseMO_GetNQExtWrapper($_self);
        $self->{_NQExtWrapper}->{_TestMode} = $self->{_TestMode};
    }

    return $self->{_NQExtWrapper};
}


# NetIQ::AMSDK::NQBaseMO::GetAMEnvironment
#
# Gets the AMEnvironment object that is associated with the NQBaseMO.  The
# AMEnvironment provides the ability to mimic certain AppManager abilities
# when running in test mode.
#
# Paramters:
#   None
#
# Returns:
#   A blessed reference to the AMEnvironment object used by the NQBaseMO
#
sub GetAMEnvironment
{
    my $self = shift;

    my $_self = $self->{_NQBaseMO};

    if (! defined($self->{_NQAMEnvironment})) {
        $self->{_NQAMEnvironment} = BaseMO_GetAMEnvironment($_self);
        $self->{_NQAMEnvironment}->{_TestMode} = $self->{_TestMode};
    }

    return $self->{_NQAMEnvironment};
}


# NetIQ::AMSDK::NQBaseMO::GetPlatformCode
#
# Gets the platform code, which is an integer indicating what operating
# system the agent is running on.
#
# Paramters:
#   None
#
# Returns:
#   An integer representing the platform code
#
sub GetPlatformCode
{
    my $self = shift;

    my $_self = $self->{_NQBaseMO};

    return BaseMO_GetPlatformCode($_self);
}


# NetIQ::AMSDK::NQBaseMO::SetTraceLevel
#
# Sets the trace level.  Only those traces that specify a level less than
# or equal to the trace level set with this method will be written to the
# trace file.
#
# Note that the trace level affects only those traces written using the
# Trace method.  Traces written using the TraceSection method are not
# affected by the trace level (but see also SetTraceSections).
#
# Parameters:
#   $traceLevel - The trace level (must be greater than or equal to zero)
#
# Returns:
#   undef
#
sub SetTraceLevel
{
    my $self       = shift;
    my $traceLevel = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQBaseMO::SetTraceLevel",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQBaseMO::SetTraceLevel",
        "traceLevel",
        $traceLevel,
        "INTEGER",
        1);

    my $_self = $self->{_NQBaseMO};

    return BaseMO_SetTraceLevel($_self,
                                $traceLevel);
}


# NetIQ::AMSDK::NQBaseMO::SetTraceSections
#
# Sets the sections to be traced.  The $sections parameter is an integer
# bitmask (hence specifying up to 32 sections), where the bit at index N
# specifies whether section N should be traced.  (If the bit is set, the
# section is traced, otherwise it is not.)
# 
# Note that the trace sections specified here affect only traces written
# using the TraceSection method.  Traces written using the Trace method
# are not affected by the sections specified here.  See also SetTraceLevel.
#
# Parameters:
#   $traceSections - The trace sections bitmask
#
# Returns:
#   undef
#
sub SetTraceSections
{
    my $self          = shift;
    my $traceSections = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQBaseMO::SetTraceSections",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQBaseMO::SetTraceSections",
        "traceSections",
        $traceSections,
        "INTEGER",
        1);

    my $_self = $self->{_NQBaseMO};

    return BaseMO_SetTraceSections($_self,
                                   $traceSections);
}

# NetIQ::AMSDK::NQBaseMO::Trace
#
# Write a trace message to the trace file.  The trace is written to the file
# only if tracing is enabled (see SetDebugProperties) and if $traceVerbosityLevel 
# is less than or equal to the trace level set by SetTraceLevel.
#
# Parameters:
#   $traceVerbosityLevel - The trace level for this trace
#   $traceData - The trace message
#
# Returns:
#   undef
#
sub Trace
{
    my $self  = shift;
    my $traceVerbosityLevel = $_[0];
    my $traceData = $_[1];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQBaseMO::Trace",
        scalar(@_),
        2);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQBaseMO::Trace",
        "traceVerbosityLevel",
        $traceVerbosityLevel,
        "INTEGER",
        1);

    my $_self = $self->{_NQBaseMO};

    return BaseMO_Trace($_self,
                        $traceVerbosityLevel,
                        $traceData);
}


# NetIQ::AMSDK::NQBaseMO::TraceSection
#
# Write a trace message to the trace file.  The trace is written to the file
# only if tracing is enabled (see SetDebugProperties) and if tracing for the
# specified section is enabled (see SetTraceSections).
#
# Parameters:
#   $traceSectionNumber - The trace section for this trace
#   $traceData   - The trace message
#
# Returns:
#   undef
#
sub TraceSection
{
    my $self               = shift;
    my $traceSectionNumber = $_[0];
    my $traceData          = $_[1];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQBaseMO::TraceSection",
        scalar(@_),
        2);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQBaseMO::TraceSection",
        "traceSectionNumber",
        $traceSectionNumber,
        "INTEGER",
        1);

    my $_self = $self->{_NQBaseMO};

    return BaseMO_TraceSection($_self,
                               $traceSectionNumber,
                               $traceData);
}


# NetIQ::AMSDK::NQBaseMO::LogInfo
#
# Write a log message to the log file.
#
# Parameters:
#   $logData - The log message
#
# Returns:
#   undef
#
sub LogInfo
{
    my $self    = shift;
    my $logData = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQBaseMO::LogInfo",
        scalar(@_),
        1);

    my $_self = $self->{_NQBaseMO};

    # The underlying logging code uses sprintf to format the final log
    # message, but we expect that the log message has already been
    # formatted, so we escape all %'s so they'll be output properly.
    $logData =~ s/%/%%/g;

    return BaseMO_LogInfo($_self,
                          $logData);
}


# NetIQ::AMSDK::NQBaseMO::Assert
#
# Assert that a condition is true.  If it is not, write a message to the
# assert file (see SetDebugProperties) and throw an exception (die).
#
# Parameters:
#   $assertCondition - The result of some expression, treated as a Boolean
#   $assertData - The text of the assert message to write to the assert file
#
# Returns:
#   undef
#
sub Assert
{
    my $self            = shift;
    my $assertCondition = $_[0];
    my $assertData      = $_[1];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQBaseMO::Assert",
        scalar(@_),
        2);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQBaseMO::Assert",
        "assertCondition",
        $assertData,
        "SCALAR",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQBaseMO::Assert",
        "assertData",
        $assertData,
        "STRING",
        0);

    if (! $assertCondition) {
        my $_self = $self->{_NQBaseMO};
        return BaseMO_Assert($_self, $assertData);
    }
}


# NetIQ::AMSDK::NQBaseMO::SetProperty
#
# Sets the value of a property.
#
# The property name must be a string.  The property value should be of a
# type as is appropriate for the specified property key.  This might be
# a simple scalar (int/double/string), or an (array or hash) reference,
# or a reference to a Value type (e.g., NQOctetStringValue, NQOIDValue, etc.)
# Note that a scalar reference is never an appropriate type for the value.
#
# Parameters:
#   $propertyName  - The name of the property
#   $propertyValue - The value of the property
#
# Returns:
#   undef
#
sub SetProperty
{
    my $self          = shift;
    my $propertyName  = $_[0];
    my $propertyValue = $_[1];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQBaseMO::SetProperty",
        scalar(@_),
        2);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQBaseMO::SetProperty",
        "propertyName",
        $propertyName,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQBaseMO::SetProperty",
        "propertyValue",
        $propertyValue,
        "ANYTHING",
        1);

    my $_self = $self->{_NQBaseMO};

    return BaseMO_SetProperty($_self,
                              $propertyName,
                              $propertyValue);
}


# NetIQ::AMSDK::NQBaseMO::GetProperty
#
# Gets the value associated with the specified property.  The type of value
# returned depends upon the property.  The return value is a scalar of some
# sort (integer/double/string), an array or hash reference, or a reference
# to a Value class (e.g., NQOctetStringValue, NQOIDValue, etc.).
#
# Parameters:
#   $propertyName - The name of the property whose value is to be returned
#
# Returns:
#   The property value (a scalar, array reference, or hash reference)
#
sub GetProperty
{
    my $self          = shift;
    my $propertyName  = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQBaseMO::GetProperty",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQBaseMO::GetProperty",
        "propertyName",
        $propertyName,
        "STRING",
        1);

    my $_self = $self->{_NQBaseMO};

    return BaseMO_GetProperty($_self,
                              $propertyName);
}


# NetIQ::AMSDK::NQBaseMO::GetThreadLock
#
# Gets the thread lock (mutex).  If another thread already has the lock
# for the function specified as the parameter to this method, this thread
# will block until the other thread releases the lock.
#
# Parameters:
#   $functionName - The name of the function to be protected by the lock
#
# Returns:
#   undef
#
sub GetThreadLock
{
    my $self         = shift;
    my $functionName = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQBaseMO::GetThreadLock",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQBaseMO::GetThreadLock",
        "functionName",
        $functionName,
        "STRING",
        1);

    my $_self = $self->{_NQBaseMO};

    return BaseMO_GetThreadLock($_self,
                                $functionName);
}


# NetIQ::AMSDK::NQBaseMO::ReleaseThreadLock
#
# Releases a thread lock (mutex) previously obtained using GetThreadLock.
#
# Parameters:
#   $functionName - The name of the function whose lock is to be released
#
# Returns:
#   undef
#
sub ReleaseThreadLock
{
    my $self         = shift;
    my $functionName = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQBaseMO::ReleaseThreadLock",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQBaseMO::ReleaseThreadLock",
        "functionName",
        $functionName,
        "STRING",
        1);

    my $_self = $self->{_NQBaseMO};

    return BaseMO_ReleaseThreadLock($_self,
                                    $functionName);
}


# NetIQ::AMSDK::NQBaseMO::CompareVersionStrings
#
# Compares two version strings.
#
# Parameters:
#   $versionA - The first version string
#   $versionB - The second version string
#   $numTokensToCompare - Number of tokens to compare in the version strings
#
# Returns:
#   1 if $versionA is later than $versionB
#   0 if $versionA equals $versionB
#   -1 if $versionA is earlier than $versionB
#
sub CompareVersionStrings
{
    my $self         = shift;
    my $versionA     = $_[0];
    my $versionB     = $_[1];
    my $numTokensToCompare = $_[2];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQBaseMO::CompareVersionStrings",
        scalar(@_),
        2,
        3);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQBaseMO::CompareVersionStrings",
        "versionA",
        $versionA,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQBaseMO::CompareVersionStrings",
        "versionB",
        $versionB,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        3,
        "NQBaseMO::CompareVersionStrings",
        "numTokensToCompare",
        $numTokensToCompare,
        "INTEGER",
        0);

    $numTokensToCompare = 4 if ! defined($numTokensToCompare);

    my $_self = $self->{_NQBaseMO};

    return BaseMO_CompareVersionStrings($_self,
                                        $versionA,
                                        $versionB,
                                        $numTokensToCompare);
}


# NetIQ::AMSDK::NQBaseMO::GetDatastreamProperty
#
# Gets the value associated with the specified datastream property.  The type
# of value returned depends upon the property.  The return value is a scalar
# of some sort (integer/double/string), an array or hash reference, or a
# reference to a Value class (one of NQOctetStringValue, NQOIDValue, etc.).
#
# Parameters:
#   $datastreamName - The datastream name
#   $propertyName   - The name of the property whose value is to be returned
#
# Returns:
#   The property value (a scalar, array reference, or hash reference)
#
sub GetDatastreamProperty
{
    my $self           = shift;
    my $datastreamName = $_[0];
    my $propertyName   = $_[1];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQBaseMO::GetDatastreamProperty",
        scalar(@_),
        2);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQBaseMO::GetDatastreamProperty",
        "datastreamName",
        $datastreamName,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQBaseMO::GetDatastreamProperty",
        "propertyName",
        $propertyName,
        "STRING",
        1);

    my $_self = $self->{_NQBaseMO};

    return BaseMO_GetDatastreamProperty($_self,
                                        $datastreamName,
                                        $propertyName);
}


# NetIQ::AMSDK::NQBaseMO::GetKsParameterProperty
#
# Gets the value associated with the specified Knowledge Script property.
# The type of value returned depends upon the property.  The return value
# is a scalar of some sort (integer/double/string), an array or hash
# reference, or a reference to a Value class (e.g., NQOctetStringValue,
# NQOIDValue, NQIPAddressValue, etc.).
#
# Parameters:
#   $ksParameterName - The Knowledge Script parameter name
#   $propertyName    - The name of the property whose value is to be returned
#
# Returns:
#   The property value (a scalar, array reference, or hash reference)
#
sub GetKsParameterProperty
{
    my $self            = shift;
    my $ksParameterName = $_[0];
    my $propertyName    = $_[1];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQBaseMO::GetKsParameterProperty",
        scalar(@_),
        2);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQBaseMO::GetKsParameterProperty",
        "ksParameterName",
        $ksParameterName,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQBaseMO::GetKsParameterProperty",
        "propertyName",
        $propertyName,
        "STRING",
        1);

    my $_self = $self->{_NQBaseMO};

    return BaseMO_GetKsParameterProperty($_self,
                                         $ksParameterName,
                                         $propertyName);
}


# NetIQ::AMSDK::NQBaseMO::GetThresholdProperty
#
# Gets the value associated with a datastream threshold.  The type of value
# returned depends upon the property.  The return value is a scalar of some
# sort (integer/double/string), an array or hash reference, or a reference
# to a Value class (e.g., NQOctetStringValue, NQOIDValue, etc.).
#
# Parameters:
#   $datastreamName - The datastream name
#   $thresholdIndex - The index of the threshold for the datastream
#   $propertyName   - The name of the property whose value is to be returned
#
# Returns:
#   The property value (a scalar, array reference, or hash reference)
#
sub GetThresholdProperty
{
    my $self           = shift;
    my $datastreamName = $_[0];
    my $thresholdIndex = $_[1];
    my $propertyName   = $_[2];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQBaseMO::GetThresholdProperty",
        scalar(@_),
        3);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQBaseMO::GetThresholdProperty",
        "datastreamName",
        $datastreamName,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQBaseMO::GetThresholdProperty",
        "thresholdIndex",
        $thresholdIndex,
        "INTEGER",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        3,
        "NQBaseMO::GetThresholdProperty",
        "propertyName",
        $propertyName,
        "STRING",
        1);

    my $_self = $self->{_NQBaseMO};

    return BaseMO_GetThresholdProperty($_self,
                                       $datastreamName,
                                       $thresholdIndex,
                                       $propertyName);
}


# NetIQ::AMSDK::NQBaseMO::GetEventFlagsProperty
#
# Gets the value associated with an event code property.  The type of value
# returned depends upon the property.  The return value is a scalar of some
# sort (integer/double/string), an array or hash reference, or a reference
# to a Value class (e.g., NQOctetStringValue, NQOIDValue, etc.).
#
# Parameters:
#   $eventCode    - The event code
#   $propertyName - The name of the property whose value is to be returned
#
# Returns:
#   The property value (a scalar, array reference, or hash reference)
#
sub GetEventFlagsProperty
{
    my $self          = shift;
    my $eventCode     = $_[0];
    my $propertyName  = $_[1];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQBaseMO::GetEventFlagsProperty",
        scalar(@_),
        2);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQBaseMO::GetEventFlagsProperty",
        "eventCode",
        $eventCode,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQBaseMO::GetEventFlagsProperty",
        "propertyName",
        $propertyName,
        "STRING",
        1);

    my $_self = $self->{_NQBaseMO};

    return BaseMO_GetEventFlagsProperty($_self,
                                        $eventCode,
                                        $propertyName);
}


# NetIQ::AMSDK::NQBaseMO::Validate
#
# Validates the properties of the Knowledge Script parameters that have been
# passed to the NQBaseMO.  If an invalid parameter property value is detected,
# a string describing the invalid parameter is returned.  If not problems are
# detected, an empty string is returned.
#
# Parameters:
#   None
#
# Returns:
#   An error string, of the empty string if no invalid settings are detected
#
sub Validate
{
    my $self = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQBaseMO::Validate",
        scalar(@_),
        0);

    my $_self = $self->{_NQBaseMO};

    return BaseMO_Validate($_self);
}


# NetIQ::AMSDK::NQBaseMO::MoveToFirstTreeViewObject
#
# Sets the NQBaseMO's internal iterator to point to the first TreeView object
# in the list of objects the job is running against.
#
# Parameters:
#   None
#
# Returns:
#   undef
#
sub MoveToFirstTreeViewObject
{
    my $self = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQBaseMO::MoveToFirstTreeViewObject",
        scalar(@_),
        0);

    my $_self = $self->{_NQBaseMO};

    return BaseMO_MoveToFirstTreeViewObject($_self);
}


# NetIQ::AMSDK::NQBaseMO::MoveToNextTreeViewObject
#
# Sets the NQBaseMO's internal iterator to point to the next TreeView object
# in the list of objects the job is running against.
#
# Parameters:
#   None
#
# Returns:
#   undef
#
sub MoveToNextTreeViewObject
{
    my $self = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQBaseMO::MoveToNextTreeViewObject",
        scalar(@_),
        0);

    my $_self = $self->{_NQBaseMO};

    return BaseMO_MoveToNextTreeViewObject($_self);
}


# NetIQ::AMSDK::NQBaseMO::ValidateResults
#
# Verifies that a TreeViewObjectResults object contains results for all the
# required datastreams, and that the values for the datastreams are of the
# appropriate types.
#
# Parameters:
#   $objectResults - The TreeViewObjectResults object (blessed reference)
#
# Returns:
#   True if the results are valid, false otherwise
#
sub ValidateResults
{
    my $self          = shift;
    my $objectResults = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQBaseMO::ValidateResults",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQBaseMO::ValidateResults",
        "objectResults",
        $objectResults,
        "NetIQ::AMSDK::NQTreeViewObjectResults",
        1);

    my $_self = $self->{_NQBaseMO};
    my $_objectResults = $objectResults->{_NQTreeViewObjectResults};

    return BaseMO_ValidateResults($_self,
                                  $_objectResults);
}


# NetIQ::AMSDK::NQBaseMO::CalculateDeltaBetweenIterations
#
# Calculates the difference between the metric values obtained during the
# previous iteration of this job and the values obtained during the current
# iteration of the job.  This method modifies the results for those metrics
# associated with datastreams that have the _calculateDelta property set to
# true.  As a sanity check, if the value of any of these datastreams is less
# than the value on the previous iteration, a new baseline is established.
#
# Parameters:
#   $objectResults - The TreeViewResults to examine and update
#
# Returns
#   undef
#
sub CalculateDeltaBetweenIterations
{
    my $self          = shift;
    my $objectResults = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQBaseMO::CalculateDeltaBetweenIterations",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQBaseMO::CalculateDeltaBetweenIterations",
        "objectResults",
        $objectResults,
        "NetIQ::AMSDK::NQTreeViewObjectResults",
        1);

    my $_self = $self->{_NQBaseMO};
    my $_objectResults = $objectResults->{_NQTreeViewObjectResults};

    return BaseMO_CalculateDeltaBetweenIterations($_self,
                                                  $_objectResults);
}


# NetIQ::AMSDK::NQBaseMO::CheckIfThresholdsCrossed
#
# Checks to determine whether any datastream thresholds have been crossed.
# For each threshold that is crossed, this method sets the value of the
# datastream's _thresholdCrossed property to true, and also sets the
# _threshold and _eventSeverity properties.  It is the responsibility
# of the Knowledge Script to act upon these values, i.e., to raise a
# threshold crossing event.
#
# Parameters:
#   $objectResults - The TreeViewResults to examine for threshold crossings
#
# Returns:
#   undef
#
sub CheckIfThresholdsCrossed
{
    my $self          = shift;
    my $objectResults = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQBaseMO::CheckIfThresholdsCrossed",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQBaseMO::CheckIfThresholdsCrossed",
        "objectResults",
        $objectResults,
        "NetIQ::AMSDK::NQTreeViewObjectResults",
        1);

    my $_self = $self->{_NQBaseMO};
    my $_objectResults = $objectResults->{_NQTreeViewObjectResults};

    return BaseMO_CheckIfThresholdsCrossed($_self,
                                           $_objectResults);
}


# NetIQ::AMSDK::NQBaseMO::GetCurrentTreeViewObjectDetail
#
# Gets the value of a detail header for the current TreeView object being
# processed.
#
# Parameters:
#   $detailName - The name of the detail header
#
# Returns:
#   The text associated with the named detail header name for this object
#
sub GetCurrentTreeViewObjectDetail
{
    my $self       = shift;
    my $detailName = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQBaseMO::GetCurrentTreeViewObjectDetail",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQBaseMO::GetCurrentTreeViewObjectDetail",
        "detailName",
        $detailName,
        "STRING",
        1);

    my $_self = $self->{_NQBaseMO};

    return BaseMO_GetCurrentTreeViewObjectDetail($_self,
                                                 $detailName);
}


# NetIQ::AMSDK::NQBaseMO::GetCurrentTreeViewObjectName
#
# Gets the name of the TreeView object currently being processed.  The string
# returned might name only the leaf object itself, or might include the full
# path to the leaf object, depending on the setting of the NQBaseMO's _fullpath
# property.
#
# Parameters:
#   None
#
# Returns:
#   The name of the TreeView object currently being processed
#
sub GetCurrentTreeViewObjectName
{
    my $self = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQBaseMO::GetCurrentTreeViewObjectName",
        scalar(@_),
        0);

    my $_self = $self->{_NQBaseMO};

    return BaseMO_GetCurrentTreeViewObjectName($_self);
}


# NetIQ::AMSDK::NQBaseMO::GetCurrentTreeViewObjectLeafName
#
# Gets the leaf name of the TreeView object currently being processed.
# The string returned names only the leaf object itself; it does not
# include the full path to the object.
#
# Parameters:
#   None
#
# Returns:
#   The leaf name of the TreeView object currently being processed
#
sub GetCurrentTreeViewObjectLeafName
{
    my $self = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQBaseMO::GetCurrentTreeViewObjectLeafName",
        scalar(@_),
        0);

    my $_self = $self->{_NQBaseMO};

    return BaseMO_GetCurrentTreeViewObjectLeafName($_self);
}


# NetIQ::AMSDK::NQBaseMO::GetCurrentObjectTypeIndex
#
# Gets the index, in the NQBaseMO's list of object types, of the type of
# TreeView object currently being processed.
#
# Parameters:
#   None
#
# Returns:
#   The (zero-based) index of the current TreeView object
#
sub GetCurrentObjectTypeIndex
{
    my $self = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQBaseMO::GetCurrentObjectTypeIndex",
        scalar(@_),
        0);

    my $_self = $self->{_NQBaseMO};

    return BaseMO_GetCurrentObjectTypeIndex($_self);
}


# NetIQ::AMSDK::NQBaseMO::GetCurrentObjectTypeAsString
#
# Gets the name of the object type currently being processed.
#
# Parameters:
#   None
#
# Returns:
#   The name of the object type being processed
#
sub GetCurrentObjectTypeAsString
{
    my $self = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQBaseMO::GetCurrentObjectTypeAsString",
        scalar(@_),
        0);

    my $_self = $self->{_NQBaseMO};

    return BaseMO_GetCurrentObjectTypeAsString($_self);
}


# NetIQ::AMSDK::NQBaseMO::GetCurrentObjectInstanceIndex
#
# Gets the index, in the NQBaseMO's list of all objects to be processed, of
# the object currently being processed.
#
# Parameters:
#   None
#
# Returns:
#   The (zero-based) index of the current object
#
sub GetCurrentObjectInstanceIndex
{
    my $self = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQBaseMO::GetCurrentObjectInstanceIndex",
        scalar(@_),
        0);

    my $_self = $self->{_NQBaseMO};

    return BaseMO_GetCurrentObjectInstanceIndex($_self);
}


# NetIQ::AMSDK::GetTreeViewObjectDetail
#
# Gets the value of a detail header for the specified TreeView object.
#
# Parameters:
#   $objectTypeIndex     - The index of the object type in the NQBaseMO's list
#   $objectInstanceIndex - The index of the object instance
#   $detailName          - The name of the detail header
#
# Returns:
#   The text associated with the named detail header name for this object
#
sub GetTreeViewObjectDetail
{
    my $self                = shift;
    my $objectTypeIndex     = $_[0];
    my $objectInstanceIndex = $_[1];
    my $detailName          = $_[2];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQBaseMO::GetTreeViewObjectDetail",
        scalar(@_),
        3);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQBaseMO::GetTreeViewObjectDetail",
        "objectTypeIndex",
        $objectTypeIndex,
        "INTEGER",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQBaseMO::GetTreeViewObjectDetail",
        "objectInstanceIndex",
        $objectInstanceIndex,
        "INTEGER",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        3,
        "NQBaseMO::GetTreeViewObjectDetail",
        "detailName",
        $detailName,
        "STRING",
        1);

    my $_self = $self->{_NQBaseMO};

    return BaseMO_GetTreeViewObjectDetail($_self,
                                          $objectTypeIndex,
                                          $objectInstanceIndex,
                                          $detailName);
}


# NetIQ::AMSDK::NQBaseMO::GetMessageTemplate
#
# Gets the message template string associated with the specified symbolic
# message identifier.
#
# Parameters:
#   $messageID - The symbolic message identifier
#
# Returns:
#   The message template string
#
sub GetMessageTemplate
{
    my $self              = shift;
    my $messageID = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQBaseMO::GetMessageTemplate",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQBaseMO::GetMessageTemplate",
        "messageID",
        $messageID,
        "STRING",
        1);

    my $_self = $self->{_NQBaseMO};

    return BaseMO_GetMessageTemplate($_self,
                                     $messageID);
}


# NetIQ::AMSDK::NQBaseMO::SetPrincipalMO
#
# Sets a pointer to the principal MO
#
# Parameters:
#   $principalMO - A pointer to the principal MO
#
# Returns:
#   undef
#
sub SetPrincipalMO
{
    my $self        = shift;
    my $principalMO = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQBaseMO::SetPrincipalMO",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQBaseMO::SetPrincipalMO",
        "principalMO",
        $principalMO,
        "ANYTHING",
        1);

    my $_self = $self->{_NQBaseMO};
    my $_principalMO = $principalMO->{_NQBaseMO};

    return BaseMO_SetPrincipalMO($_self,
                                 $_principalMO);
}


################################################################################
#
# Package NetIQ::AMSDK::NQExtWrapper
#
################################################################################
package NetIQ::AMSDK::NQExtWrapper;


# NetIQ::AMSDK::NQExtWrapper::AbortScript
#
# Raises an event, and aborts the Knowledge Script.  If $raiseError is true,
# the current iteration of the script will be the last, and the raised event
# will be marked as an error event.  The event detail message and the event
# severity are specified with $abortMessage and $severity.
#
# Parameters:
#   $treeViewObject - The name of the TreeView object being processed
#   $abortMessage   - The event detail message
#   $severity       - The event severity
#   $raiseError     - If true, the event is triggered as an error event
#
# Returns:
#   undef
#
sub AbortScript
{
    my $self = shift;
    my $treeViewObject = $_[0];
    my $abortMessage   = $_[1];
    my $severity       = $_[2];
    my $raiseError     = $_[3];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQExtWrapper::AbortScript",
        scalar(@_),
        4);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQExtWrapper::AbortScript",
        "treeViewObject",
        $treeViewObject,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQExtWrapper::AbortScript",
        "abortMessage",
        $abortMessage,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        3,
        "NQExtWrapper::AbortScript",
        "severity",
        $severity,
        "INTEGER",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        4,
        "NQExtWrapper::AbortScript",
        "raiseError",
        $raiseError,
        "SCALAR",
        1);

    my $_self = $self->{_NQExtWrapper};

    return ExtWrapper_AbortScript($_self,
                                  $treeViewObject,
                                  $abortMessage,
                                  $severity,
                                  $raiseError);
}


# NetIQ::AMSDK::NQExtWrapper::AbortScriptEx
#
# Raises an event, and aborts the Knowledge Script.  If $raiseError is true,
# the current iteration of the script will be the last, and the raised event
# will be marked as an error event.  The event detail message and the event
# severity are specified with $abortMessage and $severity.
#
# Parameters:
#   $kbID           - A KB element identifier
#   $metadataXML    - Reserved for future use
#   $treeViewObject - The name of the TreeView object being processed
#   $abortMessage   - The event detail message
#   $severity       - The event severity
#   $raiseError     - If true, the event is triggered as an error event
#
# Returns:
#   undef
#
sub AbortScriptEx
{
    my $self = shift;
    my $kbID           = $_[0];
    my $metadataXML    = $_[1];
    my $treeViewObject = $_[2];
    my $abortMessage   = $_[3];
    my $severity       = $_[4];
    my $raiseError     = $_[5];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQExtWrapper::AbortScriptEx",
        scalar(@_),
        6);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQExtWrapper::AbortScriptEx",
        "kbID",
        $kbID,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQExtWrapper::AbortScriptEx",
        "metadataXML",
        $metadataXML,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        3,
        "NQExtWrapper::AbortScriptEx",
        "treeViewObject",
        $treeViewObject,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        4,
        "NQExtWrapper::AbortScriptEx",
        "abortMessage",
        $abortMessage,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        5,
        "NQExtWrapper::AbortScriptEx",
        "severity",
        $severity,
        "INTEGER",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        6,
        "NQExtWrapper::AbortScriptEx",
        "raiseError",
        $raiseError,
        "SCALAR",
        1);

    my $_self = $self->{_NQExtWrapper};

    return ExtWrapper_AbortScriptEx($_self,
                                    $kbID,
                                    $metadataXML,
                                    $treeViewObject,
                                    $abortMessage,
                                    $severity,
                                    $raiseError);
}


# NetIQ::AMSDK::NQExtWrapper::CreateData
#
# Creates a data point associated with the specified datastream.
#
# Parameters:
#   $datastreamID       - The datastream identifier
#   $legend             - The datastream legend
#   $dynamicLegend      - The dynamic legend
#   $treeViewObject     - The TreeView object name
#   $value              - The datastream value
#   $dataDetails        - The datastream details
#   $areDetailsInFile   - If true, $dataDetails is a filename
#   $dynamicTableSchema - The dynamic table schema
#   $deleteDetailsFile  - If true, delete the $dataDetails file after reading
#
# Returns:
#   undef
#
sub CreateData
{
    my $self               = shift;
    my $datastreamID       = $_[0];
    my $legend             = $_[1];
    my $dynamicLegend      = $_[2];
    my $treeViewObject     = $_[3];
    my $value              = $_[4];
    my $dataDetails        = $_[5];
    my $areDetailsInFile   = $_[6];
    my $dynamicTableSchema = $_[7];
    my $logLimitInDays     = $_[8];
    my $deleteDetailsFile  = $_[9];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQExtWrapper::CreateData",
        scalar(@_),
        7,
        10);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQExtWrapper::CreateData",
        "datastreamID",
        $datastreamID,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQExtWrapper::CreateData",
        "legend",
        $legend,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        3,
        "NQExtWrapper::CreateData",
        "dynamicLegend",
        $dynamicLegend,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        4,
        "NQExtWrapper::CreateData",
        "treeViewObject",
        $treeViewObject,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        5,
        "NQExtWrapper::CreateData",
        "value",
        $value,
        "FLOAT",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        6,
        "NQExtWrapper::CreateData",
        "dataDetails",
        $dataDetails,
        "SCALAR",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        7,
        "NQExtWrapper::CreateData",
        "areDetailsInFile",
        $areDetailsInFile,
        "SCALAR",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        8,
        "NQExtWrapper::CreateData",
        "dynamicTableSchema",
        $dynamicTableSchema,
        "STRING",
        0);

    NetIQ::AMSDK::Util::ValidateParameter(
        9,
        "NQExtWrapper::CreateData",
        "logLimitInDays",
        $logLimitInDays,
        "INTEGER",
        0);

    NetIQ::AMSDK::Util::ValidateParameter(
        10,
        "NQExtWrapper::CreateData",
        "deleteDetailsFile",
        $deleteDetailsFile,
        "SCALAR",
        0);

    my $_self = $self->{_NQExtWrapper};

    $dynamicTableSchema = "" if ! defined($dynamicTableSchema);
    $logLimitInDays     = -1 if ! defined($logLimitInDays);
    $deleteDetailsFile  =  1 if ! defined($deleteDetailsFile);

    return ExtWrapper_CreateData($_self,
                                 $datastreamID,
                                 $legend,
                                 $dynamicLegend,
                                 $treeViewObject,
                                 $value,
                                 $dataDetails,
                                 $areDetailsInFile,
                                 $dynamicTableSchema,
                                 $logLimitInDays,
                                 $deleteDetailsFile);
}


# NetIQ::AMSDK::NQExtWrapper::CreateDataEx
#
# Creates a data point associated with the specified datastream.
#
# Parameters:
#   $kbID               - A KB element identifier
#   $metadataXML        - Reserved for future use
#   $datastreamID       - The datastream identifier
#   $legend             - The datastream legend
#   $dynamicLegend      - The dynamic legend
#   $treeViewObject     - The TreeView object name
#   $value              - The datastream value
#   $dataDetails        - The datastream details
#   $areDetailsInFile   - If true, $dataDetails is a filename
#   $dynamicTableSchema - The dynamic table schema
#   $deleteDetailsFile  - If true, delete the $dataDetails file after reading
#
# Returns:
#   undef
#
sub CreateDataEx
{
    my $self               = shift;
    my $kbID               = $_[0];
    my $metadataXML        = $_[1];
    my $datastreamID       = $_[2];
    my $legend             = $_[3];
    my $dynamicLegend      = $_[4];
    my $treeViewObject     = $_[5];
    my $value              = $_[6];
    my $dataDetails        = $_[7];
    my $areDetailsInFile   = $_[8];
    my $dynamicTableSchema = $_[9];
    my $logLimitInDays     = $_[10];
    my $deleteDetailsFile  = $_[11];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQExtWrapper::CreateDataEx",
        scalar(@_),
        9,
        12);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQExtWrapper::CreateDataEx",
        "kbID",
        $kbID,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQExtWrapper::CreateDataEx",
        "metadataXML",
        $metadataXML,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        3,
        "NQExtWrapper::CreateDataEx",
        "datastreamID",
        $datastreamID,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        4,
        "NQExtWrapper::CreateDataEx",
        "legend",
        $legend,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        5,
        "NQExtWrapper::CreateDataEx",
        "dynamicLegend",
        $dynamicLegend,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        6,
        "NQExtWrapper::CreateDataEx",
        "treeViewObject",
        $treeViewObject,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        7,
        "NQExtWrapper::CreateDataEx",
        "value",
        $value,
        "FLOAT",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        8,
        "NQExtWrapper::CreateDataEx",
        "dataDetails",
        $dataDetails,
        "SCALAR",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        9,
        "NQExtWrapper::CreateDataEx",
        "areDetailsInFile",
        $areDetailsInFile,
        "SCALAR",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        10,
        "NQExtWrapper::CreateDataEx",
        "dynamicTableSchema",
        $dynamicTableSchema,
        "STRING",
        0);

    NetIQ::AMSDK::Util::ValidateParameter(
        11,
        "NQExtWrapper::CreateDataEx",
        "logLimitInDays",
        $logLimitInDays,
        "INTEGER",
        0);

    NetIQ::AMSDK::Util::ValidateParameter(
        12,
        "NQExtWrapper::CreateDataEx",
        "deleteDetailsFile",
        $deleteDetailsFile,
        "SCALAR",
        0);

    my $_self = $self->{_NQExtWrapper};

    $dynamicTableSchema = "" if ! defined($dynamicTableSchema);
    $logLimitInDays     = -1 if ! defined($logLimitInDays);
    $deleteDetailsFile  =  1 if ! defined($deleteDetailsFile);

    return ExtWrapper_CreateDataEx($_self,
                                   $kbID,
                                   $metadataXML,
                                   $datastreamID,
                                   $legend,
                                   $dynamicLegend,
                                   $treeViewObject,
                                   $value,
                                   $dataDetails,
                                   $areDetailsInFile,
                                   $dynamicTableSchema,
                                   $logLimitInDays,
                                   $deleteDetailsFile);
}


# NetIQ::AMSDK::NQExtWrapper::CreateEvent
#
# Creates an event.
#
# Parameters:
#   $severity           - The event severity
#   $shortMessage       - The short message for the event
#   $actionName         - The action associated with this event
#   $treeViewObject     - The TreeView object associated with the event
#   $value              - The event value
#   $eventDetails       - The event details
#   $eventSource        - The event source
#   $eventID            - The event identifier
#   $areDetailsInFile   - If true, $dataDetails is a filename
#   $deleteDetailsFile  - If true, delete the $dataDetails file after reading
#
# Returns:
#   undef
#
sub CreateEvent
{
    my $self              = shift;
    my $severity          = $_[0];
    my $shortMessage      = $_[1];
    my $actionName        = $_[2];
    my $treeViewObject    = $_[3];
    my $value             = $_[4];
    my $eventDetails      = $_[5];
    my $eventSource       = $_[6];
    my $eventID           = $_[7];
    my $areDetailsInFile  = $_[8];
    my $deleteDetailsFile = $_[9];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQExtWrapper::CreateEvent",
        scalar(@_),
        7,
        10);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQExtWrapper::CreateEvent",
        "severity",
        $severity,
        "INTEGER",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQExtWrapper::CreateEvent",
        "shortMessage",
        $shortMessage,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        3,
        "NQExtWrapper::CreateEvent",
        "actionName",
        $actionName,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        4,
        "NQExtWrapper::CreateEvent",
        "treeViewObject",
        $treeViewObject,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        5,
        "NQExtWrapper::CreateEvent",
        "value",
        $value,
        "FLOAT",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        6,
        "NQExtWrapper::CreateEvent",
        "eventDetails",
        $eventDetails,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        7,
        "NQExtWrapper::CreateEvent",
        "eventSource",
        $eventSource,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        8,
        "NQExtWrapper::CreateEvent",
        "eventID",
        $eventID,
        "INTEGER",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        9,
        "NQExtWrapper::CreateEvent",
        "areDetailsInFile",
        $areDetailsInFile,
        "INTEGER",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        10,
        "NQExtWrapper::CreateEvent",
        "deleteDetailsFile",
        $deleteDetailsFile,
        "SCALAR",
        1);

    my $_self = $self->{_NQExtWrapper};

    return ExtWrapper_CreateEvent($_self,
                                  $severity,
                                  $shortMessage,
                                  $actionName,
                                  $treeViewObject,
                                  $value,
                                  $eventDetails,
                                  $eventSource,
                                  $eventID,
                                  $areDetailsInFile,
                                  $deleteDetailsFile);
}


# NetIQ::AMSDK::NQExtWrapper::CreateEventEx
#
# Creates an event.
#
# Parameters:
#   $kbID               - A KB element identifier
#   $metadataXML        - Reserved for future use
#   $severity           - The event severity
#   $shortMessage       - The short message for the event
#   $actionName         - The action associated with this event
#   $treeViewObject     - The TreeView object associated with the event
#   $value              - The event value
#   $eventDetails       - The event details
#   $eventSource        - The event source
#   $eventID            - The event identifier
#   $areDetailsInFile   - If true, $dataDetails is a filename
#   $deleteDetailsFile  - If true, delete the $dataDetails file after reading
#
# Returns:
#   undef
#
sub CreateEventEx
{
    my $self              = shift;
    my $kbID              = $_[0];
    my $metadataXML       = $_[1];
    my $severity          = $_[2];
    my $shortMessage      = $_[3];
    my $actionName        = $_[4];
    my $treeViewObject    = $_[5];
    my $value             = $_[6];
    my $eventDetails      = $_[7];
    my $eventSource       = $_[8];
    my $eventID           = $_[9];
    my $areDetailsInFile  = $_[10];
    my $deleteDetailsFile = $_[11];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQExtWrapper::CreateEventEx",
        scalar(@_),
        9,
        12);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQExtWrapper::CreateEventEx",
        "kbID",
        $kbID,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQExtWrapper::CreateEventEx",
        "metadataXML",
        $metadataXML,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        3,
        "NQExtWrapper::CreateEventEx",
        "severity",
        $severity,
        "INTEGER",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        4,
        "NQExtWrapper::CreateEventEx",
        "shortMessage",
        $shortMessage,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        5,
        "NQExtWrapper::CreateEventEx",
        "actionName",
        $actionName,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        6,
        "NQExtWrapper::CreateEventEx",
        "treeViewObject",
        $treeViewObject,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        7,
        "NQExtWrapper::CreateEventEx",
        "value",
        $value,
        "FLOAT",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        8,
        "NQExtWrapper::CreateEventEx",
        "eventDetails",
        $eventDetails,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        9,
        "NQExtWrapper::CreateEventEx",
        "eventSource",
        $eventSource,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        10,
        "NQExtWrapper::CreateEventEx",
        "eventID",
        $eventID,
        "INTEGER",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        11,
        "NQExtWrapper::CreateEventEx",
        "areDetailsInFile",
        $areDetailsInFile,
        "INTEGER",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        12,
        "NQExtWrapper::CreateEventEx",
        "deleteDetailsFile",
        $deleteDetailsFile,
        "SCALAR",
        1);

    my $_self = $self->{_NQExtWrapper};

    return ExtWrapper_CreateEventEx($_self,
                                    $kbID,
                                    $metadataXML,
                                    $severity,
                                    $shortMessage,
                                    $actionName,
                                    $treeViewObject,
                                    $value,
                                    $eventDetails,
                                    $eventSource,
                                    $eventID,
                                    $areDetailsInFile,
                                    $deleteDetailsFile);
}


# NetIQ::AMSDK::NQExtWrapper::ExportData
#
# Exports data associated with a specified key.  If data already exists for
# the key, it is overwritten.  The key and value must both be strings.
# (Numeric data will be converted to its ASCII string representation.)
#
# Parameters:
#   $exportKey   - The key with which to associated the data
#   $exportValue - The string value associated with the key
#
# Returns:
#   undef
#
sub ExportData
{
    my $self        = shift;
    my $exportKey   = $_[0];
    my $exportValue = $_[1];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQExtWrapper::ExportData",
        scalar(@_),
        2);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQExtWrapper::ExportData",
        "exportKey",
        $exportKey,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQExtWrapper::ExportData",
        "exportValue",
        $exportValue,
        "SCALAR",
        1);

    my $_self = $self->{_NQExtWrapper};

    return ExtWrapper_ExportData($_self,
                                 $exportKey,
                                 $exportValue);
}


# NetIQ::AMSDK::NQExtWrapper::ExportHugeData
#
# Exports a large chunk of data associated with a specified key.  If data
# already exists for the key, it is overwritten.  The key and value must
# both be strings.  (Numeric data will be converted to its ASCII string
# representation.)
#
# Parameters:
#   $exportKey   - The key with which to associated the data
#   $exportValue - The string value associated with the key
#
# Returns:
#   undef
#
sub ExportHugeData
{
    my $self        = shift;
    my $exportKey   = $_[0];
    my $exportValue = $_[1];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQExtWrapper::ExportHugeData",
        scalar(@_),
        2);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQExtWrapper::ExportHugeData",
        "exportKey",
        $exportKey,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQExtWrapper::ExportHugeData",
        "exportValue",
        $exportValue,
        "SCALAR",
        1);

    my $_self = $self->{_NQExtWrapper};

    return ExtWrapper_ExportHugeData($_self,
                                     $exportKey,
                                     $exportValue);
}


# NetIQ::AMSDK::NQExtWrapper::ImportData
#
# Imports data associated with a specified key.  The data returned is a
# binary string, which may contain null bytes.
#
# Parameters:
#   $importKey - The key with which the data is associated
#
# Returns:
#   The data associated with the key
#
sub ImportData
{
    my $self      = shift;
    my $importKey = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQExtWrapper::ImportData",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQExtWrapper::ImportData",
        "importKey",
        $importKey,
        "STRING",
        1);

    my $_self = $self->{_NQExtWrapper};

    return ExtWrapper_ImportData($_self,
                                 $importKey);
}


# NetIQ::AMSDK::NQExtWrapper::ImportHugeData
#
# Imports a large chunk of data associated with a specified key.  The data
# returned is a binary string, which may contain null bytes.
#
# Parameters:
#   $importKey - The key with which the data is associated
#
# Returns:
#   The data associated with the key
#
sub ImportHugeData
{
    my $self      = shift;
    my $importKey = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQExtWrapper::ImportHugeData",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQExtWrapper::ImportHugeData",
        "importKey",
        $importKey,
        "STRING",
        1);

    my $_self = $self->{_NQExtWrapper};

    return ExtWrapper_ImportHugeData($_self,
                                     $importKey);
}


# NetIQ::AMSDK::NQExtWrapper:GetAgentVersion
#
# Gets the agent version of the machine on which the job is running.
#
# Parameters:
#   None
#
# Returns:
#   The agent version
#
sub GetAgentVersion
{
    my $self = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQExtWrapper::GetAgentVersion",
        scalar(@_),
        0);

    my $_self = $self->{_NQExtWrapper};

    return ExtWrapper_GetAgentVersion($_self);
}


# NetIQ::AMSDK::NQExtWrapper:GetJobID
#
# Gets the unique integer ID that identifies this job.
#
# Parameters:
#   None
#
# Returns:
#   The unique job id, which remains constant for each iteration of the job
#
sub GetJobID
{
    my $self = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQExtWrapper::GetJobID",
        scalar(@_),
        0);

    my $_self = $self->{_NQExtWrapper};

    return ExtWrapper_GetJobID($_self);
}


# NetIQ::AMSDK::NQExtWrapper:GetMachineName
#
# Gets the name of the machine on which the job is running, as it is known
# by AppManager.  Note that this might be a simple hostname, a fully
# qualified domain name, or an IP address.
#
# Parameters:
#   None
#
# Returns:
#   The name of the machine, as it is known by AppManager
#
sub GetMachineName
{
    my $self = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQExtWrapper::GetMachineName",
        scalar(@_),
        0);

    my $_self = $self->{_NQExtWrapper};

    return ExtWrapper_GetMachineName($_self);
}


# NetIQ::AMSDK::NQExtWrapper::GetScriptInterval
#
# Gets the script interval.  This is the number of seconds between successive
# iterations of the job.
#
# Parameters:
#   None
#
# Returns:
#   The number of seconds in the script interval
#
sub GetScriptInterval
{
    my $self = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQExtWrapper::GetScriptInterval",
        scalar(@_),
        0);

    my $_self = $self->{_NQExtWrapper};

    return ExtWrapper_GetScriptInterval($_self);
}


# NetIQ::AMSDK::NQExtWrapper::GetSecurityContext
#
# Gets the security context.
#
# Parameters:
#   $label    - The label that identifies the context
#   $sublabel - The sublabel that identifies the context
#
# Returns:
#   An array containing the three values associated with the label/sublabel
#
sub GetSecurityContext
{
    my $self        = shift;
    my $label       = $_[0];
    my $sublabel    = $_[1];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQExtWrapper::GetSecurityContext",
        scalar(@_),
        2);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQExtWrapper::GetSecurityContext",
        "label",
        $label,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQExtWrapper::GetSecurityContext",
        "sublabel",
        $sublabel,
        "STRING",
        1);

    my $_self = $self->{_NQExtWrapper};

    my $arrayRef = ExtWrapper_GetSecurityContext($_self,
                                                 $label,
                                                 $sublabel);
    return defined($arrayRef) ? @$arrayRef : ();
}


# NetIQ::AMSDK::NQExtWrapper::GetTempFileName
#
# Gets the name of a temporary file that can be written to by the Knowledge
# Script.  It is the responsibility of the Knowledge Script to ensure that
# the file is deleted when no longer needed.
#
# Parameters:
#   $tempFilePath   - The full path to the directory to create the file in
#   $fileNamePrefix - The prefix to use in generating the filename
#   $uniqueID       - A unique (to path/prefix) non-negative integer
#
# Returns:
#   The full pathname of a temporary file
#
sub GetTempFileName
{
    my $self           = shift;
    my $tempFilePath   = $_[0];
    my $fileNamePrefix = $_[1];
    my $uniqueID       = $_[2];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQExtWrapper::GetTempFileName",
        scalar(@_),
        3);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQExtWrapper::GetTempFileName",
        "tempFilePath",
        $tempFilePath,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQExtWrapper::GetTempFileName",
        "fileNamePrefix",
        $fileNamePrefix,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        3,
        "NQExtWrapper::GetTempFileName",
        "uniqueID",
        $uniqueID,
        "INTEGER",
        1);

    my $_self = $self->{_NQExtWrapper};

    return ExtWrapper_GetTempFileName($_self,
                                      $tempFilePath,
                                      $fileNamePrefix,
                                      $uniqueID);
}


# NetIQ::AMSDK::NQExtWrapper::GetIterationCount
#
# Gets the current iteration count.  The iteration count is one the first
# time the job executes, and is incremented on each subsequent iteration.
#
# Parameters:
#   None
#
# Returns:
#   The current iteration count
#
sub GetIterationCount
{
    my $self = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQExtWrapper::GetIterationCount",
        scalar(@_),
        0);

    my $_self = $self->{_NQExtWrapper};

    return ExtWrapper_GetIterationCount($_self);
}


# NetIQ::AMSDK::NQExtWrapper::PerformCommand
#
# Performs a system command and returns the output written to stdout
# (and possibly stderr)
#
# Parameters:
#   $commandAndArgs - The command and any arguments
#   $includeStderr - Include output from stderr?
#   $writeResultsToFile - Write results to file?
#   $encryptInLogFile - Encrypt the command in the log file?
#   $workingDirectory - Directory from which to run the command
#   $ref_envVariables - A reference to a list of environment variables,
#                       which are strings of the form NAME=VALUE
#
# Returns:
#   The output produced by the command, or the name of a file 
#   containing the output.
#
sub PerformCommand
{
    my $self               = shift;
    my $commandAndArgs     = $_[0];
    my $includeStderr      = $_[1];
    my $writeResultsToFile = $_[2];
    my $encryptInLogFile   = $_[3];
    my $workingDirectory   = $_[4];
    my $ref_envVariables   = $_[5];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQExtWrapper::PerformCommand",
        scalar(@_),
        1,
        6);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQExtWrapper::PerformCommand",
        "commandAndArgs",
        $commandAndArgs,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQExtWrapper::PerformCommand",
        "includeStderr",
        $includeStderr,
        "INTEGER",
        0);

    NetIQ::AMSDK::Util::ValidateParameter(
        3,
        "NQExtWrapper::PerformCommand",
        "writeResultsToFile",
        $writeResultsToFile,
        "INTEGER",
        0);

    NetIQ::AMSDK::Util::ValidateParameter(
        4,
        "NQExtWrapper::PerformCommand",
        "encryptInLogFile",
        $encryptInLogFile,
        "INTEGER",
        0);

    NetIQ::AMSDK::Util::ValidateParameter(
        5,
        "NQExtWrapper::PerformCommand",
        "workingDirectory",
        $workingDirectory,
        "STRING",
        0);

    NetIQ::AMSDK::Util::ValidateParameter(
        6,
        "NQExtWrapper::PerformCommand",
        "ref_envVariables",
        $ref_envVariables,
        "ARRAY",
        0);

    $includeStderr      = 0 if ! defined($includeStderr);
    $writeResultsToFile = 0 if ! defined($writeResultsToFile);
    $encryptInLogFile   = 0 if ! defined($encryptInLogFile);
    $workingDirectory   = "." if ! defined($workingDirectory);

    my @emptyList = ();

    $ref_envVariables = \@emptyList if ! defined($ref_envVariables);

    my $_self = $self->{_NQExtWrapper};

    return ExtWrapper_PerformCommand($_self,
                                     $commandAndArgs,
                                     $includeStderr,
                                     $writeResultsToFile,
                                     $encryptInLogFile,
                                     $workingDirectory,
                                     $ref_envVariables);
}


# NetIQ::AMSDK::NQExtWrapper::StartBackgroundProcess
#
# Starts a background process
#
# Parameters:
#   $executableName - The absolute file name of the executable
#   $parameters - Parameters passed to the executable
#   $encryptInLogFile - Encrypt the command in the log file?
#   $workingDirectory - Directory in which to run the process
#   $ref_envVariables - A reference to a list of environment variables,
#                       which are strings of the form NAME=VALUE
#
# Returns:
#   undef
#
sub StartBackgroundProcess
{
    my $self               = shift;
    my $executableName     = $_[0];
    my $parameters         = $_[1];
    my $encryptInLogFile   = $_[2];
    my $workingDirectory   = $_[3];
    my $ref_envVariables   = $_[4];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQExtWrapper::StartBackgroundProcess",
        scalar(@_),
        1,
        5);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQExtWrapper::StartBackgroundProcess",
        "executableName",
        $executableName,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQExtWrapper::StartBackgroundProcess",
        "parameters",
        $parameters,
        "STRING",
        0);

    NetIQ::AMSDK::Util::ValidateParameter(
        3,
        "NQExtWrapper::StartBackgroundProcess",
        "encryptInLogFile",
        $encryptInLogFile,
        "INTEGER",
        0);

    NetIQ::AMSDK::Util::ValidateParameter(
        4,
        "NQExtWrapper::StartBackgroundProcess",
        "workingDirectory",
        $workingDirectory,
        "STRING",
        0);

    NetIQ::AMSDK::Util::ValidateParameter(
        5,
        "NQExtWrapper::StartBackgroundProcess",
        "ref_envVariables",
        $ref_envVariables,
        "ARRAY",
        0);

    $parameters         = "" if ! defined($parameters);
    $encryptInLogFile   = 0 if ! defined($encryptInLogFile);
    $workingDirectory   = "." if ! defined($workingDirectory);

    my $_self = $self->{_NQExtWrapper};

    return ExtWrapper_StartBackgroundProcess($_self,
                                             $executableName,
                                             $parameters,
                                             $encryptInLogFile,
                                             $workingDirectory,
                                             $ref_envVariables);
}


# NetIQ::AMSDK::NQExtWrapper::Trace
#
# Writes a message to the trace file.
#
# Parameters:
#   $trace - The text to write to the trace file
#
# Returns:
#   undef
#
sub Trace
{
    my $self  = shift;
    my $trace = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQExtWrapper::Trace",
        scalar(@_),
        1);

    my $_self = $self->{_NQExtWrapper};

    return ExtWrapper_Trace($_self, $trace);
}


################################################################################
#
# Package NetIQ::AMSDK::NQAMEnvironment
#
################################################################################
package NetIQ::AMSDK::NQAMEnvironment;


# NetIQ::AMSDK::NQAMEnvironment::SetLogFile
#
# Sets the file to write log and trace messages to.
#
# Parameters:
#   $logFileName - The pathname of the log file
#
# Returns:
#   undef
#
sub SetLogFile
{
    my $self        = shift;
    my $logFileName = $_[0];

    if (! $self->{_TestMode}) {
        die NetIQ::AMSDK::Exception->new("AssertionFailed",
            "NQAMEnvironment::SetLogFile can only be used in test mode");
    }

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQAMEnvironment::SetLogFile",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQAMEnvironment::SetLogFile",
        "logFileName",
        $logFileName,
        "STRING",
        1);

    my($dir, $file) = $logFileName =~ m!^(.*)[/\\](.*)$!;

    if (! $dir || ! $file) {
        $dir  = ".";
        $file = $logFileName;
    }

    my $_self = $self->{_NQAMEnvironment};

    return AMEnvironment_SetLogFile($_self,
                                    $dir,
                                    $file);
}


# NetIQ::AMSDK::NQAMEnvironment::SetAgentVersion
#
# Sets the agent version.
#
# Parameters:
#   $agentVersion - The agent version
#
# Returns:
#   undef
#
sub SetAgentVersion
{
    my $self         = shift;
    my $agentVersion = $_[0];

    if (! $self->{_TestMode}) {
        die NetIQ::AMSDK::Exception->new("AssertionFailed",
            "NQAMEnvironment::SetAgentVersion can only be used in test mode");
    }

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQAMEnvironment::SetAgentVersion",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQAMEnvironment::SetAgentVersion",
        "agentVersion",
        $agentVersion,
        "STRING",
        1);

    my $_self = $self->{_NQAMEnvironment};

    return AMEnvironment_SetAgentVersion($_self,
                                         $agentVersion);
}


# NetIQ::AMSDK::NQAMEnvironment::GetAgentVersion
#
# Gets the agent version.
#
# Parameters:
#   None
#
# Returns:
#   undef
#
sub GetAgentVersion
{
    my $self = shift;

    if (! $self->{_TestMode}) {
        die NetIQ::AMSDK::Exception->new("AssertionFailed",
            "NQAMEnvironment::GetAgentVersion can only be used in test mode");
    }

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQAMEnvironment::GetAgentVersion",
        scalar(@_),
        0);

    my $_self = $self->{_NQAMEnvironment};

    return AMEnvironment_GetAgentVersion($_self);
}


# NetIQ::AMSDK::NQAMEnvironment::SetJobID
#
# Sets the unique job identifier (an integer).
#
# Parameters:
#   $jobID - The job id
#
# Returns:
#   undef
#
sub SetJobID
{
    my $self  = shift;
    my $jobID = $_[0];

    if (! $self->{_TestMode}) {
        die NetIQ::AMSDK::Exception->new("AssertionFailed",
            "NQAMEnvironment::SetJobID can only be used in test mode");
    }

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQAMEnvironment::SetJobID",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQAMEnvironment::SetJobID",
        "jobID",
        $jobID,
        "INTEGER",
        1);

    my $_self = $self->{_NQAMEnvironment};

    return AMEnvironment_SetJobID($_self,
                                  $jobID);
}


# NetIQ::AMSDK::NQAMEnvironment::GetJobID
#
# Gets the unique job identifier (an integer).
#
# Parameters:
#   None
#
# Returns:
#   undef
#
sub GetJobID
{
    my $self = shift;

    if (! $self->{_TestMode}) {
        die NetIQ::AMSDK::Exception->new("AssertionFailed",
            "NQAMEnvironment::GetJobID can only be used in test mode");
    }

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQAMEnvironment::GetJobID",
        scalar(@_),
        0);

    my $_self = $self->{_NQAMEnvironment};

    return AMEnvironment_GetJobID($_self);
}


# NetIQ::AMSDK::NQAMEnvironment::SetMachineName
#
# Sets the machine name.
#
# Parameters:
#   $machName - The machine name
#
# Returns:
#   undef
#
sub SetMachineName
{
    my $self     = shift;
    my $machName = $_[0];

    if (! $self->{_TestMode}) {
        die NetIQ::AMSDK::Exception->new("AssertionFailed",
            "NQAMEnvironment::SetMachineName can only be used in test mode");
    }

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQAMEnvironment::SetMachineName",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQAMEnvironment::SetMachineName",
        "machName",
        $machName,
        "STRING",
        1);

    my $_self = $self->{_NQAMEnvironment};

    return AMEnvironment_SetMachineName($_self,
                                     $machName);
}


# NetIQ::AMSDK::NQAMEnvironment::GetMachineName
#
# Gets the machine name.
#
# Parameters:
#   None
#
# Returns:
#   undef
#
sub GetMachineName
{
    my $self = shift;

    if (! $self->{_TestMode}) {
        die NetIQ::AMSDK::Exception->new("AssertionFailed",
            "NQAMEnvironment::GetMachineName can only be used in test mode");
    }

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQAMEnvironment::GetMachineName",
        scalar(@_),
        0);

    my $_self = $self->{_NQAMEnvironment};

    return AMEnvironment_GetMachineName($_self);
}


# NetIQ::AMSDK::NQAMEnvironment::SetScriptInterval
#
# Sets the script interval, in seconds.
#
# Parameters:
#   $interval - The script interval
#
# Returns:
#   undef
#
sub SetScriptInterval
{
    my $self     = shift;
    my $interval = $_[0];

    if (! $self->{_TestMode}) {
        die NetIQ::AMSDK::Exception->new("AssertionFailed",
            "NQAMEnvironment::SetScriptInterval can only be used in test mode");
    }

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQAMEnvironment::SetScriptInterval",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQAMEnvironment::SetScriptInterval",
        "interval",
        $interval,
        "STRING",
        1);

    my $_self = $self->{_NQAMEnvironment};

    return AMEnvironment_SetScriptInterval($_self,
                                           $interval);
}


# NetIQ::AMSDK::NQAMEnvironment::GetScriptInterval
#
# Gets the script interval, in seconds.
#
# Parameters:
#   None
#
# Returns:
#   undef
#
sub GetScriptInterval
{
    my $self = shift;

    if (! $self->{_TestMode}) {
        die NetIQ::AMSDK::Exception->new("AssertionFailed",
            "NQAMEnvironment::GetScriptInterval can only be used in test mode");
    }

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQAMEnvironment::GetScriptInterval",
        scalar(@_),
        0);

    my $_self = $self->{_NQAMEnvironment};

    return AMEnvironment_GetScriptInterval($_self);
}


# NetIQ::AMSDK::NQAMEnvironment::SetIterationCount
#
# Set the current iteration count.
#
# Parameters:
#   $iteration - The iteration count
#
# Returns:
#   undef
#
sub SetIterationCount
{
    my $self      = shift;
    my $iteration = $_[0];

    if (! $self->{_TestMode}) {
        die NetIQ::AMSDK::Exception->new("AssertionFailed",
            "NQAMEnvironment::SetIterationCount can only be used in test mode");
    }

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQAMEnvironment::SetIterationCount",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQAMEnvironment::SetIterationCount",
        "iteration",
        $iteration,
        "INTEGER",
        1);

    my $_self = $self->{_NQAMEnvironment};

    return AMEnvironment_SetIterationCount($_self,
                                           $iteration);
}


# NetIQ::AMSDK::NQAMEnvironment::GetIterationCount
#
# Gets the iteration count.
#
# Parameters:
#   None
#
# Returns:
#   undef
#
sub GetIterationCount
{
    my $self = shift;

    if (! $self->{_TestMode}) {
        die NetIQ::AMSDK::Exception->new("AssertionFailed",
            "NQAMEnvironment::GetIterationCount can only be used in test mode");
    }

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQAMEnvironment::GetIterationCount",
        scalar(@_),
        0);

    my $_self = $self->{_NQAMEnvironment};

    return AMEnvironment_GetIterationCount($_self);
}


# NetIQ::AMSDK::NQAMEnvironment::SetSecurityContext
#
# Sets the security context.
#
# Parameters:
#   $label       - The label that identifies the context
#   $sublabel    - The sublabel that identifies the context
#   $value1      - The first value associated with this label/sublabel
#   $value2      - The second value associated with this label/sublabel
#   $value3      - The third value associated with this label/sublabel
#   $encryptValues - True if the values should be stored in encrypted form
#
# Returns:
#   undef
#
sub SetSecurityContext
{
    my $self        = shift;
    my $label       = $_[0];
    my $sublabel    = $_[1];
    my $value1      = $_[2];
    my $value2      = $_[3];
    my $value3      = $_[4];
    my $encryptValues = $_[5];

    if (! $self->{_TestMode}) {
        die NetIQ::AMSDK::Exception->new("AssertionFailed",
            "NQAMEnvironment::SetSecurityContext can only be used in test mode");
    }

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQAMEnvironment::SetSecurityContext",
        scalar(@_),
        6);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQAMEnvironment::SetSecurityContext",
        "label",
        $label,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQAMEnvironment::SetSecurityContext",
        "sublabel",
        $sublabel,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        3,
        "NQAMEnvironment::SetSecurityContext",
        "value1",
        $value1,
        "SCALAR",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        4,
        "NQAMEnvironment::SetSecurityContext",
        "value2",
        $value2,
        "SCALAR",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        5,
        "NQAMEnvironment::SetSecurityContext",
        "value3",
        $value3,
        "SCALAR",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        6,
        "NQAMEnvironment::SetSecurityContext",
        "encryptValues",
        $encryptValues,
        "SCALAR",
        1);

    my $_self = $self->{_NQAMEnvironment};

    return AMEnvironment_SetSecurityContext($_self,
                                            $label,
                                            $sublabel,
                                            $value1,
                                            $value2,
                                            $value3,
                                            $encryptValues);
}


# NetIQ::AMSDK::NQAMEnvironment::GetSecurityContext
#
# Gets the security context.
#
# Parameters:
#   $label    - The label that identifies the context
#   $sublabel - The sublabel that identifies the context
#
# Returns:
#   undef
#
sub GetSecurityContext
{
    my $self        = shift;
    my $label       = $_[0];
    my $sublabel    = $_[1];

    if (! $self->{_TestMode}) {
        die NetIQ::AMSDK::Exception->new("AssertionFailed",
            "NQAMEnvironment::SetSecurityContext can only be used in test mode");
    }

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQAMEnvironment::GetSecurityContext",
        scalar(@_),
        2);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQAMEnvironment::SetSecurityContext",
        "label",
        $label,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQAMEnvironment::SetSecurityContext",
        "sublabel",
        $sublabel,
        "STRING",
        1);

    my $_self = $self->{_NQAMEnvironment};

    my $arrayRef = AMEnvironment_GetSecurityContext($_self,
                                                    $label,
                                                    $sublabel);
    return defined($arrayRef) ? @$arrayRef : ();
}


################################################################################
#
# Package NetIQ::AMSDK::NQTreeViewObjectResults
#
################################################################################
package NetIQ::AMSDK::NQTreeViewObjectResults;



# NetIQ::AMSDK::NQTreeViewObjectResults::new
#
# Construct a new NQTreeViewObjectResults object.
#
# Parameters:
#   None
#
# Returns:
#   A new NQTreeViewObjectResults object.
#
sub new
{
    my $proto = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQTreeViewObjectResults::new",
        scalar(@_),
        0);

    my $class = ref($proto) || $proto;

    my $self =
    {
        _NQTreeViewObjectResults => TreeViewObjectResults_new(),
        _Delete                  => 1,
    };

    return bless($self, $class);
}


# NetIQ::AMSDK::NQTreeViewObjectResults::DESTROY
#
# Destroys a NQTreeViewObjectResults object.  This method is called implicitly
# when the NQTreeViewObjectResults object goes out of scope and is no longer
# referenced.  Note that we destruct the underlying C++ object only if we
# are the object's owner.
#
# Parameters:
#   None
#
# Returns:
#   undef
#
sub DESTROY
{
    my $self = shift;

    if ($self->{_Delete}) {
        $self->{_Delete} = 0;
        TreeViewObjectResults_delete($self->{_NQTreeViewObjectResults});
    }
}


# NetIQ::AMSDK::NQTreeViewObjectResults::SetProperty
#
# Sets the value of a property for the NQTreeViewObjectResults.  The property
# name must be a string representing a valid property name.  The property
# value should be of a type as is appropriate for the specified property
# key.  This might be a simple scalar (int/double/string), or an (array or
# hash) reference, or a reference to a Value type (e.g., NQOctetStringValue,
# NQOIDValue, NQIPAddressValue, etc.).  Note that a scalar reference is never
# an appropriate type for the value.
#
# Parameters:
#   $propertyName  - The name of the property
#   $propertyValue - The value of the property
#
# Returns:
#   undef
#
sub SetProperty
{
    my $self          = shift;
    my $propertyName  = $_[0];
    my $propertyValue = $_[1];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQTreeViewObjectResults::SetProperty",
        scalar(@_),
        2);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQTreeViewObjectResults::SetProperty",
        "propertyName",
        $propertyName,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQTreeViewObjectResults::SetProperty",
        "propertyValue",
        $propertyValue,
        "ANYTHING",
        1);

    my $_self = $self->{_NQTreeViewObjectResults};

    return TreeViewObjectResults_SetProperty($_self,
                                             $propertyName,
                                             $propertyValue);
}


# NetIQ::AMSDK::NQTreeViewObjectResults::GetProperty
#
# Gets the value associated with the specified NQTreeViewObjectResults property.
# The type of value returned depends upon the property.  The return value is a
# scalar of some sort (integer/double/string), an array or hash reference, or
# a reference to a Value class (e.g., NQOctetStringValue, NQOIDValue, etc.).
#
# Parameters:
#   $propertyName - The name of the property whose value is to be returned
#
# Returns:
#   The property value (a scalar, array reference, or hash reference)
#
sub GetProperty
{
    my $self         = shift;
    my $propertyName = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQTreeViewObjectResults::GetProperty",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQTreeViewObjectResults::GetProperty",
        "propertyName",
        $propertyName,
        "STRING",
        1);

    my $_self = $self->{_NQTreeViewObjectResults};

    return TreeViewObjectResults_GetProperty($_self,
                                             $propertyName);
}


# NetIQ::AMSDK::NQTreeViewObjectResults::GetNumberOfProperties
#
# Gets the number of properties associated with the NQTreeViewObjectResults.
#
# Parameters:
#   None
#
# Returns:
#   The number of properties for this object
#
sub GetNumberOfProperties
{
    my $self = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQTreeViewObjectResults::GetNumberOfProperties",
        scalar(@_),
        0);

    my $_self = $self->{_NQTreeViewObjectResults};

    return TreeViewObjectResults_GetNumberOfProperties($_self);
}


# NetIQ::AMSDK::NQTreeViewObjectResults::GetPropertyName
#
# Gets the name of the property at the specified index.
#
# Parameters:
#   $index - The index of the desired property
#
# Returns:
#   The name of the specified property
#
sub GetPropertyName
{
    my $self  = shift;
    my $index = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQTreeViewObjectResults::GetPropertyName",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQTreeViewObjectResults::GetPropertyName",
        "index",
        $index,
        "INTEGER",
        1);

    my $_self = $self->{_NQTreeViewObjectResults};

    return TreeViewObjectResults_GetPropertyName($_self,
                                                 $index);
}


# NetIQ::AMSDK::NQTreeViewObjectResults::SetEventProperties
#
# Set the properties associated with the specified event code for this
# NQTreeViewObjectResults object.
#
# Parameters:
#   $eventCode         - The event code
#   $eventMsgArguments - A reference to an array of detail message arguments
#
# Returns:
#   undef
#
sub SetEventProperties
{
    my $self              = shift;
    my $eventCode         = $_[0];
    my $eventMsgArguments = $_[1];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQTreeViewObjectResults::SetEventProperties",
        scalar(@_),
        1,
        2);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQTreeViewObjectResults::SetEventProperties",
        "eventCode",
        $eventCode,
        "STRING",
        0);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQTreeViewObjectResults::SetEventProperties",
        "eventMsgArguments",
        $eventMsgArguments,
        "ARRAY",
        0);

    my $_self = $self->{_NQTreeViewObjectResults};

    return TreeViewObjectResults_SetEventProperties($_self,
                                                    $eventCode,
                                                    $eventMsgArguments);
}


# NetIQ::AMSDK::NQTreeViewObjectResults::GetEventProperties
#
# Gets the event code, event severity, and job stop flag associated with
# this NQTreeViewObjectResults object.  The values are returned in an array.
#
# Parameters:
#   None
#
# Returns:
#   An array containing the various event properties
#
sub GetEventProperties
{
    my $self = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQTreeViewObjectResults::GetEventProperties",
        scalar(@_),
        0);

    my $_self = $self->{_NQTreeViewObjectResults};

    my $arrayRef = TreeViewObjectResults_GetEventProperties($_self);
    return defined($arrayRef) ? @$arrayRef : ();
}


# NetIQ::AMSDK::NQTreeViewObjectResults::SetDatastreamProperty
#
# Sets the value of a datastream property for the NQTreeViewObjectResults.
# The property name must be a string representing a valid property name.
# The property value should be of a type as is appropriate for the specified
# property key.  This might be a simple scalar (int/double/string), or an
# (array or hash) reference, or a reference to a Value type (e.g.,
# NQOctetStringValue, NQOIDValue, etc.).  Note that a scalar reference is
# never an appropriate type for the value.
#
# Parameters:
#   $datastreamName - The name of the datastream
#   $propertyName   - The name of the datastream property
#   $propertyValue  - The value of the datastream property
#
# Returns:
#   undef
#
sub SetDatastreamProperty
{
    my $self = shift;
    my $datastreamName = $_[0];
    my $propertyName   = $_[1];
    my $propertyValue  = $_[2];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQTreeViewObjectResults::SetDatastreamProperty",
        scalar(@_),
        3);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQTreeViewObjectResults::SetDatastreamProperty",
        "datastreamName",
        $datastreamName,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQTreeViewObjectResults::SetDatastreamProperty",
        "propertyName",
        $propertyName,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        3,
        "NQTreeViewObjectResults::SetDatastreamProperty",
        "propertyValue",
        $propertyValue,
        "ANYTHING",
        1);

    my $_self = $self->{_NQTreeViewObjectResults};

    return TreeViewObjectResults_SetDatastreamProperty($_self,
                                                       $datastreamName,
                                                       $propertyName,
                                                       $propertyValue);
}


# NetIQ::AMSDK::NQTreeViewObjectResults::SetDatastreamProperties
#
# Sets the values of the datastream properties for the NQTreeViewObjectResults.
#
# Parameters:
#   $datastreamName    - The name of the datastream
#   $legendInstance    - The datastream legend
#   $value             - The datastream value
#   $isBaseline        - True if this metric establishes a new baseline
#   $eventCode         - The event code associated with the operation
#   $eventMsgArguments - The event message arguments (an array reference)
#
# Returns:
#   undef
#
sub SetDatastreamProperties
{
    my $self              = shift;
    my $datastreamName    = $_[0];
    my $legendInstance    = $_[1];
    my $value             = $_[2];
    my $isBaseline        = $_[3];
    my $eventCode         = $_[4];
    my $eventMsgArguments = $_[5];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQTreeViewObjectResults::SetDatastreamProperties",
        scalar(@_),
        3,
        6);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQTreeViewObjectResults::SetDatastreamProperties",
        "datastreamName",
        $datastreamName,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQTreeViewObjectResults::SetDatastreamProperties",
        "legendInstance",
        $legendInstance,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        3,
        "NQTreeViewObjectResults::SetDatastreamProperties",
        "value",
        $value,
        "ANYTHING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        4,
        "NQTreeViewObjectResults::SetDatastreamProperties",
        "isBaseline",
        $isBaseline,
        "INTEGER",
        0);

    NetIQ::AMSDK::Util::ValidateParameter(
        5,
        "NQTreeViewObjectResults::SetDatastreamProperties",
        "eventCode",
        $eventCode,
        "STRING",
        0);

    NetIQ::AMSDK::Util::ValidateParameter(
        6,
        "NQTreeViewObjectResults::SetDatastreamProperties",
        "eventMsgArguments",
        $eventMsgArguments,
        "ARRAY",
        0);

    my $_self = $self->{_NQTreeViewObjectResults};

    return TreeViewObjectResults_SetDatastreamProperties($_self,
                                                         $datastreamName,
                                                         $legendInstance,
                                                         $value,
                                                         $isBaseline,
                                                         $eventCode,
                                                         $eventMsgArguments);
}


# NetIQ::AMSDK::NQTreeViewObjectResults::GetDatastreamProperty
#
# Gets the value associated with the specified property for the datastream.
# The type of value returned depends upon the property.  The return value is
# a scalar of some sort (integer/double/string), an array or hash reference,
# or a reference to a Value class (e.g., NQOctetStringValue, NQOIDValue, etc.).
#
# Parameters:
#   $datastreamName - The name of the datastream
#   $propertyName   - The name of the property whose value is to be returned
#
# Returns:
#   The property value (a scalar, array reference, or hash reference)
#
sub GetDatastreamProperty
{
    my $self = shift;
    my $datastreamName = $_[0];
    my $propertyName   = $_[1];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQTreeViewObjectResults::GetDatastreamProperty",
        scalar(@_),
        1,
        2);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQTreeViewObjectResults::GetDatastreamProperty",
        "datastreamName",
        $datastreamName,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQTreeViewObjectResults::GetDatastreamProperty",
        "propertyName",
        $propertyName,
        "STRING",
        0);

    my $_self = $self->{_NQTreeViewObjectResults};

    return TreeViewObjectResults_GetDatastreamProperty($_self,
                                                       $datastreamName,
                                                       $propertyName);
}


# NetIQ::AMSDK::NQTreeViewObjectResults::GetNumberOfDatastreamProperties
#
# Gets the number of properties associated with a datastream.
#
# Parameters:
#   $datastreamName - The name of the datastream
#
# Returns:
#   The number of properties associated with the datastream
#
sub GetNumberOfDatastreamProperties
{
    my $self           = shift;
    my $datastreamName = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQTreeViewObjectResults::GetNumberOfDatastreamProperties",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQTreeViewObjectResults::GetNumberOfDatastreamProperties",
        "datastreamName",
        $datastreamName,
        "STRING",
        1);

    my $_self = $self->{_NQTreeViewObjectResults};

    return TreeViewObjectResults_GetNumberOfDatastreamProperties($_self,
                                                                 $datastreamName);
}


# NetIQ::AMSDK::NQTreeViewObjectResults::GetDatastreamPropertyName
#
# Gets the name of the datastream property at the specified index in the
# datastream's property list.
#
# Parameters:
#   $datastreamName - The name of the datastream
#   $propertyIndex  - The index of the property in the list
#
# Returns:
#   The name of the datastream property at the specified index
#
sub GetDatastreamPropertyName
{
    my $self           = shift;
    my $datastreamName = $_[0];
    my $propertyIndex  = $_[1];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQTreeViewObjectResults::GetDatastreamPropertyName",
        scalar(@_),
        2);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQTreeViewObjectResults::GetDatastreamPropertyName",
        "datastreamName",
        $datastreamName,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQTreeViewObjectResults::GetDatastreamPropertyName",
        "propertyIndex",
        $propertyIndex,
        "INTEGER",
        1);

    my $_self = $self->{_NQTreeViewObjectResults};

    return TreeViewObjectResults_GetDatastreamPropertyName($_self,
                                                           $datastreamName,
                                                           $propertyIndex);
}


# NetIQ::AMSDK::NQTreeViewObjectResults::GetNumberOfDatastreams
#
# Gets the number of datastreams for this NQTreeViewObjectResults.
#
# Parameters:
#   None
#
# Returns:
#   The number of datastreams
#
sub GetNumberOfDatastreams
{
    my $self = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQTreeViewObjectResults::GetNumberOfDatastreams",
        scalar(@_),
        0);

    my $_self = $self->{_NQTreeViewObjectResults};

    return TreeViewObjectResults_GetNumberOfDatastreams($_self);
}


# NetIQ::AMSDK::NQTreeViewObjectResults::GetDatastreamName
#
# Gets the name of the datastream at the specified index in the
# NQTreeViewObjectResult's datastream list.
#
# Parameters:
#   $index - The index of the datastream in the datastream list
#
# Returns:
#   The name of the datastream at the specified index
#
sub GetDatastreamName
{
    my $self  = shift;
    my $index = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQTreeViewObjectResults::GetDatastreamName",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQTreeViewObjectResults::GetDatastreamName",
        "index",
        $index,
        "INTEGER",
        1);

    my $_self = $self->{_NQTreeViewObjectResults};

    return TreeViewObjectResults_GetDatastreamName($_self, $index);
}


# NetIQ::AMSDK::NQTreeViewObjectResults::SetDatastreamToUndefined
#
# Removes all knowledge of a datastream and its properties from the
# NQTreeViewObjectResult.
#
# Parameters:
#   $datastreamName - The name of the datastream
#
# Returns:
#   undef
#
sub SetDatastreamToUndefined
{
    my $self           = shift;
    my $datastreamName = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQTreeViewObjectResults::SetDatastreamToUndefined",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQTreeViewObjectResults::SetDatastreamToUndefined",
        "datastreamName",
        $datastreamName,
        "STRING",
        1);

    my $_self = $self->{_NQTreeViewObjectResults};

    return TreeViewObjectResults_SetDatastreamToUndefined($_self,
                                                         $datastreamName);
}


# NetIQ::AMSDK::NQTreeViewObjectResults::AddDynamicObjectResults
#
# Adds a result (a NQTreeViewObjectResults object) for a dynamically enumerated
# object to the list of related results for this NQTreeViewObjectResults object.
#
# Parameters:
#   $dynamicObjectName - The name of the dynamic object
#   $newObjectResults  - The NQTreeViewObjectResults object to add
#
# Returns:
#   undef
#
sub AddDynamicObjectResults
{
    my $self              = shift;
    my $dynamicObjectName = $_[0];
    my $newObjectResults  = $_[1];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQTreeViewObjectResults::AddDynamicObjectResults",
        scalar(@_),
        2);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQTreeViewObjectResults::AddDynamicObjectResults",
        "dynamicObjectName",
        $dynamicObjectName,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQTreeViewObjectResults::AddDynamicObjectResults",
        "newObjectResults",
        $newObjectResults,
        "NetIQ::AMSDK::NQTreeViewObjectResults",
        1);

    my $_self = $self->{_NQTreeViewObjectResults};
    my $_newObjectResults = $newObjectResults->{_NQTreeViewObjectResults};

    # The NQTreeViewObjectResults object that we're adding is now owned by
    # this, so we need to make sure the underlying C++ object is not
    # deleted when the Perl object is deleted.
    $newObjectResults->{_Delete} = 0;

    return TreeViewObjectResults_AddDynamicObjectResults($_self,
                                                         $dynamicObjectName,
                                                         $_newObjectResults);
}


# NetIQ::AMSDK::NQTreeViewObjectResults::GetDynamicObjectResults
#
# Gets the NQTreeViewObjectResults associated with a dynamically enumerated
# object.
#
# Parameters:
#   $index - The index of the object results
#
# Returns:
#   A NQTreeViewObjectResults object
#
sub GetDynamicObjectResults
{
    my $self  = shift;
    my $index = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQTreeViewObjectResults::GetDynamicObjectResults",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQTreeViewObjectResults::GetDynamicObjectResults",
        "index",
        $index,
        "INTEGER",
        1);

    my $_self = $self->{_NQTreeViewObjectResults};

    return TreeViewObjectResults_GetDynamicObjectResults($_self,
                                                         $index);
}


# NetIQ::AMSDK::NQTreeViewObjectResults::GetNumberOfDynamicObjectResults
#
# Gets the number of results for dynamically enumerated objects.
#
# Parameters:
#   None
#
# Returns:
#   The number of dynamic object results
#
sub GetNumberOfDynamicObjectResults
{
    my $self = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQTreeViewObjectResults::GetNumberOfDynamicObjectResults",
        scalar(@_),
        0);

    my $_self = $self->{_NQTreeViewObjectResults};

    return TreeViewObjectResults_GetNumberOfDynamicObjectResults($_self);
}


################################################################################
#
# Package NetIQ::AMSDK::NQXmlDetailBuilder
#
################################################################################
package NetIQ::AMSDK::NQXmlDetailBuilder;


# Table Types
#
# These are the valid values for $tableType method parameters.
#
#
our($TABLE_TYPE_ROW_BASED)    = 0;
our($TABLE_TYPE_COLUMN_BASED) = 1;


# Cell Types
#
# These are the valid values for $rowType and $columnType method parameters.
#
#
our($CELL_TYPE_STRING)   = 0;
our($CELL_TYPE_BOOLEAN)  = 1;
our($CELL_TYPE_LONG)     = 2;
our($CELL_TYPE_DOUBLE)   = 3;
our($CELL_TYPE_DATETIME) = 4;
our($CELL_TYPE_URL)      = 5;


# Detail Types
#
# These are the valid values for the $detailType parameter of the
# Initialize method.
#
#
our($DATA_DETAIL)  = 0;
our($EVENT_DETAIL) = 1;


# NetIQ::AMSDK::NQXmlDetailBuilder::new
#
# Constructs a new NQXmlDetailBuilder instance.
#
# Parameters:
#   None
#
# Returns:
#   A blessed reference to a new NQXmlDetailBuilder object
#
sub new
{
    my $proto          = shift;
    my $detailType     = $_[0];
    my $writeXmlToFile = $_[1];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQXmlDetailBuilder::new",
        scalar(@_),
        0,
        2);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQXmlDetailBuilder::new",
        "detailType",
        $detailType,
        "INTEGER",
        0);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQXmlDetailBuilder::new",
        "writeXmlToFile",
        $writeXmlToFile,
        "INTEGER",
        0);

    my $class = ref($proto) || $proto;

    my $self =
    {
        _NQXmlDetailBuilder => XmlDetailBuilder_new($detailType,
                                                    $writeXmlToFile),
        _Delete             => 1,
    };

    return bless($self, $class);
}


# NetIQ::AMSDK::NQXmlDetailBuilder::DESTROY
#
# Destroys a NQXmlDetailBuilder object.  This method is called implicitly when
# the NQXmlDetailBuilder object goes out of scope and is no longer referenced.
#
# Parameters:
#   None
#
# Returns:
#   undef
#
sub DESTROY
{
    my $self = shift;

    if ($self->{_Delete}) {
        $self->{_Delete} = 0;
        XmlDetailBuilder_delete($self->{_NQXmlDetailBuilder});
    }
}


# NetIQ::AMSDK::NQXmlDetailBuilder::StartNewTable
#
# Starts the creation of a new table.
#
# Parameters:
#   $tableName    - The name of the table
#   $tableUUID    - The UUID of the table
#   $tableType    - The type of the table
#   $description  - The table description
#   $extendedName - The table's extended name
#
# Returns:
#   undef
#
sub StartNewTable
{
    my $self = shift;
    my $tableName    = $_[0];
    my $tableUUID    = $_[1];
    my $tableType    = $_[2];
    my $description  = $_[3];
    my $extendedName = $_[4];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQXmlDetailBuilder::StartNewTable",
        scalar(@_),
        5);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQXmlDetailBuilder::StartNewTable",
        "tableName",
        $tableName,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQXmlDetailBuilder::StartNewTable",
        "tableUUID",
        $tableUUID,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        3,
        "NQXmlDetailBuilder::StartNewTable",
        "tableType",
        $tableType,
        "INTEGER",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        4,
        "NQXmlDetailBuilder::StartNewTable",
        "description",
        $description,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        5,
        "NQXmlDetailBuilder::StartNewTable",
        "extendedName",
        $extendedName,
        "STRING",
        1);

    my $_self = $self->{_NQXmlDetailBuilder};

    return XmlDetailBuilder_StartNewTable($_self,
                                          $tableName,
                                          $tableUUID,
                                          $tableType,
                                          $description,
                                          $extendedName);
}


# NetIQ::AMSDK::NQXmlDetailBuilder::FinishTable
#
# Finishes the current table.
#
# Parameters:
#   None
#
# Returns:
#   undef
#
sub FinishTable
{
    my $self = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQXmlDetailBuilder::FinishTable",
        scalar(@_),
        0);

    my $_self = $self->{_NQXmlDetailBuilder};

    return XmlDetailBuilder_FinishTable($_self);
}


# NetIQ::AMSDK::NQXmlDetailBuilder::AddColumnDefinition
#
# Adds a column definition to the current table.
#
# Parameters:
#   $columnName    - The name of the column
#   $columnType    - The type of the column
#   $maxLength     - The maximum length of text for a cell in this column
#   $maxValue      - The maximum numeric value for a cell in this column
#   $minValue      - The minimum numeric value for a cell in this column
#   $key           - The key for the column
#   $decimalPlaces - The number of decimal places to display
#
# Returns:
#   undef
#
sub AddColumnDefinition
{
    my $self          = shift;
    my $columnName    = $_[0];
    my $columnType    = $_[1];
    my $maxLength     = $_[2];
    my $maxValue      = $_[3];
    my $minValue      = $_[4];
    my $key           = $_[5];
    my $decimalPlaces = $_[6];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQXmlDetailBuilder::AddColumnDefinition",
        scalar(@_),
        1,
        7);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQXmlDetailBuilder::AddColumnDefinition",
        "columnName",
        $columnName,
        "STRING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQXmlDetailBuilder::AddColumnDefinition",
        "columnType",
        $columnType,
        "INTEGER",
        0);

    NetIQ::AMSDK::Util::ValidateParameter(
        3,
        "NQXmlDetailBuilder::AddColumnDefinition",
        "maxLength",
        $maxLength,
        "INTEGER",
        0);

    NetIQ::AMSDK::Util::ValidateParameter(
        4,
        "NQXmlDetailBuilder::AddColumnDefinition",
        "maxValue",
        $maxValue,
        "ANYTHING",
        0);

    NetIQ::AMSDK::Util::ValidateParameter(
        5,
        "NQXmlDetailBuilder::AddColumnDefinition",
        "minValue",
        $minValue,
        "ANYTHING",
        0);

    NetIQ::AMSDK::Util::ValidateParameter(
        6,
        "NQXmlDetailBuilder::AddColumnDefinition",
        "key",
        $key,
        "INTEGER",
        0);

    NetIQ::AMSDK::Util::ValidateParameter(
        7,
        "NQXmlDetailBuilder::AddColumnDefinition",
        "decimalPlaces",
        $decimalPlaces,
        "INTEGER",
        0);

    my $_self = $self->{_NQXmlDetailBuilder};

    return XmlDetailBuilder_AddColumnDefinition($_self,
                                                $columnName,
                                                $columnType,
                                                $maxLength,
                                                $maxValue,
                                                $minValue,
                                                $key,
                                                $decimalPlaces);
}


# NetIQ::AMSDK::NQXmlDetailBuilder::AddRowDefinition
#
# Adds a row definition to the current table.
#
# Parameters:
#   $rowName       - The name of the row
#   $rowType       - The type of the row
#   $maxLength     - The maximum length of text for a cell in this row
#   $maxValue      - The maximum numeric value for a cell in this row
#   $minValue      - The minimum numeric value for a cell in this row
#   $key           - The key for the row
#   $decimalPlaces - The number of decimal places to display
#
# Returns:
#   undef
#
sub AddRowDefinition
{
    my $self          = shift;
    my $rowName       = $_[0];
    my $rowType       = $_[1];
    my $maxLength     = $_[2];
    my $maxValue      = $_[3];
    my $minValue      = $_[4];
    my $key           = $_[5];
    my $decimalPlaces = $_[6];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQXmlDetailBuilder::AddRowDefinition",
        scalar(@_),
        1,
        7);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQXmlDetailBuilder::AddRowDefinition",
        "rowName",
        $rowName,
        "STRING",
        0);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQXmlDetailBuilder::AddRowDefinition",
        "rowType",
        $rowType,
        "INTEGER",
        0);

    NetIQ::AMSDK::Util::ValidateParameter(
        3,
        "NQXmlDetailBuilder::AddRowDefinition",
        "maxLength",
        $maxLength,
        "INTEGER",
        0);

    NetIQ::AMSDK::Util::ValidateParameter(
        4,
        "NQXmlDetailBuilder::AddRowDefinition",
        "maxValue",
        $maxValue,
        "ANYTHING",
        0);

    NetIQ::AMSDK::Util::ValidateParameter(
        5,
        "NQXmlDetailBuilder::AddRowDefinition",
        "minValue",
        $minValue,
        "ANYTHING",
        0);

    NetIQ::AMSDK::Util::ValidateParameter(
        6,
        "NQXmlDetailBuilder::AddRowDefinition",
        "key",
        $key,
        "INTEGER",
        0);

    NetIQ::AMSDK::Util::ValidateParameter(
        7,
        "NQXmlDetailBuilder::AddRowDefinition",
        "decimalPlaces",
        $decimalPlaces,
        "INTEGER",
        0);

    my $_self = $self->{_NQXmlDetailBuilder};

    return XmlDetailBuilder_AddRowDefinition($_self,
                                             $rowName,
                                             $rowType,
                                             $maxLength,
                                             $maxValue,
                                             $minValue,
                                             $key,
                                             $decimalPlaces);
}


# NetIQ::AMSDK::NQXmlDetailBuilder::StartRow
#
# Starts a new row in the table.
#
# Parameters:
#   None
#
# Returns:
#   undef
#
sub StartRow
{
    my $self = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQXmlDetailBuilder::StartRow",
        scalar(@_),
        0);

    my $_self = $self->{_NQXmlDetailBuilder};

    return XmlDetailBuilder_StartRow($_self);
}


# NetIQ::AMSDK::NQXmlDetailBuilder::StartColumn
#
# Starts a new column in the table.
#
# Parameters:
#   None
#
# Returns:
#   undef
#
sub StartColumn
{
    my $self = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQXmlDetailBuilder::StartColumn",
        scalar(@_),
        0);

    my $_self = $self->{_NQXmlDetailBuilder};

    return XmlDetailBuilder_StartColumn($_self);
}


# NetIQ::AMSDK::NQXmlDetailBuilder::AddCell
#
# Adds a new cell to the table at the current position.
#
# Parameters:
#   $value - The value to be entered into the cell
#   $style - The style of the cell
#
# Returns:
#   undef
#
sub AddCell
{
    my $self  = shift;
    my $value = $_[0];
    my $style = $_[1];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQXmlDetailBuilder::AddCell",
        scalar(@_),
        2);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQXmlDetailBuilder::AddCell",
        "value",
        $value,
        "ANYTHING",
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQXmlDetailBuilder::AddCell",
        "style",
        $style,
        "STRING",
        1);

    my $_self = $self->{_NQXmlDetailBuilder};

    return XmlDetailBuilder_AddCell($_self,
                                    $value,
                                    $style);
}


# NetIQ::AMSDK::NQXmlDetailBuilder::FinishRow
#
# Finishes building the current row of the table.
#
# Parameters:
#   None
#
# Returns:
#   undef
#
sub FinishRow
{
    my $self = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQXmlDetailBuilder::FinishRow",
        scalar(@_),
        0);

    my $_self = $self->{_NQXmlDetailBuilder};

    return XmlDetailBuilder_FinishRow($_self);
}


# NetIQ::AMSDK::NQXmlDetailBuilder::FinishColumn
#
# Finishes building the current column of the table.
#
# Parameters:
#   None
#
# Returns:
#   undef
#
sub FinishColumn
{
    my $self = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQXmlDetailBuilder::FinishColumn",
        scalar(@_),
        0);

    my $_self = $self->{_NQXmlDetailBuilder};

    return XmlDetailBuilder_FinishColumn($_self);
}


# NetIQ::AMSDK::NQXmlDetailBuilder::AsXml
#
# Gets the table contents in XML format.
#
# Parameters:
#   None
#
# Returns:
#   An XML string representation of the table
#
sub AsXml
{
    my $self = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQXmlDetailBuilder::AsXml",
        scalar(@_),
        0);

    my $_self = $self->{_NQXmlDetailBuilder};

    return XmlDetailBuilder_AsXml($_self);
}


# NetIQ::AMSDK::NQXmlDetailBuilder::GetXmlFileName
#
# Gets the name of a file containing the XML representation of the detail
# table.
#
# Parameters:
#   None
#
# Returns:
#   The name of a file containing the XML representation of the table
#
sub GetXmlFileName
{
    my $self = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQXmlDetailBuilder::GetXmlFileName",
        scalar(@_),
        0);

    my $_self = $self->{_NQXmlDetailBuilder};

    return XmlDetailBuilder_GetXmlFileName($_self);
}


################################################################################
#
# Package NetIQ::AMSDK::NQOctetStringValue
#
################################################################################
package NetIQ::AMSDK::NQOctetStringValue;


# NetIQ::AMSDK::NQOctetStringValue::new
#
# Constructs a new NQOctetStringValue instance.
#
# Parameters:
#   $octets - The string value (can contain null bytes)
#
# Returns:
#   A blessed reference to a new NQOctetStringValue object
#
sub new
{
    my $proto = shift;
    my $octets = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQOctetStringValue::new",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQOctetStringValue::new",
        "octets",
        $octets,
        "STRING",
        1);

    my $class = ref($proto) || $proto;

    NetIQ::AMSDK::NQOctetStringValue::ValidateValue($octets);

    my $self =
    {
        _NQOctetStringValue => OctetStringValue_new($octets),
        _Delete             => 1,
    };

    return bless($self, $class);
}


# NetIQ::AMSDK::NQOctetStringValue::DESTROY
#
# Destroys a NQOctetStringValue object.  This method is called implicitly when
# the NQOctetStringValue object goes out of scope and is no longer referenced.
#
# Parameters:
#   None
#
# Returns:
#   undef
#
sub DESTROY
{
    my $self = shift;

    if ($self->{_Delete}) {
        $self->{_Delete} = 0;
        OctetStringValue_delete($self->{_NQOctetStringValue});
    }
}


# NetIQ::AMSDK::NQOctetStringValue::SetValue
#
# Sets the value associated with this object.
#
# Parameters:
#   $octets - The string value (can contain null bytes)
#
# Returns:
#   undef
#
sub SetValue
{
    my $self  = shift;
    my $octets = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQOctetStringValue::SetValue",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQOctetStringValue::SetValue",
        "octets",
        $octets,
        "STRING",
        1);

    my $_self = $self->{_NQOctetStringValue};

    NetIQ::AMSDK::NQOctetStringValue::ValidateValue($octets);

    return OctetStringValue_SetValue($_self, $octets);
}


# NetIQ::AMSDK::NQOctetStringValue::GetOctets
#
# Gets a string containing the octets.  Note that the string might contain
# null bytes.
#
# Parameters:
#   None
#
# Returns:
#   The string value (may contain null bytes)
#
sub GetOctets
{
    my $self = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQOctetStringValue::GetOctets",
        scalar(@_),
        0);

    my $_self = $self->{_NQOctetStringValue};

    return OctetStringValue_GetValue($_self);
}


# NetIQ::AMSDK::NQOctetStringValue::AsString
#
# Gets the value associated with this object in ASCII hexadecimal format.
# That is, each byte in the octet string value encompasses two bytes in
# the output string.  For example, the result might look like "05a3608f".
#
# Parameters:
#   None
#
# Returns:
#   The ASCII string representation of the value
#
sub AsString
{
    my $self  = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQOctetStringValue::AsString",
        scalar(@_),
        0);

    my $_self = $self->{_NQOctetStringValue};

    return OctetStringValue_AsString($_self);
}


# NetIQ::AMSDK::NQOctetStringValue::ValidateValue
#
# Internal (non-API) function for validating a value.
#
# Parameters:
#   $value - The string value (can contain null bytes)
#
# Returns:
#   If the value is valid, returns normally; if the value is invalid,
#   this function calls "die", and thus never returns
#
sub ValidateValue
{
    my $value = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQOctetStringValue::ValidateValue",
        scalar(@_),
        1);

    if (length($value) == 0) {
        die NetIQ::AMSDK::Exception->new("AssertionFailed",
                "Invalid octet string -- The octet string cannot be empty");
    }
}


################################################################################
#
# Package NetIQ::AMSDK::NQOIDValue
#
################################################################################
package NetIQ::AMSDK::NQOIDValue;


# NetIQ::AMSDK::NQOIDValue::new
#
# Constructs a new NQOIDValue instance with the specified value.  The value
# can be given as a string in dotted decimal format, or as a reference to
# an array of long integers.
#
# Parameters:
#   $oid - The string value, either a string or an array reference
#
# Returns:
#   A blessed reference to a new NQOIDValue object
#
sub new
{
    my $proto = shift;
    my $oid = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQOIDValue::new",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQOIDValue::new",
        "oid",
        $oid,
        "ANYTHING",     # must be an integer array ref or a string!
        0);

    my $class = ref($proto) || $proto;

    NetIQ::AMSDK::NQOIDValue::ValidateValue($oid);
    $oid = NetIQ::AMSDK::NQOIDValue::ConvertValue($oid);

    my $self =
    {
        _NQOIDValue => OIDValue_new($oid),
        _Delete     => 1,
    };

    return bless($self, $class);
}


# NetIQ::AMSDK::NQOIDValue::DESTROY
#
# Destroys a NQOIDValue object.  This method is called implicitly when
# the NQOIDValue object goes out of scope and is no longer referenced.
#
# Parameters:
#   None
#
# Returns:
#   undef
#
sub DESTROY
{
    my $self = shift;

    if ($self->{_Delete}) {
        $self->{_Delete} = 0;
        OIDValue_delete($self->{_NQOIDValue});
    }
}


# NetIQ::AMSDK::NQOIDValue::SetValue
#
# Sets the value associated with this object.  The value can be given as a
# string in dotted decimal format, or as a reference to an array of long
# integers.
#
# Parameters:
#   $oid - The string value, either a string or an array reference
#
# Returns:
#   undef
#
sub SetValue
{
    my $self = shift;
    my $oid  = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQOIDValue::SetValue",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQOIDValue::SetValue",
        "oid",
        $oid,
        "ANYTHING",     # must be an integer array ref or a string!
        1);

    my $_self = $self->{_NQOIDValue};

    NetIQ::AMSDK::NQOIDValue::ValidateValue($oid);
    $oid = NetIQ::AMSDK::NQOIDValue::ConvertValue($oid);

    return NQOIDValue_SetValue($_self, $oid);
}


# NetIQ::AMSDK::NQOIDValue::GetOID
#
# Gets the value associated with this object.
#
# Parameters:
#   None
#
# Returns:
#   The value, as an array of long integers
#
sub GetOID
{
    my $self = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQOIDValue::GetOID",
        scalar(@_),
        0);

    my $_self = $self->{_NQOIDValue};

    my $arrayRef = OIDValue_GetValue($_self);
    return defined($arrayRef) ? @$arrayRef : ();
}


# NetIQ::AMSDK::NQOIDValue::AsString
#
# Gets the value associated with this object in dotted decimal format.
#
# Parameters:
#   None
#
# Returns:
#   The string value, in dotted decimal format
#
sub AsString
{
    my $self  = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQOIDValue::AsString",
        scalar(@_),
        0);

    my $_self = $self->{_NQOIDValue};

    return OIDValue_AsString($_self);
}


# NetIQ::AMSDK::NQOIDValue::ValidateValue
#
# Internal (non-API) function for validating a value.
#
# Parameters:
#   $value - The string value, in dotted decimal format
#
# Returns:
#   If the value is valid, returns normally; if the value is invalid,
#   this function calls "die", and thus never returns
#
sub ValidateValue
{
    my $value = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQOIDValue::ValidateValue",
        scalar(@_),
        1);

    if (ref($value) eq "ARRAY") {
        if (@$value == 0) {
            die NetIQ::AMSDK::Exception->new("AssertionFailed",
                "Invalid OID -- The OID array must have at least one integer");
        }
        for my $element (@$value) {
            if ($element !~ /^\d+$/) {
                die NetIQ::AMSDK::Exception->new("AssertionFailed",
                    "Invalid OID -- The array values must be integers");
            }
        }
    }
    elsif (ref($value) eq "") {
        if ($value !~ /^[\.\d]+$/) {
            die NetIQ::AMSDK::Exception->new("AssertionFailed",
                "Invalid OID -- The value must be a string in dotted decimal "
                          . "notation, or a reference to an array of integers");
        }
    }
    else {
        die NetIQ::AMSDK::Exception->new("AssertionFailed",
            "Invalid OID -- The value must be a string in dotted decimal "
                      . "notation, or a reference to an array of integers");
    }
}


# NetIQ::AMSDK::NQOIDValue::ConvertValue
#
# Convert the value from dotted decimal notation to an array of integers,
# and return a reference to the array.  If the value is already an array
# ref, we just return it as-is.
#
# Parameters:
#   $value - The value to convert
#
# Returns:
#   The value, encoded as a reference to an array of integers
#
sub ConvertValue
{
    my $value = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQOIDValue::ConvertValue",
        scalar(@_),
        1);

    $value =~ s/^\.//;

    if (ref($value) eq "") {
        my @array = split(/\./, $value);
        $value = \@array;
    }

    return $value;
}


################################################################################
#
# Package NetIQ::AMSDK::NQIPAddressValue
#
################################################################################
package NetIQ::AMSDK::NQIPAddressValue;


# NetIQ::AMSDK::NQIPAddressValue::new
#
# Constructs a new NQIPAddressValue instance.
#
# Parameters:
#   $ipaddr - The value (as a 32-byte integer or a string in x.x.x.x notation)
#
# Returns:
#   A blessed reference to a new NQIPAddressValue object
#
sub new
{
    my $proto  = shift;
    my $ipaddr = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQIPAddressValue::new",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQIPAddressValue::new",
        "ipaddr",
        $ipaddr,
        "SCALAR",
        0);

    my $class = ref($proto) || $proto;

    NetIQ::AMSDK::NQIPAddressValue::ValidateValue($ipaddr);

    my $self =
    {
        _NQIPAddressValue  => IPAddressValue_new($ipaddr),
        _Delete            => 1,
    };

    return bless($self, $class);
}


# NetIQ::AMSDK::NQIPAddressValue::DESTROY
#
# Destroys a NQIPAddressValue object.  This method is called implicitly when
# the NQIPAddressValue object goes out of scope and is no longer referenced.
#
# Parameters:
#   None
#
# Returns:
#   undef
#
sub DESTROY
{
    my $self = shift;

    if ($self->{_Delete}) {
        $self->{_Delete} = 0;
        IPAddressValue_delete($self->{_NQIPAddressValue});
    }
}


# NetIQ::AMSDK::NQIPAddressValue::SetValue
#
# Sets the value associated with this object.
#
# Parameters:
#   $ipaddr - The value (as a 32-byte integer or a string in x.x.x.x notation)
#
# Returns:
#   undef
#
sub SetValue
{
    my $self   = shift;
    my $ipaddr = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQIPAddressValue::SetValue",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQIPAddressValue::SetValue",
        "ipaddr",
        $ipaddr,
        "SCALAR",
        1);

    my $_self = $self->{_NQIPAddressValue};

    NetIQ::AMSDK::IPAddressValue::ValidateValue($ipaddr);

    return IPAddressValue_SetValue($_self, $ipaddr);
}


# NetIQ::AMSDK::NQIPAddressValue::AsLong
#
# Gets the value associated with this object, as an 32-bit integer.
#
# Parameters:
#   None
#
# Returns:
#   The IP address, expressed as a 32-bit integer
#
sub AsLong
{
    my $self = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQIPAddressValue::AsLong",
        scalar(@_),
        0);

    my $_self = $self->{_NQIPAddressValue};

    return IPAddressValue_GetValue($_self);
}


# NetIQ::AMSDK::NQIPAddressValue::AsString
#
# Gets the value associated with this object, in dotted decimal notation.
#
# Parameters:
#   None
#
# Returns:
#   The IP address, in dotted decimal (x.x.x.x) notation
#
sub AsString
{
    my $self  = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQIPAddressValue::AsString",
        scalar(@_),
        0);

    my $_self = $self->{_NQIPAddressValue};

    return IPAddressValue_AsString($_self);
}


# NetIQ::AMSDK::NQIPAddressValue::ValidateValue
#
# Internal (non-API) function for validating a value.
#
# Parameters:
#   $value - The value, either a 32-bit integer or a dotted decimal string
#
# Returns:
#   If the value is valid, returns normally; if the value is invalid,
#   this function calls "die", and thus never returns
#
sub ValidateValue
{
    my $value = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQIPAddressValue::ValidateValue",
        scalar(@_),
        1);

    if ($value =~ /^(\d{1,3})\.(\d{1,3})\.(\d{1,3})\.(\d{1,3})$/) {
        if ($1 > 255 || $2 > 255 || $3 > 255 || $4 > 255) {
            my $badValue = $1 > 255 ? $1 : $2 > 255 ? $2 : $3 > 255 ? $3 : $4;
            die NetIQ::AMSDK::Exception->new("AssertionFailed",
                    "Invalid component ($badValue) in IP address $value");
        }
    }
    elsif ($value !~ /^\d+$/ || $value == 0) {
        die NetIQ::AMSDK::Exception->new("AssertionFailed",
                "Invalid integer IP address value: $value");
    }
}


################################################################################
#
# Package NetIQ::AMSDK::NQTimeValue
#
################################################################################
package NetIQ::AMSDK::NQTimeValue;


# NetIQ::AMSDK::NQTimeValue::new
#
# Constructs a new NQTimeValue instance.  The value passed in should be a
# string in the format "hh:mm:ss".
#
# Parameters:
#   $value - The time value, formatted as hh:mm:ss
#
# Returns:
#   A blessed reference to a new NQTimeValue object
#
sub new
{
    my $proto = shift;
    my $value = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQTimeValue::new",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQTimeValue::new",
        "value",
        $value,
        "SCALAR",
        0);

    my $class = ref($proto) || $proto;

    NetIQ::AMSDK::NQTimeValue::ValidateValue($value);

    my $self =
    {
        _NQTimeValue => TimeValue_new($value),
        _Delete      => 1,
    };

    return bless($self, $class);
}


# NetIQ::AMSDK::NQTimeValue::DESTROY
#
# Destroys a NQTimeValue object.  This method is called implicitly when
# the NQTimeValue object goes out of scope and is no longer referenced.
#
# Parameters:
#   None
#
# Returns:
#   undef
#
sub DESTROY
{
    my $self = shift;

    if ($self->{_Delete}) {
        $self->{_Delete} = 0;
        TimeValue_delete($self->{_NQTimeValue});
    }
}


# NetIQ::AMSDK::NQTimeValue::SetValue
#
# Sets the value associated with this object.
#
# Parameters:
#   $value - The time value, in the format hh:mm:ss
#
# Returns:
#   undef
#
sub SetValue
{
    my $self  = shift;
    my $value = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQTimeValue::SetValue",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQTimeValue::SetValue",
        "value",
        $value,
        "SCALAR",
        1);

    my $_self = $self->{_NQTimeValue};

    NetIQ::AMSDK::NQTimeValue::ValidateValue($value);

    return TimeValue_SetValue($_self, $value);
}


# NetIQ::AMSDK::NQTimeValue::GetHourMinSec
#
# Gets a three element array containing the hours, minutes, and seconds.
#
# Parameters:
#   None
#
# Returns:
#   An array containing the hours, minutes, and seconds
#
sub GetHourMinSec
{
    my $self = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQTimeValue::GetHourMinSec",
        scalar(@_),
        0);

    my $_self = $self->{_NQTimeValue};

    my $arrayRef = TimeValue_GetValue($_self);

    return defined($arrayRef) ? @$arrayRef : ();
}


# NetIQ::AMSDK::NQTimeValue::AsString
#
# Gets the value associated with this object, in hh:mm:ss notation
#
# Parameters:
#   None
#
# Returns:
#   The time value, a string in hh:mm:ss format
#
sub AsString
{
    my $self  = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQTimeValue::AsString",
        scalar(@_),
        0);

    my $_self = $self->{_NQTimeValue};

    return TimeValue_AsString($_self);
}


# NetIQ::AMSDK::NQTimeValue::ValidateValue
#
# Internal (non-API) function for validating a value.
#
# Parameters:
#   $value - The time value, as a count of seconds, or hh:mm:ss
#
# Returns:
#   If the value is valid, returns normally; if the value is invalid,
#   this function calls "die", and thus never returns
#
sub ValidateValue
{
    my $value = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQTimeValue::ValidateValue",
        scalar(@_),
        1);

    if ($value =~ /^(\d{2}):(\d{2}):(\d{2})$/) {
        if ($1 > 23 || $2 > 59 || $3 > 59) {
            my $badValue = $1 > 23 ? $1 : $2 > 59 ? $2 : $3;
            die NetIQ::AMSDK::Exception->new("AssertionFailed",
                    "Invalid component ($badValue) in time $value");
        }
    }
    elsif ($value !~ /^\d+$/ || $value >= (24*60*60)) {
        die NetIQ::AMSDK::Exception->new("AssertionFailed",
                "Invalid time value: $value is not in the range [0,86399]");
    }
}


################################################################################
#
# Package NetIQ::AMSDK::NQDateTimeValue
#
################################################################################
package NetIQ::AMSDK::NQDateTimeValue;


# NetIQ::AMSDK::NQDateTimeValue::new
#
# Constructs a new NQDateTimeValue instance.  The value passed in should be
# either a 32-bit unsigned integer representing the number of seconds since
# January 1, 1970, or a string with the format, "YYYY-MM-DD hh:mm:ss".
#
# Parameters:
#   $dateTime - The time value, as a count of seconds, or "YYYY-MM-DD hh:mm:ss"
#
# Returns:
#   A blessed reference to a new NQDateTimeValue object
#
sub new
{
    my $proto = shift;
    my $dateTime = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQDateTimeValue::new",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQDateTimeValue::new",
        "dateTime",
        $dateTime,
        "SCALAR",
        0);

    my $class = ref($proto) || $proto;

    NetIQ::AMSDK::NQDateTimeValue::ValidateValue($dateTime);

    my $self =
    {
        _NQDateTimeValue => DateTimeValue_new($dateTime),
        _Delete          => 1,
    };

    return bless($self, $class);
}


# NetIQ::AMSDK::NQDateTimeValue::DESTROY
#
# Destroys a NQDateTimeValue object.  This method is called implicitly when
# the NQDateTimeValue object goes out of scope and is no longer referenced.
#
# Parameters:
#   None
#
# Returns:
#   undef
#
sub DESTROY
{
    my $self = shift;

    if ($self->{_Delete}) {
        $self->{_Delete} = 0;
        DateTimeValue_delete($self->{_NQDateTimeValue});
    }
}


# NetIQ::AMSDK::NQDateTimeValue::SetValue
#
# Sets the value associated with this object.
#
# Parameters:
#   $dateTime - The time value, as a count of seconds, or "YYYY-MM-DD hh:mm:ss"
#
# Returns:
#   undef
#
sub SetValue
{
    my $self  = shift;
    my $dateTime = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQDateTimeValue::SetValue",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQDateTimeValue::SetValue",
        "dateTime",
        $dateTime,
        "SCALAR",
        1);

    my $_self = $self->{_NQDateTimeValue};

    NetIQ::AMSDK::NQDateTimeValue::ValidateValue($dateTime);

    return DateTimeValue_SetValue($_self, $dateTime);
}


# NetIQ::AMSDK::NQDateTimeValue::GetSecondsSinceEpoch
#
# Gets the value associated with this object, as the number of seconds
# since midnight, January 1, 1970.
#
# Parameters:
#   None
#
# Returns:
#   The time value, expressed as seconds since midnight, January 1, 1970
#
sub GetSecondsSinceEpoch
{
    my $self = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQDateTimeValue::GetSecondsSinceEpoch",
        scalar(@_),
        0);

    my $_self = $self->{_NQDateTimeValue};

    return DateTimeValue_GetValue($_self);
}


# NetIQ::AMSDK::NQDateTimeValue::AsString
#
# Gets the value associated with this object, in "YYYY-MM-DD hh:mm:ss" format.
#
# Parameters:
#   None
#
# Returns:
#   The time value, a string in "YYYY-MM-DD hh:mm:ss" format
#
sub AsString
{
    my $self  = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQDateTimeValue::AsString",
        scalar(@_),
        0);

    my $_self = $self->{_NQDateTimeValue};

    return DateTimeValue_AsString($_self);
}


# NetIQ::AMSDK::NQDateTimeValue::ValidateValue
#
# Internal (non-API) function for validating a value.
#
# Parameters:
#   $value - The time value, as a count of seconds, or "YYYY-MM-DD hh:mm:ss"
#
# Returns:
#   If the value is valid, returns normally; if the value is invalid,
#   this function calls "die", and thus never returns
#
sub ValidateValue
{
    my $value = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQDateTimeValue::ValidateValue",
        scalar(@_),
        1);

    if ($value =~ /^(\d{4})-(\d{2})-(\d{2}) (\d{2}):(\d{2}):(\d{2})$/) {
        if ($2 > 12 || $3 > 31 || $4 > 23 || $5 > 59 || $6 > 59) {
            my $badValue = $2 > 12 ? $2 : $3 > 31 ? $3
                         : $4 > 23 ? $4 : $5 > 59 ? $5 : $6;
            die NetIQ::AMSDK::Exception->new("AssertionFailed",
                    "Invalid component ($badValue) in time $value");
        }
    }
    elsif ($value !~ /^\d+$/) {
        die NetIQ::AMSDK::Exception->new("AssertionFailed",
                "Invalid time value: $value");
    }
}


################################################################################
#
# Package NetIQ::AMSDK::NQCounter64Value
#
################################################################################
package NetIQ::AMSDK::NQCounter64Value;


# NetIQ::AMSDK::NQCounter64Value::new
#
# Constructs a new NQCounter64Value instance.
#
# Parameters:
#   $highOrderWord - The high order word of the 64 bit unsigned integer
#   $lowOrderWord  - The low order word of the 64 bit unsigned integer
#
# Returns:
#   A blessed reference to a new NQCounter64Value object
#
sub new
{
    my $proto = shift;
    my $highOrderWord = $_[0];
    my $lowOrderWord  = $_[1];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQCounter64Value::new",
        scalar(@_),
        2);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQCounter64Value::new",
        "highOrderWord",
        $highOrderWord,
        "INTEGER",
        0);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQCounter64Value::new",
        "lowOrderWord",
        $lowOrderWord,
        "INTEGER",
        0);

    my $class = ref($proto) || $proto;

    my $self =
    {
        _NQCounter64Value => Counter64Value_new($highOrderWord, $lowOrderWord),
        _Delete           => 1,
    };

    return bless($self, $class);
}


# NetIQ::AMSDK::NQCounter64Value::DESTROY
#
# Destroys a NQCounter64Value object.  This method is called implicitly when
# the NQCounter64Value object goes out of scope and is no longer referenced.
#
# Parameters:
#   None
#
# Returns:
#   undef
#
sub DESTROY
{
    my $self = shift;

    if ($self->{_Delete}) {
        $self->{_Delete} = 0;
        Counter64Value_delete($self->{_NQCounter64Value});
    }
}


# NetIQ::AMSDK::NQCounter64Value::SetValue
#
# Sets the value associated with this object.
#
# Parameters:
#   $highOrderWord - The high order word of the 64 bit unsigned integer
#   $lowOrderWord  - The low order word of the 64 bit unsigned integer
#
# Returns:
#   undef
#
sub SetValue
{
    my $self  = shift;
    my $highOrderWord = $_[0];
    my $lowOrderWord  = $_[1];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQCounter64Value::SetValue",
        scalar(@_),
        2);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQCounter64Value::SetValue",
        "highOrderWord",
        $highOrderWord,
        "INTEGER",
        0);

    NetIQ::AMSDK::Util::ValidateParameter(
        2,
        "NQCounter64Value::SetValue",
        "lowOrderWord",
        $lowOrderWord,
        "INTEGER",
        0);

    Counter64Value_SetValue($self->{_NQCounter64Value}, $highOrderWord, $lowOrderWord);
}


# NetIQ::AMSDK::NQCounter64Value::SetValueFromString
#
# Sets the value associated with this object.
#
# Parameters:
#   $value - The 64 bit unsigned integer as a string
#
# Returns:
#   undef
#
sub SetValueFromString
{
    my $self  = shift;
    my $value = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQCounter64Value::SetValueFromString",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQCounter64Value::SetValueFromString",
        "value",
        $value,
        "INTEGER",
        0);

    Counter64Value_SetValueFromString($self->{_NQCounter64Value}, $value);
}


# NetIQ::AMSDK::NQCounter64Value::AsString
#
# Returns a string representation of the 64 bit unsigned integer
#
# Parameters:
#   None
#
# Returns:
#   A string representation of the 64 bit unsigned integer
#
sub AsString
{
    my $self  = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQCounter64Value::AsString",
        scalar(@_),
        0);

    return Counter64Value_AsString($self->{_NQCounter64Value});
}


# NetIQ::AMSDK::NQCounter64Value::AsDouble
#
# Returns the 64 bit unsigned integer converted to a double
# (some precision may be lost)
#
# Parameters:
#   None
#
# Returns:
#   The 64 bit unsigned integer converted to a double
#
sub AsDouble
{
    my $self  = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQCounter64Value::AsDouble",
        scalar(@_),
        0);

    return Counter64Value_AsDouble($self->{_NQCounter64Value});
}


# NetIQ::AMSDK::NQCounter64Value::GetHighOrderWord
#
# Returns the high order word of the 64 bit unsigned integer
#
# Parameters:
#   None
#
# Returns:
#   The high order word of the 64 bit unsigned integer
#
sub GetHighOrderWord
{
    my $self  = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQCounter64Value::GetHighOrderWord",
        scalar(@_),
        0);

    return Counter64Value_GetHighOrderWord($self->{_NQCounter64Value});
}


# NetIQ::AMSDK::NQCounter64Value::GetLowOrderWord
#
# Returns the low order word of the 64 bit unsigned integer
#
# Parameters:
#   None
#
# Returns:
#   The low order word of the 64 bit unsigned integer
#
sub GetLowOrderWord
{
    my $self  = shift;

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQCounter64Value::GetLowOrderWord",
        scalar(@_),
        0);

    return Counter64Value_GetLowOrderWord($self->{_NQCounter64Value});
}


# NetIQ::AMSDK::NQCounter64Value::Equals
#
# Determines if two 64 bit unsigned integers are equal
#
# Parameters:
#   $other - A reference to the other 64 bit unsigned integer
#
# Returns:
#   1 if they are equal, otherwise 0
#
sub Equals
{
    my $self  = shift;
    my $other = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQCounter64Value::Equals",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQCounter64Value::Equals",
        "other",
        $other,
        "NetIQ::AMSDK::NQCounter64Value",
        0);

    return Counter64Value_Equals($self->{_NQCounter64Value}, $other->{_NQCounter64Value});
}


# NetIQ::AMSDK::NQCounter64Value::LessThan
#
# Determines if this 64 bit unsigned integer is less than another 
#
# Parameters:
#   $other - A reference to the other 64 bit unsigned integer
#
# Returns:
#   1 if it is less than, otherwise 0
#
sub LessThan
{
    my $self  = shift;
    my $other = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQCounter64Value::LessThan",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQCounter64Value::LessThan",
        "other",
        $other,
        "NetIQ::AMSDK::NQCounter64Value",
        0);

    return Counter64Value_LessThan($self->{_NQCounter64Value}, $other->{_NQCounter64Value});
}


# NetIQ::AMSDK::NQCounter64Value::GreaterThan
#
# Determines if this 64 bit unsigned integer is greater than another 
#
# Parameters:
#   $other - A reference to the other 64 bit unsigned integer
#
# Returns:
#   1 if it is greater than, otherwise 0
#
sub GreaterThan
{
    my $self  = shift;
    my $other = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQCounter64Value::GreaterThan",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQCounter64Value::GreaterThan",
        "other",
        $other,
        "NetIQ::AMSDK::NQCounter64Value",
        0);

    return Counter64Value_GreaterThan($self->{_NQCounter64Value}, $other->{_NQCounter64Value});
}


# NetIQ::AMSDK::NQCounter64Value::Subtract
#
# Subtracts another 64 bit unsigned integer from this value
#
# Parameters:
#   $other - A reference to the other 64 bit unsigned integer
#
# Returns:
#   undef
#
sub Subtract
{
    my $self  = shift;
    my $other = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQCounter64Value::Subtract",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQCounter64Value::Subtract",
        "other",
        $other,
        "NetIQ::AMSDK::NQCounter64Value",
        0);

    Counter64Value_Subtract($self->{_NQCounter64Value}, $other->{_NQCounter64Value});
}


# NetIQ::AMSDK::NQCounter64Value::Add
#
# Adds another 64 bit unsigned integer to this value
#
# Parameters:
#   $other - A reference to the other 64 bit unsigned integer
#
# Returns:
#   undef
#
sub Add
{
    my $self  = shift;
    my $other = $_[0];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "NQCounter64Value::Add",
        scalar(@_),
        1);

    NetIQ::AMSDK::Util::ValidateParameter(
        1,
        "NQCounter64Value::Add",
        "other",
        $other,
        "NetIQ::AMSDK::NQCounter64Value",
        0);

    Counter64Value_Add($self->{_NQCounter64Value}, $other->{_NQCounter64Value});
}


################################################################################
#
# Package NetIQ::AMSDK::Exception
#
################################################################################
package NetIQ::AMSDK::Exception;


# NetIQ::AMSDK::Exception::new
#
# Constructs a new Exception instance.
#
# Parameters:
#   $type    - A string indicating the type of exception
#   $details - A string expressing details of the exception
#
# Returns:
#   A blessed reference to a new Exception object
#
sub new
{
    my $proto   = shift;
    my $type    = $_[0];
    my $details = $_[1];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "Exception::new",
        scalar(@_),
        2);

    my $class = ref($proto) || $proto;

    my $self =
    {
        Type            => $type,
        Details         => $details,
        CallStack       => GetCallStack(),
        OccurrenceTime  => time(),
    };

    return bless($self, $class);
}


# NetIQ::AMSDK::Exception::GetCallStack
#
# Gets a readable string showing the call stack at the point this method
# is called.
#
# Parameters:
#   None
#
# Returns:
#   undef
#
sub GetCallStack
{
    NetIQ::AMSDK::Util::ValidateParameterCount(
        "Exception::GetCallStack",
        scalar(@_),
        0);

    my $callStack = "CallStack:\n";

    my ($package, $filename, $line, $subroutine);
    my $i = 1;
    while (($package, $filename, $line, $subroutine) = caller($i++)) {
        my @path = split("/", $filename);
        $filename = $path[$#path];
        $callStack .= "        $subroutine called at $filename line $line\n";
    }

    return $callStack;
}


################################################################################
#
# Package NetIQ::AMSDK::Util
#
################################################################################
package NetIQ::AMSDK::Util;


# NetIQ::AMSDK::Util::ValidateParameterCount
#
# Verifies that the number of arguments passed to a method is correct.
#
# Parameters:
#   $method     - The name of the method that this parameter was passed to
#   $paramCount - The number of parameters that were passed to this method
#   $minCount   - The minimum number of actual parameters for this method
#   $maxCount   - The maximum number of actual parameters for this method
#
# Returns:
#   If the parameter count is valid, this method returns normally; if an
#   error is detected, an exception is thrown (e.g., "die" is called).
#
sub ValidateParameterCount
{
    my $method     = $_[0];
    my $paramCount = $_[1];
    my $minCount   = $_[2];
    my $maxCount   = $_[3];

    $maxCount = $minCount if ! defined($maxCount);

    if ($paramCount < $minCount || $paramCount > $maxCount) {
        if ($minCount == $maxCount) {
            die NetIQ::AMSDK::Exception->new("AssertionFailed",
                "Method $method takes $minCount arguments (not $paramCount)");
        }
        else {
            die NetIQ::AMSDK::Exception->new("AssertionFailed",
                "Method $method takes between $minCount and $maxCount "
                                       . "arguments (not $paramCount)");
        }
    }
}


# NetIQ::AMSDK::Util::ValidateParameter
#
# Verifies that a parameter value is appropriate.
#
# Parameters:
#   $index    - The (1-based) index of the parameter in the parameter list
#   $method   - The name of the method that this parameter was passed to
#   $param    - The name of the parameter
#   $value    - The value of the parameter
#   $type     - The expected type of the parameter
#   $required - True if this is a required parameter, false otherwise
#
# Returns:
#   If the parameter value is valid, this method returns normally; if an
#   error is detected, an exception is thrown (e.g., "die" is called).
#
sub ValidateParameter
{
    my $index    = $_[0];
    my $method   = $_[1];
    my $param    = $_[2];
    my $value    = $_[3];
    my $type     = $_[4];
    my $required = $_[5];

    NetIQ::AMSDK::Util::ValidateParameterCount(
        "Util::ValidateParameter",
        scalar(@_),
        6);

    my $ref = ref($value);

    if (! defined($value) && $required) {
        die NetIQ::AMSDK::Exception->new("AssertionFailed",
            "Parameter $index ($param) to $method is missing or undefined");
    }
    elsif (defined($value)) {
        if ($type eq "ANYTHING") {
            # Nothing to check here -- we allow anything.
        }
        elsif ($type eq "STRING" || $type eq "SCALAR") {
            if ($ref) {
                die NetIQ::AMSDK::Exception->new("AssertionFailed",
                    "Parameter $index ($param) to $method must be a $type");
            }
        }
        elsif ($type eq "INTEGER") {
            if ($ref) {
                die NetIQ::AMSDK::Exception->new("AssertionFailed",
                    "Parameter $index ($param) to $method must be an $type");
            }
            if ($value !~ /^\d+$/) {
                die NetIQ::AMSDK::Exception->new("AssertionFailed",
                    "Parameter $index ($param) to $method must be an $type");
            }
        }
        elsif ($type eq "FLOAT") {
            if ($ref) {
                die NetIQ::AMSDK::Exception->new("AssertionFailed",
                    "Parameter $index ($param) to $method must be a $type");
            }
            if ($value !~ m/^-?(?:\d+(?:\.\d*)?|\.\d+)(?:e[+-]?\d+)?$/i) {
                die NetIQ::AMSDK::Exception->new("AssertionFailed",
                    "Parameter $index ($param) to $method must be a $type");
            }
        }
        else {
            if ($ref ne $type) {
                die NetIQ::AMSDK::Exception->new("AssertionFailed",
                    "Parameter $index ($param) to $method must be a $type REF");
            }
        }
    }
}


################################################################################
#
# Package NetIQ::AMSDK
#
################################################################################
package NetIQ::AMSDK;


# NetIQ::AMSDK::TestValue
#
# This method is for use in testing conversion of Perl scalars to NQValue
# types, and vice-versa.  It is useful ONLY for testing, and should not
# be called by a real Knowledge Script or Managed Object (MO).
#
# Parameters:
#   $value - The Perl scalar value to convert to an NQValue and back again
#
# Returns:
#   The value, after being converted to an NQValue and then back again to a
#   Perl scalar.  If conversion is successful (which it always should be),
#   the value returned should be equal in all ways to the value passed in.
#
sub TestValue
{
    my $value = $_[0];

    return Value_Test($value);
}


@@PM_CODE@@

1;      # This MUST be the last Perl statement in this module

__END__

