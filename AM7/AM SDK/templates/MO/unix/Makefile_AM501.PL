#
# Usage: uaperl_AM501.sh Makefile.PL 
#

use ExtUtils::MakeMaker;
use Config;

my($uname, $cc, $opt, $incs, $libs, $objs, $lobjs, $os_dir);

my $AM_ver      = "AM501";
my $netiq_dir   = "AGENT_DIRECTORY/$AM_ver";
my $SDK_dir     = "SDK_DIRECTORY";
my $SDK_inc_dir = "$SDK_dir/include";
my $SDK_lib_dir = "$SDK_dir/$AM_ver/lib";

chomp($uname = `uname`);

#
# Set OS-specific values.
#
if ($uname eq "AIX") {
    $os_dir = "aix";
    $cc = "/usr/vacpp/bin/xlC_r";
    $opt = "-D$AM_ver -DAIX -I/usr/vacpp/include -qcpluscmt -+";
}
elsif ($uname eq "HP-UX") {
    $os_dir = "hpux";
    $cc = "aCC";
    $opt = "-AA -D$AM_ver -DHPUX +W 749,829";
}
elsif ($uname eq "Linux") {
    $os_dir = "linux";
    $cc = "g++";
    $opt = "-D$AM_ver -DLINUX";

    $libs = "-L$SDK_lib_dir/linux "
          . "-L$netiq_dir/UnixAgent/lib "
          . "-L$netiq_dir/jre/lib/i386/server "
          . "-L$netiq_dir/UnixAgent/lib/perl5/5.6.1/i686-linux-thread-multi/CORE "
          . "-lnqamsdk -lNqMutex -lAgentProvider -lperl -ljvm -lstdc++";
}
elsif ($uname eq "SunOS") {
    $os_dir = "solaris";
    $cc = "CC";
    $opt = "-D$AM_ver -DSOLARIS -KPIC";

    $libs = "-L$SDK_lib_dir/solaris "
          . "-L$netiq_dir/UnixAgent/lib "
          . "-L$netiq_dir/UnixAgent/lib/perl5/5.6.1/sun4-solaris-thread-multi/CORE "
          . "-L$netiq_dir/jre/lib/sparc/client "
          . "-lnqamsdk -lNqMutex -lAgentProvider -lperl -ljvm -lCstd -lCrun";
}
else {
    print "$uname is not a supported operating system.\n";
    exit 1;
}

#
# Set the necessary include directory compiler switches.
#
$incs = "-I$SDK_inc_dir";

#
# Set the list of object files that make up the Perl wrapper.
#
$objs = 'AMSDK.o '
      . 'AMSDKUtil.o '
      . 'PBaseMO.o '
      . 'PException.o '
      . 'PExtWrapper.o '
      . 'PAMEnvironment.o '
      . 'PTreeViewObjectResults.o '
      . 'PXmlDetailBuilder.o '
      . 'PValue.o '
@@O_FILES@@
#
# Add application-specific object files to the list.  It is assumed that all
# application-specific source files are in the parent directory of this one.
#
@@OBJ_FILES@@
#
# Since the source files in the ../common directory actually compile to produce
# object files in this directory, we need to remove the "../common/" from these and
# specify the modified list as the list of object files to link.
#
($lobjs = $objs) =~ s/\.\.\/common\///g;

#
# HP-UX does not allow static libraries to be specified via a -l switch,
# so we add the SDK library to the list of object files.
#
if ($uname eq "HP-UX") {
    $objs  .= " $SDK_lib_dir/hpux/libnqamsdk.a";
    $lobjs .= " $SDK_lib_dir/hpux/libnqamsdk.a";
}

#
# Override the cflags method to remove the -Ae option from the compiler
# command line on HP-UX, so that our C++ files are compiled properly.
#
sub MY::cflags
{
    package MY; # so that "SUPER" works right

    my $inherited = shift->SUPER::cflags(@_);
    if ($uname eq "HP-UX") {
        $inherited =~ s/-Ae\b//gm;
    }
    return $inherited;
}

#
# Override the const_config method to force aCC to be used as the linker
# on HP-UX, because ld cannot link object files generated from C++ sources.
#
sub MY::const_config
{
    package MY; # so that "SUPER" works right

    my $inherited = shift->SUPER::const_config(@_);
    if ($uname eq "HP-UX") {
        $inherited =~ s/^LD = .*/LD = aCC/gm;
        $inherited =~ s/ \+vnocompatwarnings//gm;
    }
    return $inherited;
}

#
# Override the tools_other method to force aCC to be used as the linker
# on HP-UX, because ld cannot link object files generated from C++ sources.
#
sub MY::tools_other
{
    package MY; # so that "SUPER" works right

    my $inherited = shift->SUPER::tools_other(@_);
    if ($uname eq "HP-UX") {
        $inherited =~ s/^LD = .*/LD = aCC/gm;
        $inherited =~ s/ \+vnocompatwarnings//gm;
    }
    return $inherited;
}

#
# Override the const_loadlibs method.
#
sub MY::const_loadlibs
{
    package MY; # so that "SUPER" works right

    if ($^O eq 'aix') {
        return "LDLOADLIBS = -bh:5 -brtl -ldl"
         . " -L$SDK_lib_dir/aix"
         . " -L$netiq_dir/UnixAgent/lib "
         . " -L$netiq_dir/jre/lib"
         . " -L$netiq_dir/UnixAgent/lib/perl5/5.6.1/aix-thread-multi/CORE"
         . " -lnqamsdk -lNqMutex -lAgentProvider -lperl";
    }
    elsif ($^O eq 'hpux') {
        return "LDLOADLIBS = -Wl,+s"
         . " -L$SDK_lib_dir/hpux"
         . " -L$netiq_dir/UnixAgent/lib "
         . " -L$netiq_dir/UnixAgent/lib/perl5/5.6.1/PA-RISC1.1-thread-multi/CORE"
         . " -L$netiq_dir/jre/lib/PA_RISC"
         . " -lNqMutex -lAgentProvider -lMoUtil -lperl -lstream -lstd -lCsup -lCsup_v2";
    }
    elsif ($^O eq 'linux') {
        return shift->SUPER::const_loadlibs(@_);
    }
    elsif ($^O eq 'solaris') {
        return shift->SUPER::const_loadlibs(@_);
    }
}

WriteMakefile(
    NAME          => 'NetIQ::AMSDK',
    VERSION_FROM  => 'AMSDK.pm',
    PL_FILES      => { },
    CC            => $cc,
    OPTIMIZE      => $opt,
    LDDLFLAGS     => '',
    OBJECT        => $objs,
    LDFROM        => $lobjs,
    LIBS          => $libs,
    INC           => $incs,
    dist          => { 'COMPRESS' => 'gzip', 'SUFFIX' => 'gz' },
    INST_BIN      => "$AM_ver/$os_dir/blib/bin",
    INST_EXE      => "$AM_ver/$os_dir/blib/script",
    INST_LIB      => "$AM_ver/$os_dir/blib/lib",
    INST_ARCHLIB  => "$AM_ver/$os_dir/blib/arch",
    INST_SCRIPT   => "$AM_ver/$os_dir/blib/script",
    INST_MAN1DIR  => "$AM_ver/$os_dir/blib/man1",
    INST_MAN3DIR  => "$AM_ver/$os_dir/blib/man3",
);

