#
# buildInstallPackage.pl -- Build an AM ResponseTime install package.
#
# Usage: perl buildInstallPackage.pl [-l min_version -u max_version] \
#             [-o output_name] [-t top_dir] -v appmgr_version inf_file output_dir
#
# This script builds an AppManager maintenance installer for a particular
# AM module.  It does this by copying files from a template InstallShield
# project directory, modifying them as appropriate, and adding new files.
# The process is driven from a configuration file that lists all files to
# be included in the installer, and where they are to be copied to during
# installation.
#
# The "-v appmgr_version" argument is required, and is used to specify the
# version of AppManager that the installer is to be built for.  This value
# should have the form x.x.x.x, e.g., 4.0.2.0, 4.3.0.0, etc.
#
# If the module can be installed on more than one version of AppManager,
# the lower and upper version limits can be specified with the -l and -u
# switches.  These specify the earliest and the most recent AM versions
# that the module can be installed on.  Note that the -v switch is also
# required, and should normally have the same value as max_version.
#
# The inf_file argument specifies the configuration file to be used to
# drive the packaging process.  See SamplePackage.inf in this directory
# for an example of what a configuration file looks like.
#
# The output_dir specifies the directory in which to create the output,
# which is itself a directory containing the InstallShield project files.
# The InstallShield project directory is created underneath output_dir,
# and is given a name based upon the AM version and the module name.
# (The module name is specified in the configuration file.)
#
# Note that when the InstallShield compiler is run, it must be run from the
# same directory as this perl script was run, since otherwise it will fail
# to find the files pointed to be the configuration file.
#

use strict;

use File::Basename;
use File::Copy;
use File::Find;
use File::Path;
use File::Glob ':glob';
use Getopt::Std;
use Cwd qw/cwd abs_path/;
use File::Compare;

#
# Parse command line switches.
#
our($opt_l, $opt_u, $opt_v, $opt_o, $opt_t);
getopts('l:u:v:o:t:');

#
# Grab non-switch arguments, and validate.
#
my $version     = $opt_v;
my $config_file = shift @ARGV || usage();
my $output_dir  = shift @ARGV || usage();

usage() unless $version && $config_file;

#
# BEGIN GLOBAL VARIABLES
#

#
# These variables represent the version of the package we are building, and
# the minimum and maximum versions of AppManager that this package can be
# installed on.
#
my $dot_version;          # e.g., 4.3.20.10 (AM 4.3 - shipped version)
my $min_version;          # e.g., 4.0.2.0   (version 4.0.2 or greater)
my $max_version;          # e.g., 4.4.0.0   (versions less than 4.4)

#
# These hash references are used to hold the configuration information that
# is read from the configuration file (supplied on the command line).  Each
# of these values is set by the parseConfiguration subroutine (see below).
#
my $global_info;          # from the Global section
my $compressed_files;     # from the CompressedFiles section
my $uncompressed_files;   # from the UncompressedFiles section
my $file_groups;          # from the FileGroup-XXX and FileGrpOption sections
my $string_table;         # from the StringTable section
my $existing_default_keys;# Used to track list of keys in default.shl
my $existing_value_keys;  # used to track list of keys in value.shl
my $bDidDefault = 0;      # used to decide when to do stringtable crosscheck
my $bDidValue = 0;        # used to decide when to do stringtable crosscheck
my $components;           # from the "$XXX_file_groups" macros
my $child_installs;       # from the ChildInstalls section

#
# These variables specify the module name, and the pathname of the module's
# InstallShield project that we're creating.
#
my $module_name;          # e.g., Web-RT
my $module_path;          # e.g., Maintenance\Packages\MAINTX_4.3.20.10-Web-RT

#
# These variables specify miscellaneous directory paths / names.
#
my $script_dir;           # e.g., C:\AM_MAIN\main\dev\Maintenance\tools
my $template_dir;         # e.g., C:\AM_MAIN\main\dev\Maintenance
my $template_name;        # e.g., MAINTX
my $top_dir;              # e.g., c:\AM_MAIN\main\dev
#
# END GLOBAL VARIABLES
#

#
# Get the full pathname of the directory containing this script.
#
$script_dir = getScriptDirectory();

#
# Set $template_dir to the path to the template MAINTX directory, without
# the final MAINTX component, and set $template_name to the the final
# component of the path.
#
$template_name = abs_path("$script_dir\\..\\templates\\!MaintXTemplate");
$template_name =~ s/\//\\/g;

($template_dir) = $template_name =~ /(.*)\\[^\\]*$/;
                  $template_name =~ s/.*\\//;

# Set the top level directory
$top_dir = "$template_dir\\..\\..";

if ($opt_t) {
    $top_dir = abs_path($opt_t);
} else {
    $top_dir = abs_path("$script_dir\\..\\..");
}



#
# Get version information in major.minor.build.revision format.  The minimum
# and maximum versions are used to prevent users from installing the package
# on an inappropriate version of AppManager.  If not specified, the versions
# (of AM and the package being built here) must match exactly.
#
# Note that the rule is that, in order to install, the package version must
# be greater than or equal to min_version, and less than (but NOT equal to)
# max_version.
#
$dot_version = getFullVersion($version);
$min_version = getFullVersion($opt_l) || getDefaultMinVersion($version);
$max_version = getFullVersion($opt_u) || getDefaultMaxVersion($version);

#
# Initialize all macros used in CompList.xml.  All macros that are present
# in CompList.xml MUST be initialized to their appropriate default values.
# This ensures that, if a new macro is added to CompList.xml, any existing
# configuration files will continue to work properly without modification.
#
# Macros should be prefixed by either "$module_" (for macros global to the
# module) or "$xxx_" (where xxx is a component name -- e.g., MO, UI, etc.).
#
$global_info->{'$module_version'}     = $version;      # e.g., 4.3
$global_info->{'$module_dot_version'} = $dot_version;  # e.g., 4.3.0.0
$global_info->{'$module_min_version'} = $min_version;  # e.g., 4.0.2.0
$global_info->{'$module_max_version'} = $max_version;  # e.g., 4.3.0.1
$global_info->{'$mo_prereq_checker'} = "no";
$global_info->{'$mo_post_processor'} = "no";
$global_info->{'$mo_regasm_flag'}    = "no";
$global_info->{'$mo_registry_info'}  = "<!-- none -->";
$global_info->{'$mo_register_dlls'}  = "<!-- none -->";
$global_info->{'$mo_kill_exes'}      = "<!-- none -->";
$global_info->{'$mo_stop_services'}  = "";
$global_info->{'$mo_is_new'}         = "yes";
# mem 3.19.2003 Some updates need to be able to kill the UI
$global_info->{'$UI_kill_exes'}      = "<!-- none -->";

# bmg 11.13.2002 -- The "file_groups" macro replacement is a bit special.
# Besides being the replacement for CompList.xml, the value also determines
# the file groups that will be associated with a component in default.cdf.
# The format of the element name is also special and must follow the
# $XXX_file_groups convention, where, with the exeception of mo, XXX is
# the name of the component.
$global_info->{'$mo_file_groups'}         = "<item>MO</item>";
$global_info->{'$QDB_file_groups'}        = "<item>QDB</item>";
$global_info->{'$UI_file_groups'}         = "<item>UI</item>";
$global_info->{'$MS_file_groups'}         = "<item>MS</item>";
$global_info->{'$License_file_groups'}    = "<item>License</item>";
$global_info->{'$SystemDLLs_file_groups'} = "<item>SystemDLLs</item>";

# bmg 11.18.2002 -- By default, use the file group's files as listed in the
# configuration file. However, if S1TempDir is specified, make a copy of
# the file and package the copy in the stage one installer. The value of
# S1TempDir will be the temporaty directory where the duplicate file is copied.
# By default, the original location will be used.
$global_info->{'S1TempDir'} = "s1files";

# bmg 2.9.2004 -- Seed global info for some special "local" variables.
# The value for these vars in $global_info does not matter.
$global_info->{'_loc(script)'}      = 1;
$global_info->{'_loc(template)'}    = 1;

# bmg 2.10.2004 -- Seed global info for environment variables.
# If not done here, env variables would need to be declared in the *.inf
# files, and that's just messy.
for my $env_var (keys %ENV) { $global_info->{"_env($env_var)"} = 1; }

#
# bmg 11.13.2002 -- Initialize default file group options. For most file
# groups, the default options will be used when writing Default.fdf. All
# file group options are stored in the "!FG_OPTIONS" hash element of the
# file group. For default options, "!FG_DEFAULT" file group will be used.
#

{
    # Grab refereneces to the file group and file options hashes
    my $file_group   = $file_groups->{'!FG_DEFAULT'} || {};
    my $file_options = $file_group->{'!FG_OPTIONS'}  || {};

    $file_options->{'SELFREGISTERING'} = 'No';
    $file_options->{'HTTPLOCATION'}    = '';
    $file_options->{'LANGUAGE'}        = '';
    $file_options->{'OPERATINGSYSTEM'} = '';
    $file_options->{'FTPLOCATION'}     = '';
    $file_options->{'FILETYPE'}        = 'No';
    $file_options->{'INFOTYPE'}        = 'Standard';
    $file_options->{'COMMENT'}         = '';
    $file_options->{'COMPRESS'}        = 'Yes';
    $file_options->{'COMPRESSDLL'}     = '';
    $file_options->{'LINKTYPE'}        = 'Static Link';
    $file_options->{'POTENTIALLY'}     = 'No';
    $file_options->{'MISC'}            = '';

    # Add the default options to the file groups hash
    $file_groups->{'!FG_DEFAULT'} = $file_group;
    $file_group->{'!FG_OPTIONS'}  = $file_options;
}

#
# Parse the configuration file to build up structures that define the work
# that needs to be done.  This fills out the hash references defined above.
#
&parseConfiguration();

#
# Build the component to file groups association based on the $XXX_file_groups
# macro. The file groups determined become the significant file groups and
# .fgl files only for these groups will be created/copied from template.
# This must be done AFTER parseConfiguration has been called.
#
&buildComponentFileGroupAssoc();

#
# Set the module related variables defined above.  This must be done AFTER
# parseConfiguration has been called (since the module name is defined in
# the configuration file).
#
&setModuleInfo();

#
# Create a package list file.
#
&writePackageList();

#
# Dump some parsed configuration to STDOUT
#
#&printParsedConfig();

#
# Build the output directory structure.  This subroutine creates only those
# directories that might not necessarily exist in the InstallShield project
# template we're using to create our project.
#
&buildOutputStructure();

#
# Copy the template InstallShield template project directory recursively.
# Most files are copied directly, but some files (e.g., fgl and shl files)
# are transformed in some way during copying, according to the directives
# and variable definitions found in the configuration file.
#
&copyTemplateFiles();

#
# Add files to the Compressed and Uncompressed files directories.
#
&addCompressedFiles();
&addUncompressedFiles();

#
# Add Child Installs to the media directory. Each child install is added
# to a subfolder under Disk 1.
#
&addChildInstalls();

#
# The default.mda, default.cdf, and defaut.fdf files needed are actually
# stripped down versions of what exists in the template. Therefore, remove
# the template file and write a new file containing only what's needed.
#
&createDefaultMDA();
&createDefaultCDF();
&createDefaultFDF();

#
# Create the PackageForTheWeb configuration file, which will be used when
# building the PackageForTheWeb self-extracting executable.
#
&createPFW();


#
# Copy any files that are different from template InstallShield project files
# to moinstaller/MONAME folder.
#
&copyNonTemplateFiles();


#
# Done.
#
exit 0;


#
# ######################### Subroutine Definitions #########################
#


#
# parseConfiguration - Parse the configuration file, building up structures
#                      that describe the information contained therein.
#
#                      This subroutine sets the following hash references:
#
#                      $global_info
#                      $file_groups
#                      $string_table
#                      $compressed_files
#                      $uncompressed_files
#                      $child_installs
#
sub parseConfiguration
{
    open(CONFIG_FILE, $config_file) || die "open $config_file";

    my $section;

    while (<CONFIG_FILE>) {
        # Remove all trailing whitespace, not just the newline
        # The matches aren't expecting it to be there.
        chomp;
        s/\s+$//;

        if (/^\s*#/ || /^\s*$/) {
            # Comment or blank line -- do nothing.
            next;
        }
        elsif (/^\[(.*)\]$/) {
            # Start of a new section.
            $section = $1;

            if ($section =~ /^FileGroup-([^-]*)-(.*)$/i) {
                my $file_group   = $file_groups->{$1} || {};
                my $file_section = $file_group->{$2}  || ();

                push(@$file_section, "");

                $file_groups->{$1} = $file_group;
                $file_group->{$2}  = $file_section;
            }
            elsif ($section =~ /^FileGrpOption-(.*)$/i) {
                my $file_group   = $file_groups->{$1} || {};
                my $file_options = $file_group->{'!FG_OPTIONS'} || {};

                $file_groups->{$1}           = $file_group;
                $file_group->{'!FG_OPTIONS'} = $file_options;
            }
        }
        elsif ($section) {
            # Config line within a section.
            if ($section =~ /^Global$/i) {
                my($keyword, $value) = /(\S*)\s*(.*)/;
                $global_info->{$keyword} = $value;
            }
            elsif ($section =~ /^CompressedFiles$/i) {
                my($from, $to) = /(.*\S)\s*=>\s*(.*)/;
                $from = $to = $_ unless $to;
                $compressed_files->{$from} = $to;
            }
            elsif ($section =~ /^UncompressedFiles$/i) {
                my($from, $to) = /(.*\S)\s*=>\s*(.*)/;
                $from = $to = $_ unless $to;
                $uncompressed_files->{$from} = $to;
            }
            elsif ($section =~ /^FileGroup-([^-]*)-(.*)$/i) {
                my $file_group   = $file_groups->{$1} || {};
                my $file_section = $file_group->{$2}  || ();

                push(@$file_section, $_);
                print $1," ",$2," ",$_,"\n";

                $file_groups->{$1} = $file_group;
                $file_group->{$2}  = $file_section;
            }
            elsif ($section =~ /^FileGrpOption-(.*)$/i) {
                my $group = $1;
                my $file_group   = $file_groups->{$group} || {};
                my $file_options = $file_group->{'!FG_OPTIONS'} || {};

                my($option, $value) = /(\S*)\s+(.*)/;
                $file_options->{$option} = $value;

                $file_groups->{$group}       = $file_group;
                $file_group->{'!FG_OPTIONS'} = $file_options;
            }
            elsif ($section =~ /^StringTable$/i) {
                my($keyword, $value) = /(\S*)\s+(.*)/;
                $string_table->{$keyword} = $value;
            }
            elsif ($section =~ /^ChildInstalls$/i) {
                my ($from, $to) = /(.*\S)\s*=>\s*(.*)/;
                $child_installs->{$to} = $from;
            }
        }
    }

    close(CONFIG_FILE);
}


#
# buildComponentFileGroupAssoc - Parse the $XXX_file_groups macros and
#                                construct a component to file groups
#                                relationship. The component name will be
#                                taken as the XXX; the file groups will be
#                                the values between <item> tags.
sub buildComponentFileGroupAssoc
{
    # For each file_groups macro found, create a list of the associated
    # file groups. Associate this list with the component's element in
    # in the %components hash.
    for (keys %$global_info) {
        if (/^\$([^_]*)_file_groups$/) {
            my $component   = $1;
            $component = $global_info->{'$module_desc'} if ($component eq 'mo');
            my $file_groups = ();
            @$file_groups = $global_info->{$_} =~ m[<item>(.*?)</item>]gi;
            $components->{$component} = $file_groups;
        }
    }
}


#
# setModuleInfo - Set the global variables $module_name and $module_path,
#                 according to information found in the configuration file.
#
#                 This subroutine also clears out the existing directory,
#                 if it exists, and verifies that the project directory
#                 can be created, if it doesn't exist.
#
sub setModuleInfo
{
    $module_name = $global_info->{module} || $global_info->{'$module'}
      || die "Missing module specification in Global section of $config_file";

    $module_path = "$output_dir\\MAINTX_$version-$module_name";

    # Make sure that the directory to contain the installer is present.
    -d $output_dir || mkdir($output_dir, 0777) || die "mkdir $output_dir";

    if (-e $module_path) {
        # Remove old in preparation for build.
        system("del /F /Q /S $module_path\\*")
        && die "del /F /Q /S $module_path\\*";
    }
}


#
# buildOutputStructure - Create the output project directory structure.
#                        This subroutine creates only those directories
#                        that might not be present in the template from
#                        which we are creating the project; directories
#                        in the template will be created in the output
#                        project directory by copyTemplateFiles.
#
sub buildOutputStructure
{
    #
    # Create the entire output directory structure.
    #
    my @create_dirs =
    (
        "Media",
        "Media\\Default",
        "Media\\Default\\Report Files",
        "Media\\Default\\Log Files",
        "Media\\Default\\Disk Images",
        "Media\\Default\\Disk Images\\Disk 1",
        "Setup Files\\Compressed Files\\0009-English\\Alpha",
        "Setup Files\\Compressed Files\\0009-English\\Intel 32",
        "Setup Files\\Compressed Files\\0009-English\\OS Independent",
        "Setup Files\\Compressed Files\\Language Independent\\Alpha",
        "Setup Files\\Compressed Files\\Language Independent\\Intel 32",
        "Setup Files\\Compressed Files\\Language Independent\\OS Independent",
        "Setup Files\\Uncompressed Files\\0009-English\\Alpha",
        "Setup Files\\Uncompressed Files\\0009-English\\Intel 32",
        "Setup Files\\Uncompressed Files\\0009-English\\OS Independent",
        "Setup Files\\Uncompressed Files\\Language Independent\\Alpha",
        "Setup Files\\Uncompressed Files\\Language Independent\\Intel 32",
        "Setup Files\\Uncompressed Files\\Language Independent\\OS Independent"
    );

    for my $create_dir (@create_dirs) {
        mkdir "$module_path\\$create_dir" unless -d "$module_path\\$create_dir";
    }
}


#
# copyTemplateFiles - Copy all files from the template InstallShield project
#                     directory to the output project directory, building the
#                     directory structure as necessary as we go.  For certain
#                     files (e.g., .fgl and .shl files), a transformation is
#                     done as part of the copying process.
#
sub copyTemplateFiles
{
    find( { wanted => \&processProjectFile, no_chdir => 1 },
                                "$template_dir\\$template_name");


    # bmg 11.13.2002 -- Now we create the file groups we care about based on
    #     the file groups associated with components.
    for (keys %$components) {
        for (@{$components->{$_}}) {
            createFileGroup("$module_path\\File Groups\\$_.fgl");
        }
    }
    # bmg 11.13.2002
}


#
# processProjectFile - Copy (possibly transforming along the way) a file from
#                      the template InstallShield project directory to the
#                      corresponding location in the output project directory.
#
#                      This subroutine is the callback used with File::Find.
#
sub processProjectFile
{
    my $src = $_;
    my $dst = $_;

    $src =~ s/\//\\/g;
    $dst =~ s/\//\\/g;

    $dst =~ s/\Q$template_dir\E\\\Q$template_name\E/$module_path/;

    if (-d $src) {
        print STDOUT "Creating $src\n";
        -d $dst || mkdir($dst, 0777) || die "mkdir $dst";
    }
    else {
        if ($src =~ /$template_name\\!MaintXTemplate.ipr/i) {
            print STDOUT "Renaming $src\n";
            my($module_dir) = $module_path =~ /([^\\]*)$/;
            $dst =~ s/!MaintXTemplate.ipr/$module_dir.ipr/i;
            copyFile($src, $dst);
        }
        elsif ($src =~ /$template_name\\String Tables\\default.shl/i) {
            print STDOUT "Translating $src\n";
            copyStringTableDefaults($src, $dst);
            $bDidDefault = 1;
            print STDOUT "Cross checking...\n" if ($bDidValue);
            crosscheckStringTable("default.shl", "value.shl") if ($bDidValue);
        }
        elsif ($src =~ /$template_name\\String Tables\\0009-English\\value.shl/i) {
            print STDOUT "Translating $src\n";
            copyStringTable($src, $dst);
            $bDidValue = 1;
            print STDOUT "Cross checking...\n" if ($bDidDefault);
            crosscheckStringTable("default.shl", "value.shl") if ($bDidDefault);
        }
        else {
            print STDOUT "Copying $src\n";
            copyFile($src, $dst);
        }
    }
}


#
# addCompressedFiles - Add files specified in the configuration file to the
#                      "compressed files" directory of the output project.
#
sub addCompressedFiles
{
    my $compressed_file_dir   = "Setup Files\\Compressed Files\\"
                              . "Language Independent\\OS Independent";

    my $full_comp_dir = "$module_path\\$compressed_file_dir";

    for my $file (keys %$compressed_files) {
        my $src_file = translate($file);
        my $dst_file = $compressed_files->{$file};

        print STDOUT "Copying compressed file $src_file to $dst_file\n";
        copyCompressedFile($src_file, "$full_comp_dir\\$dst_file");
    }
}


#
# addUncompressedFiles - Add files specified in the configuration file to the
#                        "uncompressed files" directory of the output project.
#
sub addUncompressedFiles
{
    my $uncompressed_file_dir = "Setup Files\\Uncompressed Files\\"
                              . "Language Independent\\OS Independent";

    my $full_uncomp_dir = "$module_path\\$uncompressed_file_dir";

    for my $file (keys %$uncompressed_files) {
        my $src_file = translate($file);
        my $dst_file = $uncompressed_files->{$file};

        print STDOUT "Copying uncompressed file $src_file to $dst_file\n";
        copyUncompressedFile($src_file, "$full_uncomp_dir\\$dst_file");
    }
}


#
# addChildInstalls - Add each child install from the configuration file to
#                    a subfolder of the module directory. After the install
#                    media is built, move the child install dirs under Disk1.
#                    Can't do this sooner because the media build deletes all
#                    files under the media directory before building.
#
sub addChildInstalls
{
    for my $child_install (keys %$child_installs) {
        my $child_install_dir = "$module_path\\childinstalls\\$child_install";
        mkpath($child_install_dir, 0, 0777) unless (-d $child_install_dir);

        # Grab a list of files to copy. This is a bit of a long way of
        # doing the file copy, but I was having trouble getting globs to
        # work properly. Anyway, this works... bmg
        my $saved_dir = &cwd();
        chdir $child_installs->{$child_install};
        my @file_list = <*>;
        chdir $saved_dir;

        for (@file_list) {
            print STDOUT "Copying child install file $child_installs->{$child_install}\\$_ "
                        ."to $child_install_dir\\$_\n";
            copyFile("$child_installs->{$child_install}\\$_", "$child_install_dir\\$_");
        }
    }
}


#
# createDefaultMDA - Copy the Default.mda file from the directory containing
#                    this script into the output project directory.
#
sub createDefaultMDA
{
    my $from = "$script_dir\\..\\templates\\Default.mda";
    my $to   = "$module_path\\Media\\Default\\Default.mda";

    unlink $to if -f $to;

    copy($from, $to) || die "copy $from => $to : $!";
}


#
# createDefaultCDF - Create the Default.cdf file, based upon the file groups
#                    being included in the project.
#
sub createDefaultCDF
{

    my $cdf_file = "$module_path\\Component Definitions\\Default.cdf";
    unlink($cdf_file, 0777) if -f $cdf_file;

    open(CDF, "> $cdf_file") || die "open $cdf_file : $!";
    print CDF "[Info]\n"
            . "Type=CompDef\n"
            . "Version=1.00.000\n"
            . "Name=\n"
            . "\n";

    for my $section ("Components", "TopComponents") {
        my $group_number = 0;
        print CDF "[$section]\n";
        for my $group (keys %$components) {
            print CDF "component$group_number=$group\n";
            $group_number++;
        }
        print CDF "\n";
    }

    for my $group (keys %$components) {
        my $file_grps = $components->{$group};
        my $grp_num   = 0;
        print CDF "[$group]\n"
                . "SELECTED=Yes\n"
                . "FILENEED=STANDARD\n"
                . "HTTPLOCATION=\n"
                . "STATUS=\n"
                . "UNINSTALLABLE=Yes\n"
                . "TARGET=<TARGETDIR>\n"
                . "FTPLOCATION=\n"
                # bmg 11.18.2002 -- All default options are the same for all
                #     components except that SystemDLLs component is *not*
                #     visible.
                . "VISIBLE=". ($group eq "SystemDLLs" ? "No":"Yes") . "\n"
                . "DESCRIPTION=\n"
                . "DISPLAYTEXT=\n"
                . "IMAGE=\n"
                . "DEFSELECTION=Yes\n";
        for (@$file_grps) {
            my $file_group_translated = translate ($_);
            print CDF "filegroup".$grp_num++."=$file_group_translated\n";
        }
        print CDF "COMMENT=\n"
                . "INCLUDEINBUILD=Yes\n"
                # bmg 12.09.2002 -- No version checking required for files
                #     in the QDB component. Therefore, always use files from
                #     the cab.
                . "INSTALLATION=". ($group eq "QDB" ? "ALWAYSOVERWRITE":"SAMEORNEWERVERSION\\SAMEORNEWERDATE") . "\n"
                . "COMPRESSIFSEPARATE=No\n"
                . "MISC=\n"
                . "ENCRYPT=No\n"
                . "DISK=ANYDISK\n"
                . "TARGETDIRCDROM=\n"
                . "PASSWORD=\n"
                . "TARGETHIDDEN=General Application Destination\n"
                . "\n";
    }

    close(CDF);
}


#
# createDefaultFDF - Create the default.fdf file, based upon the file groups
#                    being included in the project.
#
sub createDefaultFDF
{

    my $fdf_file = "$module_path\\File Groups\\Default.fdf";
    unlink($fdf_file, 0777) if -f $fdf_file;

    open(FDF, "> $fdf_file") || die "open $fdf_file : $!";
    print FDF "[Info]\n"
            . "Type=FileGrp\n"
            . "Version=1.00.000\n"
            . "Name=\n"
            . "\n";

    # Grab a reference to the default file group options hash
    my $default_group      = $file_groups->{'!FG_DEFAULT'};
    my $default_options    = $default_group->{'!FG_OPTIONS'};
    my @file_group_options = keys %$default_options;

    # Determine which file groups need a section in the FDF file:
    #  -- File groups associated with a component
    #  -- File groups parsed from config file (even if not associated)
    # The second condition is more of a "just in case" thing. The only
    # file groups that should matter are those that are associated with a
    # component. The reason? These are the file groups that will be installed
    # onto the target machine.
    my %significant_file_groups;
    for (keys %$components) {
        my $file_grps = $components->{$_};
        for (@$file_grps) { $significant_file_groups{$_} = 1;  }
    }
    for (keys %$file_groups) {
        $significant_file_groups{$_} = 1 unless ($_ eq '!FG_DEFAULT');
    }

    # Write the listing of file groups
    my $group_number = 0;
    print FDF "[FileGroups]\n";
    for (keys %significant_file_groups) {
        my $FileGroup_translated = translate($_);
        print FDF "group".$group_number++."=$FileGroup_translated\n";
    }
    print FDF "\n";

    # Write options for all significant file groups. If a group is not
    # found in the $file_groups hash or no options are specified, use
    # the default options.
    for my $group (keys %significant_file_groups) {
        my $file_group    = $file_groups->{$group}       || $default_group;
        my $group_options = $file_group->{'!FG_OPTIONS'} || $default_options;
        my $group_translated = translate ($group);
        print FDF "[$group_translated]\n";
        for (@file_group_options) {
            print FDF "$_="
                    . ($group_options->{$_} || $default_options->{$_})
                    . "\n";
        }
        print FDF "\n";
    }

    close(FDF);
}


#
# createPFW - Create the PFW file, which controls how the built InstallShield
#             project is packaged into a self-extracting Package-For-The-Web
#             executable.  This subroutine does NOT create the final package;
#             it merely creates the PFW directive file.
#
sub createPFW
{
    my $module_desc    = $global_info->{'$module_desc'}     || "AppManager";
    my $module_version = $global_info->{'$module_version'}  || $version;
    my $module_comment = $global_info->{'$module_comment'};
    my $module_outname = $opt_o || $global_info->{'outname'}
                                || "AM_MaintenanceInstaller";

    my $buildPFW_args  = "-d \"$module_desc\" "
                       . "-c \"$module_comment\" "
                       . "-v \"$module_version\" "
                       . "-o \"$module_outname\"";

    system("perl \"$script_dir\\buildPFW.pl\" $buildPFW_args \"$module_path\"")
    && die "perl \"$script_dir\\buildPFW.pl\" $buildPFW_args \"$module_path\""
                                                                     . " : $!";
}


#
# copyFile - Copy a file from one location to another, overwriting the
#            destination file if it already exists.  As a special case,
#            if the file being copied is license.txt, we ensure that the
#            destination file is not writable (necessary to work around
#            a bug in the maintenance installer).
#
sub copyFile
{
    my $src = shift;
    my $dst = shift;

    unlink($dst, 0777) if -f $dst;

    copy($src, $dst);

    if ($dst =~ /license\.txt$/i) {
        chmod(0666, $dst);
    }
}


#
# copyCompressedFile - Copy a file (assumed to be in "compressed files\...",
#                      although it doesn't really matter).
#
sub copyCompressedFile
{
    my $src = shift;
    my $dst = shift;

    copyFile($src, $dst);
}


#
# copyUncompressedFile - Copy a file (assumed to be in "uncompressed files\...",
#                        although it doesn't really matter).  As a special case,
#                        if it's the CompList.xml file, we translate the macros
#                        into their values (as specified in the configuration
#                        file) during the copy operation.
#
sub copyUncompressedFile
{
    my $src = shift;
    my $dst = shift;

    if ($dst =~ /CompList.*\.xml$/i) {
        translateFile($src, $dst);
    }
    else {
        copyFile($src, $dst);
    }
}

#
# createFileGroup - Creates a file group file (.fgl) file.  Basically, this
#                   subroutine will create the file from scatch using the info
#                   in the configuration file if found; otherwise, the file
#                   will be copied from the template.
#
sub createFileGroup
{
    my $file = shift;
    my $file_translated = translate($file);
    print STDOUT "Create File Group: $file_translated\n";

    # Determine the File Group and subgroups based on information
    # parsed out of the install configuration file
    my($group_name) = $file =~ /\\File Groups\\(.*)\.fgl/i;
    my $file_group = $file_groups->{$group_name};

    # Only create the file groups defined in the configuration file
    if (defined($file_group)) {
        my %found_sections;

        my $sub_groups = {};

        # bmg 3.6.2003 -- Don't add !FG_OPTIONS to the list of subgroups.
        for my $sub_group (keys %$file_group) {
            for my $other_sub_group (keys %$file_group) {
                if ($sub_group =~ /topdir/i) {
                    if (($other_sub_group =~ /^[^\\]*$/) && ($other_sub_group ne '!FG_OPTIONS')) {
                        push(@{$sub_groups->{$sub_group}}, $other_sub_group);
                    }
                }
                elsif (($sub_group eq $other_sub_group) && ($other_sub_group ne '!FG_OPTIONS')) {
                    push(@{$sub_groups->{$sub_group}}, $other_sub_group);
                }
                elsif ($other_sub_group ne '!FG_OPTIONS') {
                    my @sub_group_parts       = split /\\/, $sub_group;
                    my @other_sub_group_parts = split /\\/, $other_sub_group;

                    # If other is one level deeper than sub, we could have a subdir.
                    if ((scalar @other_sub_group_parts - scalar @sub_group_parts) == 1) {
                        for (my $idx=0; $idx < scalar @sub_group_parts; $idx++) {
                            # Bail out as soon as we don't match
                            last if ($sub_group_parts[$idx] ne $other_sub_group_parts[$idx]);

                            # If we make it this far and we're at the end, add the group
                            if ((scalar @sub_group_parts - 1) == $idx) {
                                push(@{$sub_groups->{$sub_group}}, $other_sub_group);
                            }
                        }
                    }
                }
            }
        }

        # Make sure the directory exists.
        my($fgl_dir) = $file =~ /(.*)\\[^\\]*$/;
        -d $fgl_dir || mkdir($fgl_dir, 0777) || die "mkdir $fgl_dir : $!";

        # Remove any existing fgl file
        unlink($file_translated, 0777) if -f $file_translated;

        open(FGL_FILE, "> $file_translated") || die "open $file_translated : $!";

        # Add base header information.
        print FGL_FILE "[General]\n"
                     . "Type=FILELIST\n"
                     . "Version=1.10.000\n";

        # Add the information extracted from the install information file.
        for my $sub_group (sort groupSorter (keys %$sub_groups)) {
            unless ($sub_group eq '!FG_OPTIONS') {
                my $sub_group_translated = translate($sub_group);
                print FGL_FILE "\n[$sub_group_translated]\n";
                my $i = 0;
                for my $sub_sub_group (@{$sub_groups->{$sub_group}}) {
                    if ($sub_sub_group ne $sub_group) {
                        my $sub_sub_group_translated = translate($sub_sub_group);
                        print FGL_FILE "SubDir$i=$sub_sub_group_translated\n";
                        $i++;
                    }
                }
                $i = 0;
                my $file_section = $file_group->{$sub_group};
                for my $file_info (@$file_section) {
                    if ($file_info) {
                        $file_info = translate($file_info);
                        $file_info = useDuplicateFile($file_info,
                                                      $global_info->{'S1TempDir'})
                           if ($global_info->{'S1TempDir'});
                        $file_info =~ s/^file\d+=//;        # remove fileX= if any
                        $file_info = "file$i=$file_info";   # and then add it back
                        print FGL_FILE "$file_info\n";
                        $i++;
                    }
                }
                if ($sub_group !~ /^topdir$/i) {
                    print FGL_FILE "fulldirectory=\n";
                }
            }
        }

        close(FGL_FILE);
    }
}


#
# copyStringTableDefaults - Copy a string table default file, ADDING data entries
#                   for any keys in %$string_table that aren't in the file
#                   i.e. add entries to [data] for each new one
#                        and add a [KEYNAME] block for each
#                        additionally, must number correctly...
#
sub copyStringTableDefaults($$)
{
    my $src = shift;
    my $dst = shift;
    my $nMaxEntryNum = 0;
    my $line = '';
    my $found_string_in_default_key; # paralel array used to note if strings from
                                     # the string_table are found in default.shl
    for my $key (keys %$string_table) {
        $found_string_in_default_key->{$key} = 0;
    }

    unlink($dst, 0777) if -f $dst;

    open(SRC_FILE, "<$src") || die "open $src";
    open(DST_FILE, ">$dst") || die "open $dst";

    #
    # 1) Skip to the [data] tag
    #
    while (defined($line = <SRC_FILE>) && $line !~ /\[data\]/i) {
        print DST_FILE $line;
    }
    # Bail if we never saw the [data] section
    if (!$line) {
        return;
    }
    print DST_FILE $line;


    #
    # 2) Loop through [data] section until we get to another section
    #
    while (defined($line = <SRC_FILE>) && $line !~ /\[.+\]/i) {
        chomp $line;
        # sample: Entry0=ERROR_VGARESOLUTION
        if ($line =~ /^Entry(\d+)=(.*)/i) {
            # Bump up the largest entry number we've seen
            $nMaxEntryNum = $1 if ($1 > $nMaxEntryNum);
            # See if the key matches any we are replacing
            for my $key (keys %$string_table) {
                if ($key eq $2) {
                    # Save the fact that this key was seen
                    $found_string_in_default_key->{$key} = 1;
                    last;
                }
            }
            $existing_default_keys->{$2} = $2;
        }

        print DST_FILE $line."\n" if $line;
    }

    #
    # 3) Loop through all the replacement keys and write out any that were
    # not found in the [data] section of this file...
    #
    for my $key (keys %$string_table) {
        if (!($found_string_in_default_key->{$key})) {
            $nMaxEntryNum++;
            # sample: Entry0=ERROR_VGARESOLUTION
            print DST_FILE "Entry$nMaxEntryNum=$key\n";
        }
    }

    #
    # 4) Now, Loop through all the replacement keys and write out any that were
    # not found in the [data] section of this file...
    #
    print DST_FILE "\n\n";
    for my $key (keys %$string_table) {
        if (!($found_string_in_default_key->{$key})) {
            # sample: [ERROR_VGARESOLUTION]\nComment=
            print DST_FILE "[$key]\nComment=\n\n";
        }
    }

    #
    # 5) Finally, If we're not at EOF, write out the line that started this
    #    any anything following it...
    #
    if ($line) {
        print DST_FILE $line;
    }
    while (<SRC_FILE>) {
        print DST_FILE;
    }

    close(SRC_FILE);
    close(DST_FILE);
}



#
# copyStringTable - Copy a string table file, replacing text that matches
#                   keys in %$string_table with the values of those keys.
#
sub copyStringTable($$)
{
    my $src = shift;
    my $dst = shift;
    my $line = '';
    my $found_string_in_value_key;   # paralel array used to note if strings from
                                     # the string_table are found in value.shl
    for my $key (keys %$string_table) {
        $found_string_in_value_key->{$key} = 0;
    }

    unlink($dst, 0777) if -f $dst;

    open(SRC_FILE, "<$src") || die "open $src";
    open(DST_FILE, ">$dst") || die "open $dst";


    #
    # 1) Skip to the [data] tag
    #
    while (defined($line = <SRC_FILE>) && $line !~ /\[data\]/i) {
        print DST_FILE $line;
    }
    # Bail if we never saw the [data] section
    if (!$line) {
        return;
    }
    print DST_FILE $line;

    #
    # 2) Loop through [data] section until we get to another section
    #    doing replacements along the way...
    #
    while (defined($line = <SRC_FILE>) && $line !~ /\[.+\]/i) {
        chomp $line;
        # sample: ERR_MSG_OS_9X=Installation not supported on this platform
        if ($line =~ /^(.+)=(.*)/i) {
            $existing_value_keys->{$1} = $2;
            # See if the key matches any we are replacing
            for my $key (keys %$string_table) {
                if ($key eq $1) {
                    # Save the fact that this key was seen
                    $found_string_in_value_key->{$key} = 1;
                    $line = $key."=".$string_table->{$key};
                    last;
                }
            }
        }

        print DST_FILE $line."\n" if $line;
    }

    #
    # 3) Loop through all the replacement keys and write out any that were
    # not found in the [data] section of this file...
    #
    for my $key (keys %$string_table) {
        if (!($found_string_in_value_key->{$key})) {
            # sample: ERR_MSG_OS_9X=Installation not supported on this platform
            print DST_FILE $key."=".$string_table->{$key}."\n";
            print STDOUT "$key appended to stringtable\n";
        }
    }

    #
    # 4) If we're not at EOF, write out the line that started this
    #    any anything following it...
    #
    print DST_FILE "\n\n";
    if ($line) {
        print DST_FILE $line;
    }
    while (<SRC_FILE>) {
        print DST_FILE;
    }


    # 5) Loop through keys that existed in value and tell user any that
    # are NOT being overridden, in case they can spot any that should be...
    for my $key (keys %$existing_value_keys) {
        if (!($found_string_in_value_key->{$key})) {
            print STDOUT "Note: $key not overriden by .inf file\n";
        }
    }

    close(SRC_FILE);
    close(DST_FILE);
}



#
# crosscheckStringTable - Warn users about mismatches between value and default.shl
#                  Since we've gathered up info about strings in both the
#                  default and the value file, we can warn the user if there is
#                  any mismatch between the value and the default files here...
#
sub crosscheckStringTable($$)
{
    my $defaultName = shift;
    my $valueName = shift;
    my $bFound = 0;
    my $key2;

    # First loop through keys that existed in defaults and tell user any that
    # don't have corresponding entries in value
    for my $key (keys %$existing_default_keys) {
        $bFound = 0;
        for $key2 (keys %$existing_value_keys) {
            if ($key eq $key2) {
                $bFound = 1;
                last;
            }
        }
        if (!$bFound) {
            print STDOUT "WARNING: String in $defaultName($key) NOT in $valueName\n";
        }

    }
    # Next loop through keys that existed in value and tell user any that
    # don't have corresponding entries in default
    for my $key (keys %$existing_value_keys) {
        $bFound = 0;
        for $key2 (keys %$existing_default_keys) {
            if ($key eq $key2) {
                $bFound = 1;
                last;
            }
        }
        if (!$bFound) {
            print STDOUT "WARNING: String in $valueName($key) NOT in $defaultName\n";
        }

    }
}


#
# writePackageList - Write the files included in the package to a package list file.
#
sub writePackageList
{
    print STDOUT "Writing package list...\n";

    my $package_list_header = <<__EOPL__;
This package contains the following files:

__EOPL__

    # Make sure the directory for the package list file exists.
    mkpath("$output_dir/webdownloads", 0, 0777) unless (-d "$output_dir/webdownloads"); 

    if (open PKG_LIST, ">$output_dir/webdownloads/$ENV{'AM_Target'}_$global_info->{'module'}_PackageList.txt") {
        print PKG_LIST $package_list_header;

        for my $group (keys %$file_groups) {
            my $file_group = $file_groups->{$group};
            for (keys %$file_group) {
                unless ($_ eq '!FG_OPTIONS') {
                    my $files = $file_group->{$_};
                    for my $file (@$files) { print PKG_LIST basename($file) . "\n"; }
                }
            }
        }

        close(PKG_LIST);
    } else {
        print STDOUT "WARNING: Package list for $global_info->{'module'} could not be written: $!\n";
    }

}


#
# printParsedConfig - Output the structures built from parsing the config file.
#
sub printParsedConfig
{
    print STDOUT "Global Info:\n";
    for (keys %$global_info) { print STDOUT "\t$_ => ".$global_info->{$_}."\n"; }

    print STDOUT "Child Installs Info:\n";
    for (keys %$child_installs) { print STDOUT "\t$_ => ".$child_installs->{$_}."\n"; }

    print STDOUT "File Group Information:\n";
    for my $group (keys %$file_groups) {
        print STDOUT "\tGroup: $group\n";
        my $file_group = $file_groups->{$group};
        for (keys %$file_group) {
            unless ($_ eq '!FG_OPTIONS') {
                print STDOUT "\t\tFiles ($_):\n";
                my $files = $file_group->{$_};
                for my $file (@$files) { print STDOUT "\t\t\t$file\n"; }
            }
        }
        if ($file_group->{'!FG_OPTIONS'}) {
            print STDOUT "\t\tOptions:\n";
            my $options = $file_group->{'!FG_OPTIONS'};
            for my $option (keys %$options) { print STDOUT "\t\t\t$option => ".$options->{$option}."\n"; }
        }
    }

    print STDOUT "Component/File Group Associations:\n";
    for (keys %$components) {
        print STDOUT "\t$_\n";
        my $fgs = $components->{$_};
        for my $fg (@$fgs) { print STDOUT "\t\t$fg\n"; }
    }

}


#
# translateFile - Copy a file, translating occurrences of macros found in
#                 %$global_info to the values of those macros.
#
sub translateFile
{
    my $src = shift;
    my $dst = shift;

    unlink($dst, 0777) if -f $dst;

    open(SRC_FILE, "<$src") || die "open $src : $!";
    open(DST_FILE, ">$dst") || die "open $dst";

    while (<SRC_FILE>) {
        print DST_FILE translate($_);
    }

    close(SRC_FILE);
    close(DST_FILE);
}


#
# translate - Given a string, translate all occurrences of macros found in
#             %$global_info to their corresponding values.
#
sub translate
{
    my $text = shift;

    # bmg - 5.12.2004
    # Brute force way of translating all macros embedded in $text. If $text contains
    # a '$', env(), or loc() variable, then replace. Break when the value of $text is
    # from of these items. 
    #
    # NOTE: This means that items passed into the translate function cannot contain
    # dollar signs as valid final characters. For example, a filename of "main\ks\$foo.qml"
    # is invalid.
    #
    # If there's a valid macro replacement that needs over 500 iterations to translate fully,
    # then... you've got to be kidding me, right? 500? Forgetaboutit!
    my $safety_break = 0;
    while ($safety_break <= 500) {
        # If we find a '$' then we need to keep looking for macro replacements.
        last unless ( ($text =~ /\$/) || ($text =~ /_env\(.*\)/) || ($text =~ /_loc\(.*\)/) );

        for my $key (keys %$global_info) {
            if ($key =~ /^\$/) {
                #Match content of $key and not followed by alphanumeric key (including "_")
                #This is to prevent translation of partially matching macros
                #e.g. don't match $Module with $Module_foo
                $text =~ s/\Q$key\E(?!\w)/$global_info->{$key}/g;
            } 
            elsif ($key =~ /^_env\((.*)\)$/) {
                # Look for environment variables using special _env() notation
                my $env_value = $ENV{$1};
                $text =~ s/\Q$key\E/$env_value/g;
            } 
            elsif ($key =~ /^_loc\((.*)\)$/) {
                # Look for special local variables. The only 2 supported local variables
                # are 'template' and 'script'. These correspond to directories local to
                # the AIG being used, specifically the templates and scripts directories.
                $text =~ s/_loc\(template\)/$template_dir/g;
                $text =~ s/_loc\(script\)/$script_dir/g;
            }
        }

        $safety_break++;
    }

    if ($safety_break >= 500) {
        print STDOUT "INFORMATION: $text requires over 500 iterations to fully translate. Macro "
                    ."replacement unfinished. Verify that macro is constructed properly and does "
                    ."not contain any dollar signs ('\$'). This character is not allowed.\n";
    }

    #Look for </item><item> string, add a new line and 3 tabs in between </item> and <item>
    #We need this cause maintenance installer does not properly handle two or more items
    #in one line.
    if ($text =~ /.*<\/item><item>.*/) {
        $text =~ s/<\/item><item>/<\/item>\n\t\t\t<item>/g;
    }
    return $text;
}


#
# useDuplicateFile - Copy any file in a file group to a temp directory. Use this
#                    file when creating the stage one installer. In doing this,
#                    the file's attributes will be set to read/write.
#
sub useDuplicateFile
{
    my $file     = $_[0];
    my $temp_dir = $_[1];

    my $duplicated_file;

    # Remove the "fileX=" portion of the file if it exists
    my $prefix = "";
    $prefix = $1 if ($file =~ s/^(file\d*=)//);

    if (-e $file) {
        # For absolute path files (x:\dev\...) and UNC path files replace the
        # beginning and generate a pseudo relative path.
        $duplicated_file = $file;
        if ($duplicated_file =~ /^\w{1}:\\/) { $duplicated_file =~ s/^(\w{1}):/$temp_dir\\$1/; }
        elsif ($duplicated_file =~ /^\\{2}/) { $duplicated_file =~ s/^\\{2}/$temp_dir\\/;  }
        else { $duplicated_file = "$temp_dir\\$duplicated_file"; }

        # Make the new relative path directory or copy will fail.
        my($dup_file_path) = $duplicated_file =~ /(.*)\\[^\\]*$/;
        mkpath($dup_file_path, 0, 0777) if (! -d $dup_file_path);

        # Copy the file to the temp directory and make writeable.
        copyFile($file, $duplicated_file);
        chmod(0777, $duplicated_file);

    } else {
        # Do nothing if the file doesn't exist
        $duplicated_file = $file;
    }

    # Add back the "fileX="
    $duplicated_file = $prefix.$duplicated_file;
    return $duplicated_file;
}



#
# groupSorter - Callback for sort() used to sort file groups in an fgl file.
#
sub groupSorter
{
   my @alist = $a =~ /(\\)/g;
   my @blist = $b =~ /(\\)/g;

   return -1 if $a =~ /^topdir$/i;
   return  1 if $b =~ /^topdir$/i;

   return scalar(@alist) <=> scalar(@blist);
}


#
# getScriptDirectory - Get the full pathname of the directory containing this
#                      perl script.
#
sub getScriptDirectory
{
    my($path) = $0 =~ /(.*)\\[^\\]*$/;

    $path ||= '.';

    if ($path && $path !~ /^([a-z]:|\\)/i) {
        $path = abs_path(cwd() . "\\$path");
    }

    $path =~ s/\//\\/g;
    return $path;
}


#
# getFullVersion - Given a version number that might contain less than four
#                  components (e.g., 4.6), generate the appropriate version
#                  number that has four elements (e.g., 4.6.0.0).
#
sub getFullVersion
{
    my $version = shift;

    if ($version) {
        my @version = split(/\./, $version);
        push(@version, 0) while @version < 4;
        $version = join('.', @version);
    }

    return $version;
}


#
# getDefaultMinVersion - Given a version number, generate the default minimum
#                        version number (which is the same as the version
#                        number passed in).
#
sub getDefaultMinVersion
{
    my $version = shift;

    if ($version) {
        my @min_version = split(/\./, $version);
        push(@min_version, 0) while @min_version < 4;
        $version = join('.', @min_version);
    }

    return $version;
}


#
# getDefaultMaxVersion - Given a version number, generate the default maximum
#                        version number.  This is the same as the version
#                        number passed in, except that the final component
#                        (the revision number) is incremented by one.
#
sub getDefaultMaxVersion
{
    my $version = shift;

    if ($version) {
        my @max_version = split(/\./, $version);
        $max_version[$#max_version]++;
        push(@max_version, 0) while @max_version < 4;
        $version = join('.', @max_version);
    }

    return $version;
}


#
# usage - Print a usage message and exit with a return code of 1.
#
sub usage
{
    my($script_name) = $0 =~ /([^\\]*)$/;
    my $spaces = " " x (length($script_name) + 13);

    print STDERR
      "Usage: $script_name -v am_version [-l min_version -u max_version] \\\n",
                           "$spaces [-o output_name] [-t top_dir] config_file output_dir\n";
    exit 1;
}

#
# compareCopy - Compare file from $dst (maintenance install project with modified files to fit MO)to
# $src (maintenance install template project) and copy any different files to $moinstallers_folder.
#
sub compareCopy
{
    my $src = $_; #e.g. C:\AM_MAIN\main\dev\maintenance\moinstallers\!maintxtemplate
    my $dst = $_; #e.g. C:\AM_MAIN\main\dev\maintenance\package\maintx_4.x.x.x_Web-rt
    my $tmp = ""; #e.g. C:\AM_MAIN\main\dev\maintenance\moinstallers\web-rt
    if ($dst ne "$top_dir\\$module_path") {
        $tmp = $_;
        $tmp =~ s/\//\\/g;
        if ($tmp =~ /\Q$top_dir\E\\\Q$module_path\E\\(.*)/) {
            $tmp = $1;
        }
    }

    my $moinstallers_folder = "$top_dir\\AIG\\moinstallers\\$module_name\\$tmp";
    $src =~ s/\//\\/g;
    $dst =~ s/\//\\/g;

    $src =~ s/\Q$module_path\E/Maintenance\\AIG\\\Q$template_name\E/;
    if (-d $dst) {
#        -d $moinstallers_folder || mkdir($moinstallers_folder, 0777) || die "mkdir $moinstallers_folder";
        -d $moinstallers_folder || mkdir($moinstallers_folder, 0777) || warn "mkdir $moinstallers_folder";
    }
    else {
         if ($dst =~ /MAINTX_\Q$version\E-\Q$module_name\E\.ipr/i) {
             print STDOUT "Renaming $dst\n";
             $moinstallers_folder =~ s/MAINTX_\Q$version\E-\Q$module_name\E\.ipr/\Q$module_name\E\.ipr/i;
             copyFile($dst, $moinstallers_folder);
         }
         elsif ($dst =~ /MAINTX_\Q$version\E-\Q$module_name\E\.pfw/i) {
             print STDOUT "Renaming $dst\n";
             $moinstallers_folder =~ s/MAINTX_\Q$version\E-\Q$module_name\E\.pfw/\Q$module_name\E\.pfw/i;
             copyFile($dst, $moinstallers_folder);
         }
         elsif (compare($src, $dst) != 0) {
             print STDOUT "Copying $dst to $moinstallers_folder\n";
             copyFile($dst, $moinstallers_folder);
         }
    }
}

#
#Compare files between $template and $created.  Copy different files to $target folder.
#
sub copyNonTemplateFiles
{
#Get list of files from $created folder
    find( { wanted => \&compareCopy, no_chdir => 1 },
         "$top_dir\\$module_path");

    deleteEmptyFolders();
}


#
#Delete any empty folders.
#
sub findDeleteEmptyFolders
{
    my $mytarget = $_;
    $mytarget =~ s/\//\\/g;
    if (-d $mytarget) {
        rmdir ($mytarget); #command will only delete empty folder.
    }
}

#
#Delete any empty folders.
#
sub deleteEmptyFolders
{
    find( { wanted => \&findDeleteEmptyFolders, no_chdir => 1 },
         "$top_dir\\maintenance\\moinstallers\\$module_name");

}
