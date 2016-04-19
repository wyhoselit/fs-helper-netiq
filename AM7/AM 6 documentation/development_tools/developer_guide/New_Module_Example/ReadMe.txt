AppManager Discovery
====================

Background
----------

The files included here are by way of an example in how AppManager can support building custom application support with minimal effort. It is possible to add custom application support to the TreeView and build a new View tab to show all servers that have been discovered with that application. Normally this would involve using a custom DLL which is used to build the view, but it can be achieved simply by using a KS.

The AppManager discovery shows how to build a custom View for AppManager, including a number of properties for an AppManager server that might be useful in the TreeView such as the services running, the type of AppManager server (agent, Management Server etc.) and which Managed Objects are installed.

This is an example only and could be used as the basis for developing monitoring scripts for AppManager, or as an example for building other custom application support.

NetIQ are releasing an SDK for AppManager which contains detailed information on building custom AppManager monitoring. Contact your sales representative for more information.

AM_ObjType.xml
--------------

This is the XML definition for the new Object Types that are used by the AppManager discovery. In order to check in the new monitoring KSs (AppManager_CheckMSIOC.qml and AppManager_HealthCheck.qml), this file must be used to build the new Object Types. To do this, use TypeUtil.exe (located in <path>\NetIQ\AppManager\bin). Usage is:-

typeutil checkin <server>:<database>:<userid>:<password> am_objtype.xml

Replace <server>, <database>, <userid> and <password> with the relevant values. If using Windows Authentication, <userid> and <password> can be ommitted. Once this has been done, the KSs can be checked in to the repository either via the console or using the command line utility kscheckin.exe.

The Discovery KS can be checked in whether the Object Types have been checked in or not.

Discovery_AppManager
--------------------

This is the script that "discovers" AppManager resources and builds the AppManager View if it does not already exist. Simply drop this KS on any servers you wish to discover.

AppManager_CheckMSIOC.qml
-------------------------

This KS monitors the size of the three MS PIOC files - Data, Event and JobStat. The PIOC files are cache files for the MS and if enabled (which is the default), are used by the MS to store data before it is inserted into the Repository. If a PIOC file is full then the related information cannot be accepted by the MS. For example, if the Event PIOC file is full then no agent can forward events to the MS, and instead must cache that information locally.

The KS can only be dropped on a Management server (role type Management Server). You can choose individually whether to monitor each IOC, and what threshold (percent utilisation) to check. You may also collect data for each file.

AppManager_HealthCheck.qml
--------------------------

This KS monitors the AppManager services (netiqmc, netiqccm, netiqms) and will restart them if they are found to be "down". This is an example script as - obvioulsy - it cannot run if the netiqmc service is down.


-----------------------------------------------------------
Copyright (c) 1996  - 2004 NetIQ Corp. All rights reserved.
