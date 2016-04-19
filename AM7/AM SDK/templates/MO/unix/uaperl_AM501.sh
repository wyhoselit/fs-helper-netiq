#!/bin/sh
#
# uaperl_AM501.sh - Run the given command using the Unix Agent perl executable.
#
# Usage: uaperl_AM501.sh <command>
#

g_netiqDir="AGENT_DIRECTORY/AM501"


if [ ! -d "$g_netiqDir/UnixAgent" ] ; then
    echo "ERROR: $g_netiqDir does not appear to be a valid netiq directory."
    exit 1
fi


if [ "$BUILD_AM_VERSION" = "" ] ; then
    echo "ERROR: BUILD_AM_VERSION is not set."
    exit 1
fi
if [ "$BUILD_AM_VERSION" != "AM501" ] ; then
    echo "ERROR: BUILD_AM_VERSION must be 'AM501'."
    echo "       Use setenv_AM501.sh to set BUILD_AM_VERSION."
    exit 1
fi


if [ "$NQMAGT_HOME" = "" ] ; then
    echo "ERROR: NQMAGT_HOME is not set."
    exit 1
fi


case `uname` in
    'AIX')
        if [ "$LIBPATH" = "" ] ; then
            echo "ERROR: LIBPATH is not set."
            exit 1
        fi
        ;;

    'HP-UX')
        if [ "$SHLIB_PATH" = "" ] ; then
            echo "ERROR: SHLIB_PATH is not set."
            exit 1
        fi
        ;;

    'Linux')
        if [ "$LD_LIBRARY_PATH" = "" ] ; then
            echo "ERROR: LD_LIBRARY_PATH is not set."
            exit 1
        fi
        ;;

    'SunOS')
        if [ "$LD_LIBRARY_PATH" = "" ] ; then
            echo "ERROR: LD_LIBRARY_PATH is not set."
            exit 1
        fi
        ;;
esac


if [ "$PERL5LIB" = "" ] ; then
    echo "ERROR: PERL5LIB is not set."
    exit 1
fi


#
# Note the use of $@ rather than $*.  This is necessary to quote each
# individual argument, rather than quoting the whole argument string.
#
exec $g_netiqDir/UnixAgent/bin/perl "$@"
