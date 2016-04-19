# This file contains the common stub functions for the Unix agent callback.
# Prepend the contents of this file to the AM Perl script.
# You will also need to comment out the use NetIQ::Nqext statement
# before running the script on the command line.
# Any function calls to Nqext will be printed out to the console.


package NetIQ::Nqext;

sub AbortScript
{
	my ($objlist, $abortmsg, $sev, $raise_err) = @_;
	
	print "Callback function AbortScript:\n";
	print "	objlist = $objlist\n";
	print "	abortmsg = $abortmsg\n";
	if (defined $sev)
	{
		print "	sev = $sev\n";
	}
	if (defined $raise_err)
	{
		print "	raise_err = $raise_err\n";
	}
	print "\n";
}

sub CounterValue
{
	my ($object, $counter, $instance) = @_;
	my $retval;
	
	# return value
	$retval = 100;
	
	print "Callback function CounterValue:\n";
	print "	object = $object\n";
	print "	counter = $counter\n";
	print "	instance = $instance\n";
	print "Return Value = $retval\n";
	print "\n";
	
	return $retval;
}

sub CreateData
{
	my ($streamid, $legend, $dynaleg, $objlist, 
		$val, $agentmsg, $msgtype, $schema, 
		$loglimit, $lowwm, $hiwm, $deletefile) = @_;

	print "Callback function CreateData:\n";
	print "	streamid = $streamid\n";
	print "	legend = $legend\n";
	print "	dynaleg = $dynaleg\n";
	print "	objlist = $objlist\n";
	print "	val = $val\n";
	print "	agentmsg = $agentmsg\n";
	print "	msgtype = $msgtype\n";
	if (defined $schema)
	{
		print "	schema = $schema\n";
	}
	if (defined $loglimit)
	{
		print "	loglimit = $loglimit\n";
	}
	if (defined $lowwm)
	{
		print "	lowwm = $lowwm\n";
	}
	if (defined $hiwm)
	{
		print "	hiwm = $hiwm\n";
	}
	if (defined $deletefile)
	{
		print "	deletefile = $deletefile\n";
	}
	print "\n";
}

sub CreateEvent
{
	my ($sev, $evtmsg, $akp, $obj, $val,
		$agentmsg, $evtsrc, $evtid, $msgtype, $deletefile) = @_;
		
	print "Callback function CreateEvent:\n";
	print "	sev = $sev\n";
	print "	evtmsg = $evtmsg\n";
	print "	akp = $akp\n";
	print "	obj = $obj\n";
	print "	val = $val\n";
	print "	agentmsg = $agentmsg\n";
	print "	evtsrc = $evtsrc\n";
	print "	evtid = $evtid\n";
	print "	msgtype = $msgtype\n";
	if (defined $deletefile)
	{
		print "	deletefile = $deletefile\n";
	}
	print "\n";
}

sub ExecCmd
{
	my ($cmd, $flag) = @_;
	my $retval;
	
	# Return value
	$retval = "Result";
	
	print "Callback function ExecCmd:\n";
	print "	cmd = $cmd\n";
	if (defined $flag)
	{
		print "	flag = $flag\n";
	}
	print "Return Value = $retval\n";
	print "\n";
	
	return $retval;
}

sub ExportData
{
	my ($name, $value) = @_;
	
	print "Callback function ExportData:\n";
	print "	name = $name\n";
	print "	value = $value";
	print "\n";
}

sub ExportHugeData_pl
{
	my ($name, $value) = @_;
	
	print "Callback function ExportHugeData_pl:\n";
	print "	name = $name\n";
	print "	value = $value";
	print "\n";
}

sub GetJobID
{
	my $retval;
	
	# Return value
	$retval = 1;
	
	print "Callback function GetJobID:\n";
	print "Return Value = $retval\n";
	print "\n";
	
	return $retval;
}

sub GetMachName
{
	my $retval;
	
	# Return value
	$retval = "MachineName";
	
	print "Callback function GetMachName:\n";
	print "Return Value = $retval\n";
	print "\n";
	
	return $retval;
}

sub GetMSFqdn
{
	my $retval;
	
	# Return value
	$retval = "Machine.domain.com";
	
	print "Callback function GetMSFqdn:\n";
	print "Return Value = $retval\n";
	print "\n";
	
	return $retval;
}

sub GetQdbId
{
	my $retval;
	
	# Return value
	$retval = "e50394dd-75bd-4762-92e5-62bdc874d971";
	
	print "Callback function GetQdbId:\n";
	print "Return Value = $retval\n";
	print "\n";
	
	return $retval;
}

sub GetScriptInterval
{
	my $retval;
	
	# Return value
	$retval = 10;
	
	print "Callback function GetScriptInterval:\n";
	print "Return Value = $retval\n";
	print "\n";
	
	return $retval;
}

sub GetSecurityContext
{
	my ($label, $sublabel) = @_;
	my ($retval1, $retval2, $retval3);
	
	# Return value
	$retval1 = "val1";
	$retval2 = "val2";
	$retval3 = "val3";
	
	print "Callback function GetSecurityContext:\n";
	print "	label = $label\n";
	print "	sublabel = $sublabel\n";
	print "Return array = ($retval1, $retval2, $retval3)\n";
	print "\n";
	
	return ($retval1, $retval2, $retval3);
}

sub GetTempFileName
{
	my ($path, $prefix, $uniqid) = @_;
	my $retval;
	
	# Return Value
	$retval = $path . $prefix . $uniqid;
	
	print "Callback function GetSecurityContext:\n";
	print "	path = $path\n";
	print "	prefix = $prefix\n";
	print "	uniqid = $uniqid\n";
	print "\n";
	
	return $retval;
}

sub GetVersion
{
	my $retval;
	
	# Return value
	$retval = "2.0";
	
	print "Callback function GetVersion:\n";
	print "Return Value = $retval\n";
	print "\n";
	
	return $retval;
}

sub ImportData
{
	my ($name) = @_;
	my $retval;
	
	# Return value
	$retval = "data";
	
	print "Callback function ImportData:\n";
	print "	name = $name\n";
	print "Return Value = $retval\n";
	print "\n";
	
	return $retval;
}

sub ImportHugeData_pl
{
	my ($name) = @_;
	my $retval;
	
	# Return value
	$retval = "huge data";
	
	print "Callback function ImportHugeData_pl:\n";
	print "	name = $name\n";
	print "Return Value = $retval\n";
	print "\n";

	return $retval;
}

sub IterationCount
{
	my $retval;
	
	# Return value
	$retval = 1;
	
	print "Callback function IterationCount:\n";
	print "Return Value = $retval\n";
	print "\n";
	
	return $retval;
}

sub WriteLog
{
	my ($severity, $funcname, $message) = @_;
	
	print "Callback function WriteLog:\n";
	print "	severity = $severity\n";
	print "	funcname = $funcname\n";
	print "	message = $message\n";
	print "\n";
}

package Main;

