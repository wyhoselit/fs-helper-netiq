AppManager Software Developers' Kit
Version 2.0
File README.TXT
Last updated October 2004

Copyright (C) 2004 NetIQ Corporation.
All rights reserved.


For technical support:
----------------------
NetIQ Web-based Support Resources:
        http://www.netiq.com/support/am/default.asp

Telephone:
    Europe, Middle East and Africa:
        +353 (0) 91 -782 677

    North America and the rest of the world:
        +1 503-223-3023


--------------------------------------------------------------
YOU ARE ADVISED TO REVIEW THIS DOCUMENT CAREFULLY BEFORE
INSTALLING AND USING THE APPMANAGER SOFTWARE DEVELOPERS' KIT.
--------------------------------------------------------------


Environment
-----------

AppManager Software Developers' Kit (SDK) helps you create application
modules for:

  - AppManager 5.0.1 with Service Pack 1

  - AppManager 6.0

For AppManager 5.0.1, the SDK helps produce application modules for
the following environments:

  - Windows NT Server (4.0, SP6a or later) 
    Windows 2000 Server (SP2 or later)
    Windows Server 2003

  - Solaris 2.6, 2.7, 2.8 and 2.9*
  
  - Red Hat Linux 7.0, 7.1, 7.2, 7.3, 8.0*, and AS 2.1*

  - IBM AIX 4.3.3, 5L 5.1, 5.2* 

  - HP-UX 11.0x, 11.1x (11i)

    * requires AppManager UNIX agent 2.0, SP1 


For AppManager 6.0, the following environments are supported:

  - Windows 2000 Server (SP3 or later)
    Windows Server 2003

  - Solaris 2.7, 2.8 and 2.9
  
  - Red Hat Linux AS 2.1, AS 3.0, ES 3.0 

  - IBM AIX 4.3.3, 5L 5.1, 5.2

  - HP-UX 11.0x, 11.1x (11i)

  - SuSe Linux Enterprise Server 8



This README file advises you of Known Limitations and provides 
installation instructions.



Installation Instructions
-------------------------

Copy the NQAMSDK.zip file onto a Windows computer and 
extract the files from the zip file.  The documentation
assumes that the files are extracted to C:\AM_SDK, but you
are free to place them elsewhere.



Known Limitations
-----------------

The code generation tools are only supported on Windows.
Despite this limitation, the code that these tools produce
can be compiled on Windows or UNIX.



Known Problems
--------------
1. The SDK's include files contain Windows-style end-of-line 
   characters. If you transfer these files to a UNIX system by 
   using tar to create an archive file that you subsequently FTP 
   to the target system, the Windows-style characters are 
   preserved. On an HP-UX system, these characters will prevent 
   your managed object from compiling.

   To confirm the presence of these characters on a UNIX system, 
   open any of the include files with an editor such as vi, and  
   look for the ^M at the end of each line.

   To work around this problem, you can run dos2unix on each of 
   the include files before they are archived into the tar file.
   Or you can FTP each of the include files individually in ASCII
   mode (set prompt off and mput *). In the latter case, FTP will 
   automatically convert Windows-style end-of-line characters to 
   the UNIX line feed character.

