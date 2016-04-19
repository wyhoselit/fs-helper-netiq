
#!/bin/sh
#
# setenv_AM60.sh - Set up the environment as necessary in order to execute the
#                  perl included with the NetIQ Unix Agent for AppManager 6.0
#
# Usage: . setenv_AM60.sh
#


g_netiqDir="AGENT_DIRECTORY/AM60"


if [ ! -d "$g_netiqDir/UnixAgent" ] ; then
    echo "ERROR: $g_netiqDir does not appear to be a valid netiq directory."
    exit 1
fi


echo "Setting environment variables for AM60"


BUILD_AM_VERSION=AM60
export BUILD_AM_VERSION


g_archName=""
g_perlArch=""
g_jreArch=""


NQMAGT_HOME=$g_netiqDir/UnixAgent
export NQMAGT_HOME


case `uname` in
    'AIX')
        LIBPATH=$g_netiqDir/UnixAgent/lib
        export LIBPATH

        g_perlArch=aix-thread-multi
        g_jreArch=.
        ;;

    'HP-UX')
        SHLIB_PATH=$g_netiqDir/UnixAgent/lib
        SHLIB_PATH=$SHLIB_PATH:$g_netiqDir/jre/lib/PA_RISC
        SHLIB_PATH=$SHLIB_PATH:$g_netiqDir/jre/lib/PA_RISC/hotspot
        export SHLIB_PATH

        g_perlArch=PA-RISC1.1-thread-multi
        g_jreArch=PA_RISC2.0
        ;;

    'Linux')
        LD_LIBRARY_PATH=$g_netiqDir/UnixAgent/lib
        LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$g_netiqDir/UnixAgent/lib/perl5/5.6.1/i686-linux-thread-multi/CORE
        LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$g_netiqDir/jre/lib/i386
        LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$g_netiqDir/jre/lib/i386/server
        export LD_LIBRARY_PATH

        g_perlArch=i686-linux-thread-multi
        g_jreArch=i386
        ;;

    'SunOS')
        LD_LIBRARY_PATH=$g_netiqDir/UnixAgent/lib
        LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$g_netiqDir/jre/lib/sparc
        export LD_LIBRARY_PATH

        g_perlArch=sun4-solaris-thread-multi
        g_jreArch=sparc
        ;;
esac

    
perl58_dir="$g_netiqDir/UnixAgent/lib"

PERL5LIB="$perl58_dir/5.8.2"
PERL5LIB="$PERL5LIB:$perl58_dir/5.8.2/$g_perlArch"
PERL5LIB="$PERL5LIB:$perl58_dir/5.8.2/$g_perlArch/auto"
PERL5LIB="$PERL5LIB:$perl58_dir/site_perl/5.8.2"
PERL5LIB="$PERL5LIB:$perl58_dir/site_perl/5.8.2/$g_perlArch"
PERL5LIB="$PERL5LIB:$perl58_dir/site_perl/5.8.2/$g_perlArch/auto"

#
# Perl 5.6.1 is required for AIX support
#

perl56_dir="$g_netiqDir/UnixAgent/lib/perl5"

PERL5LIB="$PERL5LIB:$perl56_dir/5.6.1"
PERL5LIB="$PERL5LIB:$perl56_dir/5.6.1/$g_perlArch"
PERL5LIB="$PERL5LIB:$perl56_dir/5.6.1/$g_perlArch/auto"
PERL5LIB="$PERL5LIB:$perl56_dir/site_perl/5.6.1"
PERL5LIB="$PERL5LIB:$perl56_dir/site_perl/5.6.1/$g_perlArch"
PERL5LIB="$PERL5LIB:$perl56_dir/site_perl/5.6.1/$g_perlArch/auto"

jrelib_dir="$g_netiqDir/jre/lib"

PERL5LIB="$PERL5LIB:$jrelib_dir/$g_jreArch"

export PERL5LIB



