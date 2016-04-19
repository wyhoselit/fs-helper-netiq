#-------------------------------------------------------------------------------
#
#  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
#
#-------------------------------------------------------------------------------

package Test::Util;

use strict;

our($BaseMO);

sub SetBaseMO
{
    my $baseMO = $_[0];

    $BaseMO = $baseMO;
}


sub HandleException
{
    my $method = $_[0];
    my $regexp = $_[1];

    my $exception = $@ if ref($@) eq "NetIQ::AMSDK::Exception";
    my $details = $exception ? ($exception->{Type}.$exception->{Details}) : $@;

    my $status = 1;

    if ($@) {
        if (! $regexp || $details !~ /$regexp/) {
            TraceException($method);
            $status = 0;
        }
    }
    elsif ($regexp) {
        TraceException($method);
        $status = 0;
    }

    return $status;
}


sub TraceException
{
    my $method = $_[0];

    if ($@) {
        my $details = $@;
        if (ref($@) eq "NetIQ::AMSDK::Exception") {
            $details = "Type:           $@->{Type}\n"
                     . "Details:        $@->{Details}\n"
                     . "OccurrenceTime: $@->{OccurenceTime}\n"
                     . "CallStack:      $@->{CallStack}";
        }

	if ($BaseMO) {
	    $BaseMO->LogInfo("An unexpected exception occurred in $method:\n\n"
							       . "$details\n\n");
	}
	else {
	    print "An unexpected exception occurred in $method:\n\n"
						    . "$details\n\n";
	}
    }
    else {
	if ($BaseMO) {
	    $BaseMO->LogInfo("An expected exception did NOT occur in $method\n\n");
	}
	else {
	    print "An expected exception did NOT occur in $method\n\n";
	}
    }
}


sub ToString
{
    my $thing  = $_[0];
    my $indent = $_[1];

    my $string = "";

    $indent += 2;

    $thing = $$thing while ref($thing) eq "REF";

    if (ref($thing) eq "") {
        $string .= (" " x $indent) .
                   (defined($thing) ? $thing : "(undef)") . "\n";
    }
    elsif (ref($thing) eq "ARRAY") {
        for my $elem (@$thing) {
            $string .= ToString($elem, 0);
        }
    }
    else {
        $string = ($indent > 2 ? "\n" : "") . (" " x $indent) . "{\n";
        my $maxLength = 0;
        my @keys = sort(keys(%$thing));
        for my $key (@keys) {
            my $length = length($key);
            $maxLength = $length if $length > $maxLength;
        }
        for my $key (@keys) {
            my $spaces = $maxLength - length($key);
            $string .= (" " x $indent) . "$key => " . (" " x $spaces);
            $string .= ToString($thing->{$key}, $indent+2);
        }
        $string .= (" " x $indent) . "}\n";
    }

    return $string;
}

sub PrintDebug
{
    my $id    = $_[0];
    my $thing = $_[1];

    print STDOUT "Results for [$id]\n";
    print STDOUT ToString($thing), "\n";
}


sub PrintException
{
    my $id = $_[0];

    if ($@) {
        PrintDebug("Exception: $id", $@);
    }
}

1;

__END__

sub PrintDebug
{
    my $id     = $_[0];
    my $thing  = $_[1];
    my $indent = $_[2];

    print "Results for [$id]\n" if $id;

    $indent += 2;

    $thing = $$thing while ref($thing) eq "REF";

    if (ref($thing) eq "") {
        print STDOUT (" " x $indent),
                     (defined($thing) ? $thing : "(undef)"), "\n";
    }
    elsif (ref($thing) eq "HASH") {
        for my $key (sort(keys(%$thing))) {
            print STDOUT (" " x $indent), "$key: ";
            PrintDebug(0, $thing->{$key}, 0);
        }
    }
    elsif (ref($thing) eq "ARRAY") {
        for my $elem (@$thing) {
            PrintDebug(0, $elem, 0);
        }
    }
    elsif (ref($thing) eq "AMSDK::Exception") {
        for my $key (sort(keys(%$thing))) {
            print STDOUT (" " x $indent), "$key: ";
            PrintDebug(0, $thing->{$key}, $indent+2);
        }
    }
    else {
        for my $key (sort(keys(%$thing))) {
            print STDOUT (" " x $indent), "$key: ";
            PrintDebug(0, $thing->{$key}, $indent+2);
        }
    }

    print STDOUT "\n" if $id;
}

1;
