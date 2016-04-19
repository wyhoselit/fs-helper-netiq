##############################################################################
#
# $Id: $
#
# This is the master makefile to build Applications. Application builds
# consist of the following steps:
#
#		setup			:	Configure the environment for the build
#		import			:	Import network files to the local build tree
#		make targets	:	Build
#		package			:	Create packages for distribution
#		export			:	Distribute the packages for consumption
#
##############################################################################


#
# Main targets:
#
#	all		standard Applications build (default)
#	setup	generate required configuration files
#
# Define "all" here to make it the default.
#

all::



#-----------------------------------------------------------------------------
# macro definitions
#
#-----------------------------------------------------------------------------

#
# general macro definitions
#
SUBMAKE		= call build\submake.bat
MAIN		= main
# configure build to use perl 5.8.4 specifically, if it is available
# otherwise whatever perl is found in your current PATH environment variable is used
!IF EXISTS(\\ralfs01\Engineering\Development\tools\perl584\bin\perl.exe)
PERL		= \\ralfs01\Engineering\Development\tools\perl584\bin\perl.exe
!ELSE
PERL            = perl
!ENDIF

#
# directory macro definitions
#


#
# file macro definitions
#
APP_MODULE_VERSIONS	= AppVersionsBuildLog.txt



#-----------------------------------------------------------------------------
# Import custom settings and additional targets.
#
#-----------------------------------------------------------------------------

#
# config.mak
#
# This is a manually created file that specifies application build overrides.
#
#	SDK_DIR = C:\SJCDepot\3rdparty\SDK
#	REF_DIR = \\group-server\malibu
#
# When you modify this file, the changes do not take effect until you
# "nmake clean" and then "nmake setup".
#
# If config.mak does not exist, it defaults to a DOS-only, partial build using
# the values in build\tmpl.mak.
#

INCLUDE_MAK = config.mak
!IF EXISTS($(INCLUDE_MAK))
!INCLUDE $(INCLUDE_MAK)
!ELSE
!MESSAGE Note: $(INCLUDE_MAK) does not exist, assuming default DOS build.
!ENDIF


#
# export.mak
#
# This makefile contains targets to be used for publishing build results.
#

EXPORT_MAK = build\export.mak
!IF EXISTS($(EXPORT_MAK))
!INCLUDE $(EXPORT_MAK)
!ELSE
!MESSAGE Warning: $(EXPORT_MAK) does not exist, export targets not available
!ENDIF


#-----------------------------------------------------------------------------
# Rules
#-----------------------------------------------------------------------------

#
# all
#
# Sets up the default environment and builds the avaialable applications. 
#

all:: setup import applications
	@echo $@ built successfully


#
# applications
#
# Build "main" for specified applications. The default/generic case is
# to build any existing application. To override, specify the wanted
# applications in the APP_TARGETS macro in config.mak
#

applications::
!IF "$(APP_TARGETS)" != ""
	-for %d in ($(APP_TARGETS)) do $(SUBMAKE) %d\$(MAIN)
!ELSE
	-for /D %d in (*) do $(SUBMAKE) %d\$(MAIN)
!ENDIF


#
# unix_applications
#
# Build "main" for unix modules, both UNIX side and Windows.
#

unix_applications: setup unix_build applications


#
# unix_build
#
# Build the unix portion of unix app modules.
#
# TODO: should pass in the -r option, but the thirdpartydir is defined
# in tmpl.mak. So, how to get to it from here?

unix_build:
	$(PERL) build\build_unix_modules.pl


#
# import
#

import::



#
# export
#

export::


#
# setup
#
# Setup the environment and such to perform the build. This target
# may also contain any special tasks that must be done.
#
# In principle top.mak should be part of build\setup, but if we generate it
# here, we can use the trick of running "cd" on a continuation line.
#

SETUP_LIST		= build\env-local.mak build\top.mak 
SETUP_DIRS		= include\. lib\. $(LOCAL_TARBALL_DIR)\.

pre_setup:
	set APP_BUILD_PERL=$(PERL)
		 
setup: pre_setup $(SETUP_DIRS) $(SETUP_LIST) app_buildnumbers
	

build\env-local.mak::
	$(SUBMAKE) build\setup

build\top.mak::
	( echo TOP_DIR = \&& cd ) > $@.tmp
	move $@.tmp $@

$(SETUP_DIRS) :
	mkdir $@


#
# app_buildnumbers
#
# Increment the build number for each available application.
#

app_buildnumbers::
!IF "$(APP_TARGETS)" != ""
	-for %d in ($(APP_TARGETS)) do $(SUBMAKE) %d\$(MAIN) incrementBuildNumber
!ELSE
	-for /D %d in (*) do $(SUBMAKE) %d\$(MAIN) incrementBuildNumber
!ENDIF


#
# clean targets
#
# The clean targets are responsible for removing build-generated
# files. Ideally, after executing the clean target, the directory
# should appear as if a P4 sync just occurred.
#
#

CLEAN_DIRS = $(SETUP_DIRS) \
	AIG s1files \
    InstallPackages \
	LOG \


clean: clean_apps clean_setup clean_dirs
	@echo Finished cleaning.


clean_apps:
!IF "$(APP_TARGETS)" != ""
	-for %d in ($(APP_TARGETS)) do $(SUBMAKE) %d\$(MAIN) clean
!ELSE
	-for /D %d in (*) do $(SUBMAKE) %d\$(MAIN) clean
!ENDIF


clean_setup:
	-del /f /q $(SETUP_LIST)
	-del /f /q $(APP_MODULE_VERSIONS)


clean_dirs:
	-for %d in ($(CLEAN_DIRS)) do rmdir /q /s %d


