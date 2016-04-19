<PROLOGUE>
<![CDATA[
'### Copyright (c) 2001 NetIQ Corp. All rights reserved.
'### 
'### UNIX_HTTPHealth
'### Checks whether the HTTP port is working properly.
'###

'$Revision: 2 $


]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name></Name>
  <Desc>Connects to the specified HTTP servers and sends a request.</Desc>
  <Version>
    <AppManID>6.5</AppManID>
    <KSVerID>1.0</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>1</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>0</Platform>
  <OptionExplicit>0</OptionExplicit>
</KSID>

<ObjType fullpath="0" dropfolderlist="0" styleversion="3">
  <Type name="UNIX_MachineFolder"></Type>
</ObjType>

<Schedule>
  <Default type="interval" runmode="sched">
    <Interval>
      <Hour>0</Hour>
      <Minute>5</Minute>
      <Second>0</Second>
    </Interval>
  </Default>
  <Allowed>
    <RunOnce>1</RunOnce>
    <IntervalIter>1</IntervalIter>
    <Daily>1</Daily>
    <Weekly>1</Weekly>
    <Monthly>1</Monthly>
  </Allowed>
</Schedule>

<DataSrc></DataSrc>

<Parameter>
  <Desc>supported on:  [ALL UNIX PLATFORMS]
Monitors the list of HTTP servers and raises an event if the HTTP server does not respond to a simple request.</Desc>
  <Param name="$Do_event">
    <Desc>Event? (y/n)</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Unit></Unit>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$Do_OkEvent">
    <Desc>Event if request page does not return status of 200? (y/n)</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Unit></Unit>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$Do_data">
    <Desc>Collect data? (y/n)</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Unit></Unit>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$AddressList">
    <Desc>Web server address list (separated by commas and no spaces)</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>1000</Size>
    <Range></Range>
    <Unit></Unit>
    <Value>www.foreshow.com.tw</Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$Html_page">
    <Desc>Enter the HTML page from the website</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>index.html</Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$Severity">
    <Desc>Event severity level</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>8</Value>
    <Unit>SevLevel</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$Akpid">
    <Desc>Action Taken</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>AKP_NULL</Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<AdvanceConfig></AdvanceConfig>

<ScriptDef>
  <Script language="perl">
<![CDATA[# begin main script

use strict;
use NetIQ::Nqext;
use IO::Socket;

our $resmsg;
our @address_array;
our $address;
my $connection;
our $datavalue;
our $line;
our $idx;

format_list($AddressList);

$resmsg = "UNIX_MachineFolder = $UNIX_MachineFolder";

if ($AddressList eq ''){
	NetIQ::Nqext::CreateEvent($Severity, "The supplied address list is empty", 
		$Akpid, $resmsg, 0, 
		"Enter a list of addresses separated by a comma. E.g. www.netiq.com,www.microsoft.com", 
		"", 0, 0);
}

$idx = 0;
@address_array = split (',',$AddressList);
foreach $address (@address_array){
	$datavalue = 100;
	$idx++;
	
	if ($address eq '')	{
		NetIQ::Nqext::CreateEvent($Severity, "Empty address supplied", 
			$Akpid, $resmsg, 0, 
			"The supplied address, $address, is invalid. Enter a list of addresses separated by a comma. E.g. www.netiq.com,www.microsoft.com", 
			"", 0, 0);
		next;
	}

	# Create a socket connection to the specified address	
	$connection = IO::Socket::INET->new (Proto => "tcp",
		PeerAddr => $address,
		PeerPort => "http(80)");

	unless ($connection)	{
		NetIQ::Nqext::CreateEvent($Severity, "Failed to connect to HTTP server $address", 
			$Akpid, $resmsg, 0, 
			"Failed to connect to HTTP server $address", 
			"", 0, 0);

		if ($Do_data eq "y")		{
			NetIQ::Nqext::CreateData($idx . "$address", "HTTP health for $address", "", 
				$resmsg, 0, "", 0);
		}

		next;
	}

	# Send a head command to the specified address to see if it is a valid web server
	$connection->autoflush (1);
	print $connection "HEAD /$Html_page HTTP/1.0\n\n";

	while (<$connection>)
	{
		# Need to remove the ^M character because it doesn't display too well in the
		# operator console.
		s/\cM//;
		$line .= $_;
	}
	
	unless ($line)	{
		if ($Do_event eq "y")		{
			NetIQ::Nqext::CreateEvent($Severity, "Failed to connect to HTTP server $address", 
				$Akpid, $resmsg, 0, 
				"Failed to connect to HTTP server $address", 
				"", 0, 0);
		}
		$datavalue = 0;
	}
	else
	{
		if ($line !~ /HTTP\/1\.1 200/)
		{
			if ($Do_OkEvent eq "y")
			{
				NetIQ::Nqext::CreateEvent($Severity, "Bad page, $Html_page, for $address", 
					$Akpid, $resmsg, 0, 
					"This job successfully connected to HTTP server $address, however, the requested page, $Html_page, returned: \n$line", 
					"", 0, 0);
			}
		}
	}
	
	if ($Do_data eq "y")	{
		NetIQ::Nqext::CreateData($idx . "$address", "HTTP health for $address", "", 
			$resmsg, $datavalue, "", 0);
	}

	close ($connection);
}

### End main script


# get rid of extraneous commas, extra whitespaces, etc.
sub format_list {
	my ($input) = @_;
	$input =~ s/\s+,/,/g;
	$input =~ s/,\s+/,/g;
	$input =~ s/^\s+//g;
	$input =~ s/\s+$//g;
	$input =~ s/,+/,/g;
	$input =~ s/^,//g;
	$input =~ s/,$//g;
	chomp($input);
	$_[0] = $input;
}









]]>
</Script>
</ScriptDef>

