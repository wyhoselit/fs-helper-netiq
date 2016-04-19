##############################################################################
#
# $Id: $
#
# Application build configuration
#
##############################################################################


#-----------------------------------------------------------------------------
# Specify available AM Versions.
#
#-----------------------------------------------------------------------------


#-----------------------------------------------------------------------------
# Specify the reference directory.
#
# If defined, the following macros are written to build\env-local.mak and will
# override default locations specified in build\tmpl.mak. The following
# macros can be overridden here:
#
#	REF_DIR			: Reference build with NetIQ include and lib folders
#	REF_BUILD_DIR	: Network location containing AM reference builds
#	SDK_DIR			: 3rd party SDK location 
#	THIRDPARTY_DIR	: Network location hosting 3rdparty directories
#
#-----------------------------------------------------------------------------

#REF_DIR 		=
#REF_BUILD_DIR	=

#SDK_DIR			= 
#THIRDPARTY_DIR	=


#-----------------------------------------------------------------------------
# Specify the APP_TARGETS to build
#
# By default, the build attempts to make any subdirectory below $(TOP_DIR).
# However, the directories to be built can be overridden here.
#
#-----------------------------------------------------------------------------

#APP_TARGETS	=


