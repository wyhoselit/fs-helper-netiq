NQWIN32 Example Scripts
-----------------------

These sample VB Scripts show some of the capabilities of the new Win32 Managed Object provided by AppManager V4.0. The methods used in these scripts can be used as provided, within standalone VB Scripts or within Knowledge Scripts. If used in a KS, the object NQWINEXT is implicit and therefore does not need to be prepared within the script.

All of these sample scripts are designed to run either with cscript or the utility NETIQCMD.EXE, so invoking a script is either via:-

cscript script.vbs

Or

netiqcmd script.vbs

If you have Windows Scripting Host installed, or Windows 2000 installed, then you need to explicitly use cscript or modify your shell to use cscript by default (cscript //h:cscript).


In all cases, the main routine is held in Sub MainProcess()


FileResource.vbs
----------------

This script shows how to get the file attributes of any file. By default, the file version is displayed - so this script will work best with an executable or dll file. The input parameter is:-

/FILE=		Name of file, if no file is specified then c:\winnt\system32\hall.dll is used

Example usage:-

netiqcmd FileResource.vbs /file=c:\winnt\system32\hal.dll


GenericAPI
----------

AppManager V4 provides a method for calling almost any Win32 or other API function providing the function definition and location is known. This example shows how to call the Win32 API GetComputerNameW.

Example usage:-

netiqcmd GenericAPI.vbs



GetComputerName.vbs
-------------------

This script uses the Win32 MO to return the local computer name. There are no input parameters.

Example usage:-

netiqcmd GetComputerName.vbs


GetDiskSpace.vbs
----------------

This script will return the disk space and free space for the specified device using the WIn32 MO to call both the GetDiskFreeSpace and GetDiskFreeSpaceEX API's. The second of these API's will return the total free space on a volume and the amount of free space availble to the caller (i.e. if disk quotas are enabled). The input parameter is:-

/DISK=		Volume to evaluate, if no volume is specified then C: is used

Example usage:-

netiqcmd GetDiskSpace.vbs /DISK=D:


NetMessageBufferSend.vbs
------------------------

This script uses the Win32 MO to send a broadcast message. The input parameters are:-

/TO=		NetBIOS name to send the message to, if not specified then local computer name is used
/FROM=		Name to send 'from', if not specified then "NetIQ Win32 COM Object!" is used
/MSG=		Message to send, if not specified then "A short uninteresting message" is used

Example usage:-

netiqcmd NetMessageBufferSend.vbs /to=myserver /from="My name" /message="Hello me"


RegQueryValue and RegSetValue.vbs
---------------------------------

These scripts just show how to manipulate the registry using the Win32 MO. Use RegSetValue with care as it will modify the registry.

RegQueryValue has been configured to show the value of the key HKLM\SOFTWARE\NetIQ\AppManager\4.0\InstallPath and HKLM\SOFTWARE\NetIQ\AppManager\4.0\NetIQMC\Port

RegSetValue has been configured to firstly display these registry key values, then to modify them and then to reset to the original values.

Use these scripts with care, and to act as a guide for how to modify the registy.


-----------------------------------------------------------
Copyright (c) 1996  - 2004 NetIQ Corp. All rights reserved.
