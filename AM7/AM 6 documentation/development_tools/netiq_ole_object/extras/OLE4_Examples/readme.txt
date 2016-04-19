NetIQOLE V4.0 Example Scripts
-----------------------------

These sample scripts show some of the methods and properties available through NetIQOLE with AppManager V4.0

All of these sample scripts are designed to run either with cscript or the utility NETIQCMD.EXE, so invoking a script is either via:-

cscript script.vbs

Or

netiqcmd script.vbs

If you have Windows Scripting Host installed, or Windows 2000 installed, then you need to explicitly use cscript or modify your shell to use cscript by default (cscript //h:cscript).


In all cases, the main routine is held in Sub MainProcess()

For all scripts, the following parameters are available:-

/SERVER=	Name of Repository server (SQL Server). If not specified, the local server name is used
/QDB=		Name of Repository database. If not specified, QDB is used
/TRUSTED=	Use SQL integrated security (1) or standard security (0). If not specified, trusted is used
/UID=		SQL Login id - ignored if trusted security used. If not specified, sa is used
/PWD=		SQL password - ignored if trusted security used. If not specified a blank password is used


CreateJob.vbs
-------------

This script submits a new job to a server. The default schedule and parameters are used. The parameters are:-

/TARGET=	Name of drop target. If not specified, the value of /SERVER is used
/KS=		Name of KS to run. If not specifed, NT_CpuLoaded is used

NetIQOLE will handle type matching, so that a job will not be created on a machine that cannot support that job.

Example usage:-

netiqcmd CreateJob.vbs /server=myqdbserver /target=myserver /ks=NT_MemUtil

CreateJobMultiMachine.vbs
-------------------------

This is similar to CreateJob except that it is possible to specify more than one server as the drop target. In this case, one parent job is created with one child job per target machine. The input parameters are:-

/TARGET=	Name of drop target(s). Specify as a comma separated list. If not specified, the value of /SERVER is used
/KS=		Name of KS to run. If not specifed, NT_CpuLoaded is used

Example usage:-

netiqcmd CreateJobMultiMachine.vbs /taget=myserver1,myserver2


CreateJobWithParameters.vbs
---------------------------

This is similar to CreateJob except that it allows you to specify one parameter that you wish to change the value of. This serves as an example for how you woul modify any parameter at the time of subitting a job via NetIQOLE. The parameter must be valid - one way of verifying valid parameters woulb be to use the script ListParameters.vbs.

Parameters for this script are:-

/TARGET=	Name of drop target. If not specified, the value of /SERVER is used
/KS=		Name of KS to run. If not specifed, NT_CpuLoaded is used
/PARAM=		Name of parameter to change. No default, must be specified
/SETTING=	Value to set this parameter. No default, must be specified

Use with care as no validation is done on the parameter setting - ie if you try to specify a string for an integer value. This is an example KS to show how to modify parameters.

Example usage:-

netiqcmd CreateJobWithParameters /param=DO_EVENT /setting=n


FetchKSCategories.vbs and FetchKSNames.vbs
------------------------------------------

These scripts do not use NetIQOLE. They are included to show how it is possible to obtain a list of KS groups/categories and a list of all available KS's from a server.


IsKSRunning.vbs
---------------

This script will verify whether a specific KS is running as a job on the specified computer. The paramters are:-

/TARGET=	Name of computer to check. If not specified, the value of /SERVER is used
/KS=		Name of KS to run. If not specifed, NT_CpuLoaded is used

Example usage:-

netiqcmd IsKSRunning.vbs /target=myserver


ListJobParameters.vbs
---------------------

This script will list the available parameters and their current values for the specified job. The parameter is:-

/JOBID=		Job ID to check. No default, must be specified

Example usage:-

netiqcmd ListJobParameters.vbs /server=myqdbserver /jobid=23


ListParameters.vbs
------------------

This script is similar to ListJobParameters except that it will list the available parameters and their default settings for a KS. This could be useful to obtain valid parameters when using CreateJobWithParameters. The parameter is:-

/KS=		KS to display. If not specified, NT_CpuLoaded is used

Example usage:-

netiqcmd ListParameters /KS=NT_MemUtil


ModifyJob.vbs
-------------

This script shows how to use NetIQOLE to modify the values set on a running job. The parameters are:-

/JOBID=		Job to modify. No default, must be specified
/PARAM=		Name of parameter to change. No default, must be specified
/SETTING=	Value to set this parameter. No default, must be specified

Example usage:-

netiqcmd ModifyJob.vbs /JobID=24 /param=DO_DATA /setting=y


CreateEvent.vbs
----------------
A VB Script to create an event.... Similar to the others, the parameters are:-

/SERVER=	QDB Server, default is local server
/QDB=		QDB Name, default is QDB
/UID=		User ID, default is sa
/PWD=		Password, default blank
/TRUSTED=	Trusted connection? (0=no, 1=yes) Default Trusted - so UID/PWD ignored

Specific parameters for this script:-

/TARGET=	Machine to raise the event against, default is SERVER
/DETAIL=	Detail message, default is a test message
/SHORT=	Short message, default is 1st 25 characters of DETAIL
/OBJECT=	Object in treeview, default is NT_MachineFolder (could be NT_LogicalDiskObj=C: for example)
/JOBID=	Job id to tie this event to, default is 0 (no job)
/SEVERITY=	Severity for event, default is 5

Example usage:-

netiqcmd CreateEvent /target=myserver /detail="I want to test generating an event" /short="Problems, problems" /severity=1


-----------------------------------------------------------
Copyright (c) 1996  - 2004 NetIQ Corp. All rights reserved.
