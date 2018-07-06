<KSID>
  <Type>Discovery</Type>
  <Name>Discovery_NetworkDevice</Name>
  <Desc>Discovers network devices via a proxy.</Desc>
  <Version>
    <AppManID>7.5.64.0</AppManID>
    <KSVerID>1.1</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>0</OptionExplicit>
  <OriginKSName></OriginKSName>
</KSID>

<ObjType fullpath="0" dropfolderlist="0" styleversion="3">
  <Type name="NT_MachineFolder"></Type>
</ObjType>

<Schedule>
  <Default type="runonce" runmode="sched"></Default>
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
  <Desc>Discovers network devices: routers, switches, gateways, etc. You can specify a comma-separated list of network devices to discover, a range of IP addresses, a gateway router for auto-discovery, or the name of a file that contains device names on separate lines. Specify at least one remote computer. Because only one computer should act as a proxy for a given network device, drop this script on only one computer at a time. You must update Security Manager with SNMP version and security information (community string for SNMPv1/v2; user, context, authentication and encryption for SNMPv3) before you can discover network devices.</Desc>
  <Param name="FOLDER_AUTO">
    <Desc>Auto Discovery</Desc>
    <Type>String</Type>
    <Size>128</Size>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DEFAULT_GATEWAY">
    <Desc>Default gateway router</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>1000</Size>
    <ReqInput>0</ReqInput>
    <Parent>FOLDER_AUTO</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="MAX_HOPS">
    <Desc>Maximum number of hops</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>20</Max>
    <Value>1</Value>
    <Unit>Hops</Unit>
    <ReqInput>0</ReqInput>
    <Parent>FOLDER_AUTO</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="WALK_WARNING">
    <Desc>CAUTION: Enabling can negatively impact network performance</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>1000</Size>
    <ReqInput>0</ReqInput>
    <Parent>FOLDER_AUTO</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="WALK_SUBNETS">
    <Desc>Walk subnets for layer-2 devices? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <Parent>FOLDER_AUTO</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DEVICE_LIST">
    <Desc>List of network devices (comma-separated)</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>1000</Size>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DEVICE_RANGE">
    <Desc>List of network device ranges (comma-separated)</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>1000</Size>
    <Range>0123456789.-</Range>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DEVICE_LIST_FILE">
    <Desc>Full path to file with list of network devices</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>1000</Size>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FOLDER_DETAILS">
    <Desc>Discovery Details</Desc>
    <Type>String</Type>
    <Size>128</Size>
    <ReqInput>0</ReqInput>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DETAILS_INTERFACES">
    <Desc>Discover individual interfaces? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <Parent>FOLDER_DETAILS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DETAILS_LANLINKS">
    <Desc>Discover individual LAN links? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <Parent>FOLDER_DETAILS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DETAILS_WANLINKS">
    <Desc>Discover individual WAN links? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <Parent>FOLDER_DETAILS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DETAILS_FRLINKS">
    <Desc>Discover individual frame-relay links? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <Parent>FOLDER_DETAILS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DETAILS_ATMLINKS">
    <Desc>Discover individual ATM links? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <Parent>FOLDER_DETAILS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DETAILS_FXSPORTS">
    <Desc>Discover individual FXS ports? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <Parent>FOLDER_DETAILS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DETAILS_FXOPORTS">
    <Desc>Discover individual FXO ports? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <Parent>FOLDER_DETAILS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DETAILS_ISDNCHANNELS">
    <Desc>Discover individual ISDN channels? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <Parent>FOLDER_DETAILS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DETAILS_TRAPRECEIVER">
    <Desc>Trap Receiver Discovery</Desc>
    <ReqInput>0</ReqInput>
    <Parent>FOLDER_DETAILS</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_DISCOVER_TRAPRECEIVER">
    <Desc>Discover Trap Receiver? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <Parent>DETAILS_TRAPRECEIVER</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_TRAP_RCV_IP_ADDRESS">
    <Desc>Trap Receiver IP address</Desc>
    <Type>String</Type>
    <Size>80</Size>
    <Value>localhost</Value>
    <ReqInput>1</ReqInput>
    <Parent>DETAILS_TRAPRECEIVER</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_TRAP_RCV_PORT">
    <Desc>Trap Receiver TCP port</Desc>
    <Type>Integer</Type>
    <Value>2735</Value>
    <ReqInput>1</ReqInput>
    <Parent>DETAILS_TRAPRECEIVER</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DETAILS_DUPLICATED_HOST">
    <Desc>Discover IP addresses that belong to the same device? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <Parent>FOLDER_DETAILS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DefaultTimeout">
    <Desc>Discovery timeout</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>60</Max>
    <Value>10</Value>
    <Unit>Minutes</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_EVENT">
    <Desc>Raise event when discovery succeeds? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="InfoLevel">
    <Desc>Event severity when discovery succeeds</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>25</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="ErrorLevel">
    <Desc>Event severity when discovery fails</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="AKPID">
    <Desc>Action Taken</Desc>
    <Value>AKP_NULL</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<AdvanceConfig></AdvanceConfig>

<Discovery>
  <DiscoveryType>1</DiscoveryType>
  <DeltaDiscovery>
    <PerformFullDiscOnFirstIt>1</PerformFullDiscOnFirstIt>
    <Addition>1</Addition>
    <Deletion>1</Deletion>
    <Relocation>1</Relocation>
    <Rename>1</Rename>
    <IncludeObjectDetailChanges>1</IncludeObjectDetailChanges>
    <SeverityOfChangeEvent>25</SeverityOfChangeEvent>
    <EventFormatHTML>1</EventFormatHTML>
    <SeverityOfFailureEvent>5</SeverityOfFailureEvent>
  </DeltaDiscovery>
</Discovery>

<ScriptDef>
  <Script language="VBScript">
<![CDATA[
'### Please do not remove the following comments.
'### Version string added by setQMLVersion.exe during build process.
'### Copyright (c) 2015 NetIQ Corporation. All rights reserved.
'### VERSION: 7.5.64.0

'### Please do not remove the following comments
'### Version string added by setQMLVersion.pl script during build process
'### VERSION:  6.1.61737.0

' Definitions for gRetVal
Const RET_SUCCESS            = 0
Const RET_ERROR              = 1
Const RET_WARNING            = 2
Const RET_MO_NOT_INSTALLED   = 3
Const RET_MO_UNKNOWN_VERSION = 4
' Snmp ret codes
Const RET_SNMP_V12_COMMUNITY_NOT_PROVIDED = 5
Const RET_SNMP_V12_WRONG_VERSION = 6
Const RET_SNMP_V3_USER_NOT_PROVIDED = 7
Const RET_SNMP_V3_ILLEGAL_AUTH_PROTOCOL = 8
Const RET_SNMP_V3_ILLEGAL_ENCR_PROTOCOL = 9
Const RET_SNMP_V3_WRONG_NUMBER_OF_ARGUMENTS = 10
Const RET_SNMP_ENCRYPTED_SM_DATA = 11

Const DISCOVER_INTERFACES = 1
Const DISCOVER_LANLINKS = 2
Const DISCOVER_WANLINKS = 4
Const DISCOVER_FRLINKS = 8
Const DISCOVER_ATMLINKS = 16
Const DISCOVER_FXSPORTS = 32
Const DISCOVER_FXOPORTS = 64
Const DISCOVER_ISDNCHANNELS = 128

' Note:  vbCrLf and vbTab are intrinsic VBScript constants
' and do not need to be declared.
Const Tic = "'"
Const Quo = """"
Const Delim = ","

' File I/O Constants
Const ForReading = 1
Const ForWriting = 2
Const ForAppending = 8

' The name of the MO DLL
Const MO_DLL_NAME = "qNetworkDevicea4.dll"

' SNMP defaults
Const DEFAULT_SNMP_PORT = 161
' timeout in milliseconds
Const DEFAULT_SNMP_TIMEOUT = 1000
Const DEFAULT_SNMP_RETRIES = 3

' IP defaults
Const DEFAULT_TRAPRECEIVER_IPVERSION = "ipv4"

Const MAX_DISCOVERY_THREADS = 10
Const MAX_DEVICES_PER_RANGE = 256

Const VENDOR_FILTER = 0
Const DEVICE_TYPE_FILTER = 0
Const DEVICE_TYPE_OVERRIDE = ""

'# Global variables
Dim gActualDeviceCount
Dim gDeviceList()
Dim gDiscTypes()
Dim gDeviceNames()
Dim gDeviceIsDuplicate()
Dim gSnmpProfileStrings()
Dim gRetVal
Dim gErrorMsg
Dim gEventMsg
Dim gDiscType
Dim gMoVersion
Dim gMoSubVersion
Dim gMoVersionString
Dim gMachineName
Dim gMo

Sub Main()

  On Error Resume Next
  Err.Clear

  '# Init global variables
  gRetVal    = RET_SUCCESS
  gErrorMsg  = ""
  gEventMsg  = ""
  gDiscType  = "NetworkDevice"
  gMachineName = NQExt.GetMachName()
  gActualDeviceCount = 0

  NQExt.QTrace "Entering Network Device discovery."

  'Verify script is not dropped on more than one computer.
  If NQEXT.ItemCount(NT_FolderList, Delim) > 1 Then
      gErrorMsg = "You selected to run this script on the following computers: " & vbCrLf _
              & NT_FolderList & vbCrLf _
              & "You may only select one computer at a time to run this script."
      
      gEventMsg = "Network Device Discovery Failed - Invalid Parameters"
      
      NQExt.QTrace "Error in main(), " & gEventMsg
      NQExt.QTrace gErrorMsg
      
      NQEXT.MSActions ErrorLevel, gEventMsg, AKPID, "", gErrorMsg
      
      ' Don't generate event but do set job state to Error and abort script.
      NQEXT.MCAbort "", gEventMsg, ErrorLevel, False, True
  End If

  ' Figure out the version of the MO DLL.
  NQExt.GetVersion MO_DLL_NAME, gMoVersionString

  If Err.Number <> 0 Then
      gRetVal = RET_MO_UNKNOWN_VERSION

      gErrorMsg = "The version of the Network Device Management Object" & vbCrLf _
              & "could not be determined." & vbCrLf & vbCrLf _
              & "MCVersion returned " & Err.Number & vbCrLf _
              & Err.Description
  End If

  gMoVersion = NQExt.Item(gMoVersionString, 1, ".")
  gMoVersion = CLng(gMoVersion)

  gMoSubVersion = NQExt.Item(gMoVersionString, 2, ".")
  gMoSubVersion = CLng(gMoSubVersion)
  
  NQExt.QTrace "MO Version " & gMoVersion & "." & gMoSubVersion

  If gRetVal = RET_SUCCESS Then
      ' Get the class id for the MO.
      Dim progName
      Dim progID
      progName = "NetIQAgent." & gDiscType
      progID   = NQExt.MCGetMOID(progName, AppManID)

      ' Load the MO DLL and get a handle to the MO.
      Set gMo = CreateObject(progID)

      If Err.Number <> 0 Then
          gRetVal = RET_MO_NOT_INSTALLED
          
          gErrorMsg = "The Network Device Management Object is not " & vbCrLf _
                  & "installed or not registered." & vbCrLf & vbCrLf _
                  & "CreateObject returned " & Err.Number & vbCrLf _
                  & Err.Description
      End If
  End If

  If gRetVal = RET_SUCCESS Then
      '# This function populates gDeviceList() and sets gActualDeviceCount
      PopulateDeviceList()
  End If

  If gRetVal = RET_SUCCESS Then
      DiscoverDevices
  End If

  If (gRetVal <> RET_SUCCESS) Then
      gEventMsg = gDiscType & " Discovery Failed"
      
      NQExt.QTrace "Error in main(), " & gEventMsg
      NQExt.QTrace gErrorMsg

      NQExt.MSActions ErrorLevel, gEventMsg, AKPID, "", gErrorMsg
  End If

  Set gMO = Nothing

  NQExt.QTrace "Exiting Network Device discovery."

End Sub

'##############################################
'# NAME: PopulateDeviceList
'#
'# DESCRIPTION: populates list of devices to be discovered
'#     the list contains devices provided as a list, as a
'#     range, in a file or found by auto-discovery. The
'#     devices are stored in gDeviceList() (global). The
'#     list contains only devices that have valid SNMP
'#     profile (provided by Security Manager).
'#     The number of valid devices is stored in the global
'#     variable gActualDeviceCount.
'#
'# RETURN VALUE: None
'#
'# Affected global vars:
'#    gDeviceList
'#    gActualDeviceCount
'#    gDiscTypes
'#    gDeviceNames
'#    gDeviceIsDuplicate
'#    gSnmpProfileStrings
'#    gRetVal
'#    gErrorMsg
'##############################################
Function PopulateDeviceList()

  NQExt.QTrace "PopulateDeviceList"

  On Error Resume Next

  Dim sList
  Dim sDiscType

  '# Get list of devices from "List of network devices" field
  For I = 1 To NQEXT.ItemCount(DEVICE_LIST, Delim)
      currentDevice = NQEXT.Item(DEVICE_LIST, I, Delim)
      AddDeviceToList sList, sDiscType, currentDevice, "list"
  Next

  '# Go through devices range
  '# (field "List of network device ranges")
  If DEVICE_RANGE <> "" Then
      For J = 1 To NQEXT.ItemCount(DEVICE_RANGE, Delim)
          currentRange = NQEXT.Item(DEVICE_RANGE, J, Delim)
          rangeList = GetRangeList(currentRange)
          If rangeList <> "" Then
              For K = 1 To NQExt.ItemCount(rangeList, Delim)
                  currentDevice = NQEXT.Item(rangeList, K, Delim)
                  AddDeviceToList sList, sDiscType, currentDevice, "range"
              Next
          End If
      Next
  End If

  '# Do auto-discovery
  If DEFAULT_GATEWAY <> "" And MAX_HOPS > 0 Then
      DevicesFromAutoDiscovery sList, sDiscType
  End If 

  '# Go through devices file
  If DEVICE_LIST_FILE <> "" Then
      DevicesFromFile sList, sDiscType
  End If

  'Make sure we have at least one computer to discover
  If NQEXT.ItemCount(sList, Delim) = 0 Then
      gRetVal = RET_ERROR
      If gErrorMsg = "" Then
          gErrorMsg = "You must specify at least one network device for discovery."
      End If
      Exit Function
  End If

  gRetVal = RET_SUCCESS

  NQExt.QTrace "Network Device List: " & sList
  NQExt.QTrace "Discovery Methods: " & sDiscType

  Dim deviceCount
  deviceCount = NQExt.ItemCount(sList, Delim)
  
  ReDim gDeviceList(deviceCount - 1)
  ReDim gDiscTypes(deviceCount - 1)
  ReDim gDeviceNames(deviceCount - 1)
  ReDim gDeviceIsDuplicate(deviceCount - 1)
  ReDim gSnmpProfileStrings(deviceCount - 1)

  NQExt.QTrace "Going through devices"
  
  For I = 0 To (deviceCount - 1)
      
      Dim tempDevice
      Dim tempSnmpProfileString
      
      tempDevice = Trim(NQExt.Item(sList, I + 1, Delim))
      tempSnmpProfileString = ""
      
      NQExt.QTrace "Getting version for device : " & tempDevice
      Dim rcSnmp
      rcSnmp = GetSnmpVersion(tempDevice, _
                              gMachineName, _
                              currentEventMsg, _
                              currentErrorMsg, _
                              tempSnmpProfileString)

      '# In the case that the security model is Community string and Value3 field 
      '# contains an unexpected value we'll send a warning event and assume that 
      '# the version should be auto-detected
      If (rcSnmp = RET_SNMP_V12_WRONG_VERSION) Then
          NQExt.QTrace "Warning from GetSnmpVersion(), rc = " & rcSnmp & " " & currentEventMsg
          NQExt.QTrace currentErrorMsg
          
          NQEXT.MSActions WarningLevel, currentEventMsg, AKPID, "", currentErrorMsg
          
          rcSnmp = RET_SUCCESS
      End If
      
      If (rcSnmp <> RET_SUCCESS) Then

          NQExt.QTrace "Error from GetSnmpVersion(), rc = " & rcSnmp & " " & currentEventMsg
          NQExt.QTrace currentErrorMsg
          
          NQEXT.MSActions ErrorLevel, currentEventMsg, AKPID, "", currentErrorMsg
      Else
          '# Only if GetSnmpVersion succeeded we add the device to the list
          
          gDeviceList(gActualDeviceCount) = Trim(NQExt.Item(sList, I + 1, Delim))
          gDiscTypes(gActualDeviceCount) = Trim(NQExt.Item(sDiscType, I + 1, Delim))
          gDeviceNames(gActualDeviceCount) = ""
          gDeviceIsDuplicate(gActualDeviceCount) = False
          gSnmpProfileStrings(gActualDeviceCount) = tempSnmpProfileString
          
          NQExt.QTrace "Device " & gDeviceList(gActualDeviceCount) & " added to the list."
          
          gActualDeviceCount = gActualDeviceCount + 1
      End If
  Next
End Function 'PopulateDeviceList

'#######################################
'# NAME:
'#
'# DESCRIPTION:
'#
'# RETURN VALUE:
'#######################################
Function GetRangeList(deviceRange)

   Dim startIP
   Dim endIP
   Dim startIPArray(3)
   Dim endIPArray(3)
   Dim temp1
   Dim temp2
   Dim temp3
   Dim temp4
   Dim startIPNumeric
   Dim endIPNumeric
   Dim ip_a
   Dim ip_b
   Dim ip_c
   Dim ip_d
   Dim rangeList

   GetRangeList = ""

   startIP = NQEXT.Item(deviceRange, 1, "-")
   endIP = NQEXT.Item(deviceRange, 2, "-")

   startIP = Trim(startIP)
   endIP = Trim(endIP)

   If startIP = "" Or endIP = "" Then

      gEventMsg = "Invalid IP address range."

      gErrorMsg = "Invalid IP address range: " & deviceRange & "." & vbCrLf & _
                  "A range must be specified in the format" & vbCrLf & _
                  "a.b.c.d-w.x.y.z.  For instance, 10.1.1.1-10.1.1.255."

      NQExt.QTrace "Error in GetRangeList(), " & gEventMsg
      NQExt.QTrace gErrorMsg
      
      QExt.MSActions ErrorLevel, gEventMsg, AKPID, "", gErrorMsg

      Exit Function

   End If

   For I = 1 To 4

       temp1 = NQEXT.Item(startIP, I, ".")
       temp2 = NQEXT.Item(endIP, I, ".")

       If Not IsNumeric(temp1) Or Not IsNumeric(temp2) Then

          gEventMsg = "Invalid IP address range."

          gErrorMsg = gEventMsg

          NQExt.QTrace "Error in GetRangeList(), " & gEventMsg
          NQExt.QTrace gErrorMsg
          
          NQExt.MSActions ErrorLevel, gEventMsg, AKPID, "", gErrorMsg

          Exit Function

       End If

      If temp1 < 0 Or temp1 > 255 Or temp2 < 0 Or temp2 > 255 Then

          gEventMsg = "Invalid IP address range."

          gErrorMsg = gEventMsg

          NQExt.QTrace "Error in GetRangeList(), " & gEventMsg
          NQExt.QTrace gErrorMsg
          
          NQExt.MSActions ErrorLevel, gEventMsg, AKPID, "", gErrorMsg

          Exit Function

      End If

      startIPArray(I - 1) = CLng(temp1)
      endIPArray(I - 1) = CLng(temp2)

   Next

   startIPNumeric = (startIPArray(0) * (256^3)) + _
                    (startIPArray(1) * (256^2)) + _
                    (startIPArray(2) * (256^1)) + _
                    (startIPArray(3) * (256^0))

   endIPNumeric = (endIPArray(0) * (256^3)) + _
                  (endIPArray(1) * (256^2)) + _
                  (endIPArray(2) * (256^1)) + _
                  (endIPArray(3) * (256^0))

   numDevices = endIPNumeric - startIPNumeric

   NQEXT.QTrace "range: " & deviceRange & " / " & numDevices

   If numDevices < 0 Then

      gEventMsg = "Invalid IP address range."

      gErrorMsg = gEventMsg & vbCrLf & vbCrLf & _
                  "Start of range (" & startIP & ") must be less than" & vbCrLf & _
                  "end of range (" & endIP & ")."

      NQExt.QTrace "Error in GetRangeList(), " & gEventMsg
      NQExt.QTrace gErrorMsg
      
      NQExt.MSActions ErrorLevel, gEventMsg, AKPID, "", gErrorMsg

      Exit Function

   ElseIf numDevices > MAX_DEVICES_PER_RANGE Then

      gEventMsg = "IP address range too large."

      gErrorMsg = "IP address range too large: " & deviceRange & "." & vbCrLf & _
          "This range contains " & numDevices & " addresses." & vbCrLf & _
          "Ranges are limited to " & MAX_DEVICES_PER_RANGE & " addresses.  To scan more" & vbCrLf & _
          "addresses, break the range into a set of ranges each" & vbCrLf & _
          "with no more than " & MAX_DEVICES_PER_RANGE & " addresses."

      NQExt.QTrace "Error in GetRangeList(), " & gEventMsg
      NQExt.QTrace gErrorMsg
      
      NQExt.MSActions ErrorLevel, gEventMsg, AKPID, "", gErrorMsg

      Exit Function

   End If

   For J = startIPNumeric To endIPNumeric

      ipString = ConvertIPNumToStr(J)

      'NQEXT.QTrace " >>> GetRangeList - Address: " & ipString & " Num: " & J

      If rangeList = "" Then

          rangeList = ipString

      Else

          rangeList = rangeList & Delim & ipString

      End If

  Next

  'NQExt.QTrace " >>> GetRangeList - rangeList: " & rangeList

  GetRangeList = rangeList

End Function 'GetRangeList

'#####################################################
'# Name: GetSecurityValue
'#
'# Description:
'#
'# Return value: none
'#####################################################
Sub GetSecurityValue(device, _
                   machine, _
                   ByRef value1, _
                   ByRef value2, _
                   ByRef value3)

  ' Value1 is always present in any security model
  ' (community for SNMPv1/v2), user for SNMPv3.
  ' If a profile contains non-blank value1, we will
  ' take all security information from this profile.
  
  ' Try the device first
  r = NQExt.GetContextEx("label", "NetworkDevice", "sub-label", device, "val1", value1)

  If (value1 <> "") Then
      r = NQExt.GetContextEx("label", "NetworkDevice", "sub-label", device, "val2", value2)
      r = NQExt.GetContextEx("label", "NetworkDevice", "sub-label", device, "val3", value3)
  Else
      ' Try the default string for the machine (proxy)
      r = NQExt.GetContextEx("label", "NetworkDevice", "sub-label", machine, "val1", value1)
  
      If (value1 <> "") Then
          r = NQExt.GetContextEx("label", "NetworkDevice", "sub-label", machine, "val2", value2)
          r = NQExt.GetContextEx("label", "NetworkDevice", "sub-label", machine, "val3", value3)
      Else
          ' Try the default string
          r = NQExt.GetContextEx("label", "NetworkDevice", "sub-label", "default", "val1", value1)
          r = NQExt.GetContextEx("label", "NetworkDevice", "sub-label", "default", "val2", value2)
          r = NQExt.GetContextEx("label", "NetworkDevice", "sub-label", "default", "val3", value3)
      End If

  End If
  
End Sub

'#############################################
'# NAME: GetSNMPProfileString
'#
'# DESCRIPTION:
'#
'# RETURN VALUE:
'#############################################
Function GetSNMPProfileString(ver, val1, val2, val3, val4, val5, val6)

  Dim profileString

  profileString = "<SNMPProfile version=""" & ver & """>" & vbCrLf

  If ver = 3 Then
      profileString = profileString & "<Port>" & DEFAULT_SNMP_PORT & "</Port>" & vbCrLf
      profileString = profileString & "<Retries>" & DEFAULT_SNMP_RETRIES & "</Retries>" & vbCrLf
      profileString = profileString & "<Timeout>" & DEFAULT_SNMP_TIMEOUT & "</Timeout>" & vbCrLf
      profileString = profileString & "<V3User> " & MakeStringSafeForXML(val1) & " </V3User>" & vbCrLf
      profileString = profileString & "<V3Context> " & MakeStringSafeForXML(val2) & " </V3Context>" & vbCrLf
     
      If val3 = "" Then
          profileString = profileString & "<SecurityLevel> noAuthNoPriv </SecurityLevel>" & vbCrLf
      Else
          profileString = profileString & "<AuthenticationProtocol> " & MakeStringSafeForXML(val3) & "</AuthenticationProtocol>" & vbCrLf
          profileString = profileString & "<AuthenticationPassword> " & MakeStringSafeForXML(val4) & "</AuthenticationPassword>" & vbCrLf
          If val5 = "" Then
              profileString = profileString & "<SecurityLevel> authNoPriv </SecurityLevel>" & vbCrLf
          Else
              profileString = profileString & "<SecurityLevel> authPriv </SecurityLevel>" & vbCrLf
              profileString = profileString & "<EncryptionProtocol> " & MakeStringSafeForXML(val5) & "</EncryptionProtocol>" & vbCrLf
              profileString = profileString & "<EncryptionPassword> " & MakeStringSafeForXML(val6) & "</EncryptionPassword>" & vbCrLf
          End If
      End If

      profileString = profileString & "</SNMPProfile>"
  Else
      profileString = "<SNMPProfile version=""" & ver & """>" & vbCrLf
      profileString = profileString & "<Port>" & DEFAULT_SNMP_PORT & "</Port>" & vbCrLf
      profileString = profileString & "<Retries>" & DEFAULT_SNMP_RETRIES & "</Retries>" & vbCrLf
      profileString = profileString & "<Timeout>" & DEFAULT_SNMP_TIMEOUT & "</Timeout>" & vbCrLf
      profileString = profileString & "<CommunityString>" & MakeStringSafeForXML(val1) & "</CommunityString>" & vbCrLf
      profileString = profileString & "</SNMPProfile>"
  End If

  'NQExt.QTrace profileString        
  GetSNMPProfileString = profileString
End Function 'GetSNMPProfileString

'#############################################
'# NAME: GetDiscoveryOptionsString
'#
'# DESCRIPTION:
'#
'# RETURN VALUE:
'#############################################
Function GetDiscoveryOptionsString(vendorFilter, deviceTypeFilter, deviceTypeOverride)

  Dim optionsString

  optionsString = "<DiscoveryOptions>" & vbCrLf
  optionsString = optionsString & "<VendorFilter>" & vendorFilter & "</VendorFilter>" & vbCrLf
  optionsString = optionsString & "<DeviceTypeFilter>" & deviceTypeFilter & "</DeviceTypeFilter>" & vbCrLf
  optionsString = optionsString & "<DeviceTypeOverride>" & deviceTypeOverride & "</DeviceTypeOverride>" & vbCrLf
  optionsString = optionsString & "</DiscoveryOptions>"

  GetDiscoveryOptionsString = optionsString
End Function 'GetDiscoveryOptionsString

'#############################################
'# NAME: GetDiscoveryFlags
'#
'# DESCRIPTION:
'#
'# RETURN VALUE:
'#############################################
Function GetDiscoveryFlags

  Dim flags
  flags = 0

  If DETAILS_INTERFACES = "y" Then
      flags = flags + DISCOVER_INTERFACES
  End If

  If DETAILS_LANLINKS = "y" Then
      flags = flags + DISCOVER_LANLINKS
  End If

  If DETAILS_WANLINKS = "y" Then
      flags = flags + DISCOVER_WANLINKS
  End If

  If DETAILS_FRLINKS = "y" Then
      flags = flags + DISCOVER_FRLINKS
  End If

  If DETAILS_ATMLINKS = "y" Then
      flags = flags + DISCOVER_ATMLINKS
  End If

  If DETAILS_FXSPORTS = "y" Then
      flags = flags + DISCOVER_FXSPORTS
  End If

  If DETAILS_FXOPORTS = "y" Then
      flags = flags + DISCOVER_FXOPORTS
  End If

  If DETAILS_ISDNCHANNELS = "y" Then
      flags = flags + DISCOVER_ISDNCHANNELS
  End If

  GetDiscoveryFlags = flags
End Function 'GetDiscoveryFlags

'#############################################
'# NAME: IsDeviceDiscovered
'#
'# DESCRIPTION:
'#
'# RETURN VALUE:
'#############################################
Function IsDeviceDiscovered(toCompareName, toCompareAddr)
  IsDeviceDiscovered = False

  For I = 0 To gActualDeviceCount-1
      If DETAILS_DUPLICATED_HOST = "y" Then
          If gDeviceNames(I) = toCompareName And gDeviceList(I) = toCompareAddr Then
              IsDeviceDiscovered = True
              Exit Function
          End If
      Else 
          If gDeviceNames(I) = toCompareName Then
              IsDeviceDiscovered = True
              Exit Function
          End If
      End If 
  Next
End Function 'IsDeviceDiscovered

'#############################################
'# NAME: GetDeviceName
'#
'# DESCRIPTION:
'#
'# RETURN VALUE:
'#############################################
Function GetDeviceName(xmlFileName)

  GetDeviceName = ""

  Dim oFS
  Dim currentFile
  Dim currentStream
  Dim currentLine

  Set oFS = CreateObject("Scripting.FileSystemObject")

  Set currentFile = oFS.GetFile(xmlFileName)

  Set currentStream = currentFile.OpenAsTextStream()

  Do While Not currentStream.AtEndOfStream

      currentLine = currentStream.ReadLine()

      If InStr(1, currentLine, "<NETWORKDEVICE INST_NAME=", 1) > 0 Then

          Dim colonPos
          Dim bracketPos

          colonPos = InStr(1, currentLine, ":", 1)
          bracketPos = InStr(1, currentLine, "[", 1)

          GetDeviceName = Trim(Mid(currentLine, colonPos + 1, bracketPos - colonPos - 2))

          Exit Do

      End If

  Loop

  currentStream.Close

  Set currentStream = Nothing
  Set currentFile = Nothing
  Set oFS = Nothing

End Function

Function ConvertIPNumToStr(Byval IpNum)
  Dim posVal
  Dim position
  Dim ipStr

  ' Add in reverse order
  For position = 3 To 0 Step -1

      ' Get value for this position
      posVal = Int(IpNum / (256 ^ position))

      ' Append the number
      ipStr = ipStr & posVal

      ' Don't put a . at the end
      If position <> 0 Then
          ipStr = ipStr & "."
      End If

      ' Remove the number that we just parsed
      IpNum = IpNum - (posVal * (256 ^ position))

  Next

  ConvertIPNumToStr = ipStr

End Function

Function DeleteFile(xmlFileName)

  DeleteFile = False

  Dim oFS
  Dim currentFile

  Set oFS = CreateObject("Scripting.FileSystemObject")
  If (Err.Number = 0) Then
      Set currentFile = oFS.GetFile(xmlFileName)
      If (Err.Number = 0) Then
      NQExt.QTrace " >>> Deleting file: " & xmlFileName
          currentFile.Delete
          DeleteFile = True
      End If

  End If

  Set currentFile = Nothing

  Set oFS = Nothing

End Function

Function MakeStringSafeForXML(strSource)

  Dim strNew
  Dim strPosition

  strNew = strSource
  strPosition = 1
  Do While strPosition > 0
      strNew = ReplaceEntXMLSpecChar(strNew, strPosition, "&", "&amp;")    
  Loop
  strPosition = 1
  Do While strPosition > 0
      strNew = ReplaceEntXMLSpecChar(strNew, strPosition, "<", "&lt;")    
  Loop
  strPosition = 1
  Do While InStr(strNew, ">") > 0
      strNew = ReplaceEntXMLSpecChar(strNew, strPosition, ">", "&gt;")    
  Loop
  strPosition = 1
  Do While InStr(strNew, """") > 0
      strNew = ReplaceEntXMLSpecChar(strNew, strPosition, """", "&quot;")    
  Loop
  strPosition = 1
  Do While InStr(strNew, "'") > 0
      strNew = ReplaceEntXMLSpecChar(strNew, strPosition, "'", "&apos;")    
  Loop

  MakeStringSafeForXML = strNew

End Function

Function ReplaceEntXMLSpecChar(strSource, ByRef strPosition, strSearchFor, _
                             strReplace)

  Dim strNew

  strPosition = InStr(strPosition, strSource, strSearchFor)
  If strPosition = 0 Then
      ReplaceEntXMLSpecChar = strSource
  Else
      strNew = Left(strSource, strPosition - 1) & strReplace & _
               Mid(strSource, strPosition + 1, Len(strSource))
      If strPosition < Len(strSource) Then
          strPosition = strPosition + Len(strReplace)
      Else
          strPosition = 0
      End If
      ReplaceEntXMLSpecChar = strNew
  End If

End Function

'#######################################################
'# GetSnmpVersion - reads Security parameters from
'# Security Manager and figures out what the SNMP
'# version is going to be.
'#
'# Return values: 
'# RET_SUCCESS - OK
'# RET_SNMP_V12_COMMUNITY_NOT_PROVIDED
'# RET_SNMP_V12_WRONG_VERSION
'# RET_SNMP_V3_USER_NOT_PROVIDED
'# from ParseV3SecurityValues
' *******************************************************
Function GetSnmpVersion(device, _
                      gMachineName, _
                      ByRef currentEventMsg, _
                      ByRef currentErrorMsg, _
                      ByRef snmpProfileString)

  NQExt.QTrace "GetSnmpVersion"                         

  On Error Resume Next
 
  GetSnmpVersion = RET_SUCCESS

  Dim val1
  Dim val2
  Dim val3

  Dim snmpVer
  Dim commString
  Dim v3User
  Dim v3Context
  Dim v3AuthProtocol
  Dim v3AuthPassword
  Dim v3EncrProtocol
  Dim v3EncrPassword

  NQExt.QTrace "Get Snmp version for " & device

  ' The Security manager fields and their meaning for SNMP versions:
  '+--------+------------+------------+---------------+
  '|        |   SNMPv1   |   SNMPv2   |    SNMPv3     |
  '+--------+------------+------------+---------------+
  '| Value1 | community  | community  | user          |
  '|        | string     | string     |               |
  '+--------+------------+------------+---------------+
  '| Value2 | ""         | ""         | context       |
  '+--------+------------+------------+---------------+
  '| Value3 | [1|v1]     |[2|v2]      |[auth.protocol,|
  '|        |            |            |auth.pswd,     |
  '|        |            |            |[encr.protocol,|
  '|        |            |            |encr.pswd]]    |
  '+--------+------------+------------+---------------+

  GetSecurityValue device, machineName, val1, val2, val3
  'NQExt.QTrace "    Val1 " & val1
  'NQExt.QTrace "    Val2 " & val2
  'NQExt.QTrace "    Val3 " & val3
  
  ' Check that the values are not encrypted
  Dim EncrLength 
  EncrLength = 32
  If ( Len(val1) = EncrLength And Len(val2) = EncrLength And Len(val3) = EncrLength) Then
      currentEventMsg = "The ""Extended application support"" check-box was checked [" & device & "]."

      currentErrorMsg = "The ""Extended application support"" check-box was " & vbCrLf & _
                        "checked. When entering Security Manager keys for " & vbCrLf & _
                        "NetworkDevice, this check-box should not be checked." & vbCrLf & vbCrLf & _
                        "Details can be found in the on-line help for the " & vbCrLf & _
                        "Discovery_NetworkDevice knowledge script, under the " & vbCrLf & _
                        "heading ""Adding SNMP Information to Security Manager"". "
      
      GetSnmpVersion = RET_SNMP_ENCRYPTED_SM_DATA
      exit Function
  End If

  ' The second value indicates whether it's SNMPv1/v2 or SNMPv3 model.
  ' For SNMPv1/v2 the second field must be blank.
  If (val2 = "" ) Then

      ' This is SNMPv1 or SNMPv2. Check the mandatory fields.
      If (val1 = "") Then
          currentEventMsg = "No community string configured [" & device & "]."

          currentErrorMsg = "No community string was configured for the network" & vbCrLf & _
                          "device " & device & ".  In order to discover" & vbCrLf & _
                          "network resources, a community string must first" & vbCrLf & _
                          "be configured in Security Manager.  Details for this" & vbCrLf & _
                          "procedure can be found in the help for this script" & vbCrLf & _
                          "under the heading ""Adding SNMP Information to Security Manager""."
          
          GetSnmpVersion = RET_SNMP_V12_COMMUNITY_NOT_PROVIDED
          exit Function
      End If
      
      commString = val1
      
      ' Look at the third field. If it contains information it must be the
      ' version explicitly defined by user.
      
      val3 = LCase(val3)
      
      If (val3 = "1" Or val3 = "v1") Then
          snmpVer = 1
      Else
          If (val3 = "2" Or val3 = "v2") Then
              snmpVer = 2
          Else
              ' The version is undefined, it will be resolved by the MO
              snmpVer = 0
              
              If (val3 <> "") Then
                  ' Illegal value
                  currentEventMsg = "Illegal SNMP version [" & device & "]."

                  currentErrorMsg = "Illegal SNMP version was configured for network" & vbCrLf & _
                                  "device " & device & ".  Details for this" & vbCrLf & _
                                  "procedure can be found in the help for this script" & vbCrLf & _
                                  "under the heading ""Adding SNMP Information to Security Manager""."
                  
                  GetSnmpVersion = RET_SNMP_V12_WRONG_VERSION
              End If
          End If
      End If
  Else
      snmpVer = 3
      
      ' Check that SNMPv3 has all mandatory fields
      If ( val1 = "") Then
          currentEventMsg = "No SNMPv3 user configured [" & device & "]."

          currentErrorMsg = "No SNMPv3 user was configured for the network" & vbCrLf & _
                          "device " & device & ".  In order to discover" & vbCrLf & _
                          "network resources, an SNMPv3 user must first" & vbCrLf & _
                          "be configured in Security Manager.  Details for this" & vbCrLf & _
                          "procedure can be found in the help for this script" & vbCrLf & _
                          "under the heading ""Adding SNMP Information to Security Manager""."
          GetSnmpVersion = RET_SNMP_V3_USER_NOT_PROVIDED
          
          Exit Function
      End If

      v3User = val1            
      v3Context = val2
      
      '# The authentication/encryption parameters are supposed to be in the 3rd value.
      '# First two (if any) must be authentication protocol (MD5|SHA) and 
      '# authentication password. The next two (optional) are encryption protocol (DES)
      '# and encryption password. The parameters must be space, coma or semicolon separated.
      If val3 <> "" Then
          Dim rcSnmpV3 
          
          rcSnmpV3 = ParseV3SecurityValues(val3, _
                                  v3AuthProtocol,_
                                  v3AuthPassword, _
                                  v3EncrProtocol, _
                                  v3EncrPassword)
                                  
          If rcSnmpV3 = RET_SNMP_V3_ILLEGAL_AUTH_PROTOCOL Then
              currentEventMsg = "Illegal SNMPv3 authentication protocol [" & device & "]."

              currentErrorMsg = "The SNMPv3 authentication protocol provided for" & vbCrLf & _
                              "device " & device & " in Security Manager is illegal." & vbCrLf & _
                              "Legal authentication protocol values and details" & vbCrLf & _
                              "for this procedure can be found in the help for" & vbCrLf & _
                              "this script under the heading ""Adding SNMP" & vbCrLf & _
                              "Information to Security Manager""."
                              
          ElseIf rcSnmpV3 = RET_SNMP_V3_ILLEGAL_ENCR_PROTOCOL Then
              currentEventMsg = "Illegal SNMPv3 encryption protocol [" & device & "]."

              currentErrorMsg = "The SNMPv3 encryption protocol provided for" & vbCrLf & _
                              "device " & device & " in Security Manager is illegal." & vbCrLf & _
                              "Legal encryption protocol values and details for this" & vbCrLf & _
                              "procedure can be found in the help for this script" & vbCrLf & _
                              "under the heading ""Adding SNMP Information to" & vbCrLf & _
                              "Security Manager""."
                              
          ElseIf rcSnmpV3 = RET_SNMP_V3_WRONG_NUMBER_OF_ARGUMENTS Then
             currentEventMsg = "Wrong number of SNMPv3 security arguments [" & device & "]."

             currentErrorMsg = "The SNMPv3 security information may contain zero," & vbCrLf & _
                             "two or four arguments (comma-separated). Details for" & vbCrLf & _
                             "this procedure can be found in the help for this" & vbCrLf & _
                             "script under the heading ""Adding SNMP Information" & vbCrLf & _
                             "to Security Manager""."
                              
          ElseIf rcSnmpV3 <> RET_SUCCESS Then
              currentEventMsg = "Unknown SNMPv3 security information failure [" & device & "]."

              currentErrorMsg = "Parsing of SNMPv3 security information failed." & vbCrLf & _
                              "Details for this procedure can be found in the help" & vbCrLf & _
                              "for this script under the heading ""Adding SNMP Information" & vbCrLf & _
                              "to Security Manager""."
                              
          End If     
          
          If rcSnmpV3 <> RET_SUCCESS Then
              GetSnmpVersion = rcSnmpV3
              Exit Function
          End If
                                              
      End If
  End If

  snmpProfileString = GetSNMPProfileString(snmpVer, val1, val2, v3AuthProtocol, v3AuthPassword, v3EncrProtocol, v3EncrPassword)

End Function

'# 
'# Ret values:
'# RET_SNMP_V3_WRONG_NUMBER_OF_ARGUMENTS
'# RET_SNMP_V3_ILLEGAL_AUTH_PROTOCOL 
'# RET_SNMP_V3_ILLEGAL_ENCR_PROTOCOL
Function  ParseV3SecurityValues(val3, _
                              ByRef v3AuthProtocol, _
                              ByRef v3AuthPassword, _
                              ByRef v3EncrProtocol, _
                              ByRef v3EncrPassword)
  NQExt.QTrace "ParseV3SecurityValues"                         

  On Error Resume Next
 
  v3AuthProtocol = ""
  v3AuthPassword = ""
  v3EncrProtocol = ""
  v3EncrPassword = ""
  
  Dim itemCount 
  
  itemCount = NQEXT.ItemCount(val3, Delim)
'    NQExt.QTrace "   * itemCount " & itemCount
  
  If  itemCount<> 0 Then
      If itemCount <> 2 And itemCount <> 4 Then
          '# Error: wrong number of security parameters
          NQExt.QTrace "   * -> Error: wrong number of arguments"
          ParseV3SecurityValues = RET_SNMP_V3_WRONG_NUMBER_OF_ARGUMENTS
          Exit Function
      End If
  
      v3AuthProtocol = NQExt.Item(val3, 1, Delim)
      
      '# Convert to lowercase
      v3AuthProtocol = LCase (v3AuthProtocol)
      
      'NQExt.QTrace "   * v3AuthProtocol " & v3AuthProtocol

      '# Check the authentication protocol for legal value
      If v3AuthProtocol <> "md5" And _ 
          v3AuthProtocol <> "sha" _
      Then
          '# Error: return event: illegal protocol value
          NQExt.QTrace "   * -> Error: return event: illegal protocol value"
          ParseV3SecurityValues = RET_SNMP_V3_ILLEGAL_AUTH_PROTOCOL
          Exit Function
      End If      
      
      v3AuthPassword = NQExt.Item(val3, 2, Delim)
      'NQExt.QTrace "   * v3AuthPassword " & v3AuthPassword
      
      If itemCount = 4 Then
      
          v3EncrProtocol = NQExt.Item(val3, 3, Delim)

          '# Convert to lowercase
          v3EncrProtocol = LCase (v3EncrProtocol)
      
          'NQExt.QTrace "   * v3EncrProtocol " & v3EncrProtocol
          
          '# Check the encryption protocol for legal values
          If v3EncrProtocol <> "des" And _
				v3EncrProtocol <> "aes" _
			Then
              
              '# Error: return event: illegal protocol value
              NQExt.QTrace "   * -> Error: illegal encr protocol, exit, return event"
              ParseV3SecurityValues = RET_SNMP_V3_ILLEGAL_ENCR_PROTOCOL
              Exit Function
          End If      
          
          v3EncrPassword = NQExt.Item(val3, 4, Delim)
          'NQExt.QTrace "   * v3EncrPassword " & v3EncrPassword
      End If
          
      'NQExt.QTrace "ParseV3SecurityValues: " & _
      '                v3AuthProtocol & ", " & _
      '                v3AuthPassword & ", " & _
      '                v3EncrProtocol & ", " & _
      '                v3EncrPassword

      '# The parameters are found
      ParseV3SecurityValues = RET_SUCCESS
      Exit Function
  End If
End Function

'##############################################
'# NAME: AddDeviceToList
'#
'# DESCRIPTION: 
'#
'# RETURN VALUE: none
'##############################################
Sub AddDeviceToList(ByRef sList, _
                  ByRef sDiscType, _
                  currentDevice, _
                  discType)
'    NQExt.QTrace "AddDeviceToList" & currentDevice    

  currentDevice = Trim(currentDevice)
  If currentDevice <> "" Then
      '# Add to the list                         
      If sList = "" Then
          sList = currentDevice
          sDiscType = discType
      Else
          sList = sList & Delim & currentDevice
          sDiscType = sDiscType & Delim & discType
      End If   
  End If   
End Sub

'##############################################
'# NAME: DevicesFromAutoDiscovery
'#
'# DESCRIPTION: calls to MO API for auto discovery
'#   starting from DEFAULT_GATEWAY provided by user.
'#
'# RETURN VALUE: none
'##############################################
Sub DevicesFromAutoDiscovery(ByRef sList, ByRef sDiscType)

  NQExt.QTrace "DevicesFromAutoDiscovery"
  
  NQExt.QTrace "Get SNMP version for auto discovery :" & DEFAULT_GATEWAY
  
  Dim snmpProfile, currentEventMsg, currentErrorMsg
  Dim rcSnmp
  
  rcSnmp = GetSnmpVersion(DEFAULT_GATEWAY, _
                      gMachineName, _
                      currentEventMsg, _
                      currentErrorMsg, _
                      snmpProfile)
                      
  ' In the case that the Value3 field contains an unexpected value
  ' (only for community SM) we'll send a warning event and assume 
  ' that the version should be auto-detected
  If (rcSnmp = RET_SNMP_V12_WRONG_VERSION) Then
      
      NQExt.QTrace "Warning from GetSnmpVersion(), rc = " & rcSnmp & " " & currentEventMsg
      NQExt.QTrace currentErrorMsg
      
      NQEXT.MSActions WarningLevel, currentEventMsg, AKPID, "", currentErrorMsg
      
      rcSnmp = RET_SUCCESS
  End If

  If (rcSnmp <> RET_SUCCESS) Then
      NQExt.QTrace "Error from GetSnmpVersion(), rc = " & rcSnmp & " " & currentEventMsg
      NQExt.QTrace currentErrorMsg
      
      NQEXT.MSActions ErrorLevel, currentEventMsg, AKPID, "", currentErrorMsg
      Exit Sub
  End If
  
  Dim walkSubnets
  If (WALK_SUBNETS = "y") Then
      walkSubnets = True
  Else
      walkSubnets = False
  End If

  Dim rcADisc
  Dim autoList, autoDiscError
  
  rcADisc = gMo.GetAutoDiscoveryDeviceList3(DEFAULT_GATEWAY, _
                                              MAX_HOPS, _
                                              snmpProfile, _
                                              walkSubnets, _
                                              MAX_DISCOVERY_THREADS, _
                                              autoList, _
                                              autoDiscError)
  If rcADisc = 0 Then 'OK
      '# Add discovered devices to the list
      For L = 1 To NQEXT.ItemCount(autoList, Delim)
          currentDevice = NQEXT.Item(autoList, L, Delim)
          AddDeviceToList sList, sDiscType, currentDevice, "auto"
      Next
      
  Else 'Error
      currentEventMsg = gDiscType & " Auto-Discovery Failed [" & DEFAULT_GATEWAY & "]"

      currentErrorMsg = "Auto-discovery failed for default gateway " & DEFAULT_GATEWAY & "." & vbCrLf & vbCrLf & autoDiscError
      
      NQExt.QTrace "Error from Mo.GetAutoDiscoveryDeviceList(), rc = " & rcADisc & " " & currentEventMsg
      NQExt.QTrace currentErrorMsg
      
      NQExt.MSActions ErrorLevel, currentEventMsg, AKPID, "", currentErrorMsg
  End If ' ret code from auto discovery
  
End Sub 'DevicesFromAutoDiscovery

'###############################################
'# NAME: DevicesFromFile
'#
'# DESCRIPTION:
'#
'# RETURN VALUE:
'###############################################
Sub DevicesFromFile(ByRef sList, ByRef sDiscType)
  NQExt.QTrace "DevicesFromFile"

  On Error Resume Next

  Dim oFS, oText, sLine

  bContinue = True

  Set oFS = CreateObject("Scripting.FileSystemObject")

  If (Err.Number <> 0) Then
      bContinue = False
      gRetVal = RET_ERROR
      gErrorMsg = "Error: CreateObject Scripting.FileSystemObject. ErrNo="& Err.Number & vbCrLf & Err.Description
  End If

  If (bContinue = True) Then
      
      bContinue = ofs.FileExists(DEVICE_LIST_FILE)
      
      If (Err.Number <> 0 Or bContinue = False) Then
          bContinue = False
          gRetVal = RET_ERROR
          gErrorMsg = "The file that you specified ( " & DEVICE_LIST_FILE & " ) does not exist or does not have proper access permissions."
      End If

  End If

  If (bContinue = True) Then

      Set oText = ofs.OpenTextFile(DEVICE_LIST_FILE, ForReading)
      If ((Err.Number <> 0) Or (oText Is Nothing)) Then
          bContinue = False
          gRetVal = RET_ERROR
          gErrorMsg = "Error: Could not open file (" & DEVICE_LIST_FILE & "). ErrNo=" & Err.Number & vbCrLf & Err.Description
      End If

  End If

  If (bContinue = True) Then

      While oText.AtEndOfStream = False
          sLine = oText.ReadLine
          If sLine <> "" Then
          
          AddDeviceToList sList, sDiscType, sLine, "file"
          End If
      Wend
      oText.Close
      Set oText = Nothing

  End If

  Set oFS = Nothing

End Sub 'DevicesFromFile

'###########################################
'# NAME: DiscoverDevices
'#
'# DESCRIPTION:
'#
'# RETURN VALUE:
'###########################################
Sub DiscoverDevices()
  
  NQExt.Qtrace "DiscoverDevices"
  
  On Error Resume Next
  
  If gActualDeviceCount > 0 Then
      
      Dim badCount
      Dim badList
      badCount = 0
      badList = ""
      
      '# Go through the valid devices
      For I = 0 To gActualDeviceCount-1

          ' Call the discovery method provided by the MO.
          Dim currentRetVal
          Dim currentRC
          Dim currentErrorMsg
          Dim currentEventMsg
          Dim currentXMLFile
          Dim currentMOError
          Dim currentDevice
          Dim currentDiscType
          Dim currentSnmpProfile
          
          currentRetVal = RET_SUCCESS
          currentRC = 0
          currentErrorMsg = ""
          currentEventMsg = ""
          currentDevice = gDeviceList(I)
          currentDiscType = gDiscTypes(I)
          currentSnmpProfile = gSnmpProfileStrings(I)
          
          NQExt.QTrace "currentDevice : " & currentDevice
          NQExt.QTrace "currentDiscType : " & currentDiscType
          'NQExt.Qtrace "currentSnmpProfile : " & currentSnmpProfile
          
          Err.Clear

          Dim discoveryFlags
          Dim currentDiscoveryOptionsString

          discoveryFlags = GetDiscoveryFlags()

          currentDiscoveryOptionsString = GetDiscoveryOptionsString(VENDOR_FILTER, _
                                                                    DEVICE_TYPE_FILTER, _
                                                                    DEVICE_TYPE_OVERRIDE)
                                                                    
          Dim trapReceiverInfo
          
          If PRM_DISCOVER_TRAPRECEIVER = "y" Then
          
              trapReceiverInfo = GetTrapReceiverInfo()
          
          End If                                                                       

          If (gMoVersion > 7) Or (gMoVersion = 7 And gMoSubVersion >= 2) Then
          
              NQExt.QTrace "Calling to Discover72 with " & trapReceiverInfo
              currentRC = gMo.Discover72(currentDevice, _
                                      currentSnmpProfile, _
                                      discoveryFlags, _
                                      DefaultTimeout * 60000, _
                                      currentDiscoveryOptionsString, _
                                      trapReceiverInfo, _
                                      currentDiscoveryOutput, _
                                      currentXMLFile,  _
                                      currentMOError)

          ElseIf (gMoVersion >= 6 Or (gMoVersion = 5 And gMoSubVersion >= 2)) Then
              currentRC = gMo.Discover4(currentDevice, _
                                      currentSnmpProfile, _
                                      discoveryFlags, _
                                      DefaultTimeout * 60000, _
                                      currentDiscoveryOptionsString, _
                                      currentDiscoveryOutput, _
                                      currentXMLFile,  _
                                      currentMOError)

              NQExt.QTrace "After call to Discover4, err = " & Err.Number & ", err = " & currentRC
          Else
              currentRC = gMo.Discover3(currentDevice, _
                                      currentSnmpProfile, _
                                      discoveryFlags, _
                                      DefaultTimeout * 60000, _
                                      currentXMLFile,  _
                                      currentMOError)
          End If

          If Err.Number <> 0 Then
              currentRetVal = RET_ERROR

              currentErrorMsg = "NetworkDevice.Discover returned " & Err.Number & vbCrLf & Err.Description

              ' error code 438 indicates an invalid COM function call
              ' which is most likely caused by using an up-level script
              ' with a back-level agent
              If Err.Number = 438 Then
                  currentErrorMsg = currentErrorMsg & vbCrLf & vbCrLf & _
                      "A possible cause is a back-level NetworkDevice agent." & vbCrLf & _
                      "Please check to make sure that the latest" & vbCrLf & _
                      "NetworkDevice agent is installed on the proxy," & vbCrLf & _
                      "then execute the Discovery job again."
              End If
          Else
              If currentRC < 0 Then
                  currentRetVal = RET_ERROR
                  
                  currentErrorMsg = "NetworkDevice.Discover returned " & currentRC & vbCrLf & vbCrLf & currentMOError
              ElseIf currentRC > 0 Then
                  currentRetVal = RET_WARNING

                  currentErrorMsg = "NetworkDevice.Discover returned " & currentRC & vbCrLf & vbCrLf & currentMOError
              End If
          End If

          If currentRetVal = RET_SUCCESS Or currentRetVal = RET_WARNING Then
              
              Dim currentDeviceName
              currentDeviceName = GetDeviceName(currentXMLFile)

              NQEXT.QTrace "checking for duplicates - " & currentDeviceName & " [" & currentDevice & "]"

              If IsDeviceDiscovered(currentDeviceName, currentDevice) Then
                  NQEXT.QTrace "device is duplicate (name/address) - " & currentDeviceName & " [" & currentDevice & "]"

                  gDeviceIsDuplicate(I) = True
              End If

              gDeviceNames(I) = currentDeviceName
          End If

          Select Case currentRetVal
          Case RET_SUCCESS
              If gDeviceIsDuplicate(I) = False Then

                  NQExt.MSLongActions InfoLevel, gMoVersionString, "AKP_DISCOVERY", gDiscType, currentXMLFile, True
                  
                  If DO_EVENT = "y" Then
                      currentEventMsg = gDiscType & " Discovery OK [" & currentDevice & "]"
                      
                      If currentErrorMsg = "" Then
                          currentErrorMsg = gDiscType & " Discovery was successful."
                      End If
                      
                      NQExt.QTrace currentEventMsg & ", " & currentErrorMsg
      
                      NQExt.MSActions InfoLevel, currentEventMsg, AKPID, "", currentErrorMsg
                  End If
              Else 
                  ' Delete the file
                  DeleteFile(currentXMLFile)
              End If

          Case RET_WARNING
              If gDeviceIsDuplicate(I) = False Then
                  currentEventMsg = gDiscType & " Discovery Partially Successful [" & currentDevice & "]"

                  NQExt.MSLongActions InfoLevel, gMoVersionString, "AKP_DISCOVERY", gDiscType, currentXMLFile, True
                  
                  If currentErrorMsg = "" Then
                      currentErrorMsg = gDiscType & " Discovery Partially Successful."
                  End If
                  
                  NQExt.QTrace "Error in DiscoverDevices(), rc = " & currentRetVal & " " & currentEventMsg
                  NQExt.QTrace currentErrorMsg
                 
                  NQExt.MSActions WarningLevel, currentEventMsg, AKPID, "", currentErrorMsg
              End If

          Case Else 'including RET_ERROR
              badCount = badCount + 1
              badList = badList & vbCrlf & currentDevice
              
              currentEventMsg = gDiscType & " Discovery Failed [" & currentDevice & "]"
              
              ' Delete the file
              DeleteFile(currentXMLFile)

              If (currentDiscType <> "range") Then
                  NQExt.QTrace "Error in DiscoverDevices(), rc = " & currentRetVal & " " & currentEventMsg
                  NQExt.QTrace currentErrorMsg
                  
                  NQExt.MSActions ErrorLevel, currentEventMsg, AKPID, "", currentErrorMsg
              End If
          End Select
      Next
      
      '# For range we don't send events immediately for every failed device.
      '# We will report them now all together.
      If (DEVICE_RANGE <> "" And badCount > 0) Then
          currentEventMsg = gDiscType & " Discovery Failed"
          
          currentErrorMsg =   "Discovery for the specified range (" & DEVICE_RANGE & ") failed " & vbCrlf & _
                              "to locate devices at the following " & badCount & " addresses: " & vbCrlf & _
                              badList & vbCrlf & vbCrlf & _
                              "There are many reasons why these device(s) could not be " & vbCrlf & _
                              "found, including:" & vbCrlf & _ 
                              "- The device is down or not reachable over the network." & vbCrlf & _ 
                              "- The device is too busy to respond to SNMP requests." & vbCrlf & _ 
                              "- The device is running SNMPv3, but SMNPv1/v2 information " & vbCrlf & _
                              "was entered in Security Manager." & vbCrlf & _ 
                              "- The device is running SNMPv1/v2, but v3 information was " & vbCrlf & _
                              "entered in Security Manager." & vbCrlf & _ 
                              "- The device is running SNMPv3, and an invalid user name, " & vbCrlf & _
                              "context, authentication protocol and password, or encryption " & vbCrlf & _
                              "protocol and password were entered in Security Manager." & vbCrlf & vbCrlf & _
                              "Please refer to the ""Configuring SNMP Permissions "" chapter in " & vbCrlf & _
                              "the Network Device Management Guide for more information."
          
          NQExt.QTrace "Error in DiscoverDevices(), " & currentEventMsg
          NQExt.QTrace currentErrorMsg

          NQExt.MSActions ErrorLevel, currentEventMsg, AKPID, "", currentErrorMsg
      End If
      
  End If
End Sub 'DiscoverDevices

'##############################################
'# NAME: GetTrapReceiverInfo
'#
'# DESCRIPTION: Build zn XML string representing Trap receiver
'#  information. 
'#
'# RETURN VALUE: String
'#
'##############################################
Function GetTrapReceiverInfo()

  Dim trapInfo
      
  trapInfo = "<trap_receiver_info>"
  
  trapInfo = trapInfo & "<ip_version>" & DEFAULT_TRAPRECEIVER_IPVERSION & "</ip_version>" '& vbCrlf 
  
  trapInfo = trapInfo & "<ip>" & PRM_TRAP_RCV_IP_ADDRESS & "</ip>" '& vbCrlf
  
  trapInfo = trapInfo & "<port>" & PRM_TRAP_RCV_PORT & "</port>" '& vbCrlf

  trapInfo = trapInfo & "</trap_receiver_info>"
  
  GetTrapReceiverInfo = trapInfo
  
  'NQExt.QTrace "GetTrapReceiverInfo: " & GetTrapReceiverInfo

End Function 
  ]]>
</Script>
</ScriptDef>

