###########################################################################
### 
### This script builds a maintenance install package for AM.
###
### Usage: perl buildmaintxpkg.pl [-p pkg_conf] [-t top_dir]
###
### buildmaintxpkg.pl builds one or more AM maintenance installer packages.
### The file "dev/Maintenance/tools/pkg.conf" defines the packages to be built 
### and points to their individual configuration files. 
### MAINTX\buildInstallPackage.pl is called to build the individual packages 
### based upon these configuration files.
###
### The -p option can be used to specify the package configuration file to
### be used.
###
### The -t option is used to specify the top or reference directory. All
### relative file paths are relative to this directory.
###

use strict;
use Getopt::Std;
use File::Copy;
use File::DosGlob 'glob';
use File::Find;
use File::Path;
use Cwd qw/cwd abs_path/;


use constant MAINTX_LOGFILE     => 'maintxpkg.out';

# Get options from the command line
our($opt_p, $opt_t);
getopts('p:t:');


# Take control of STDOUT and STDERR and redirect their output to a logfile.
# STDERR and STDOUT from called executables (such as buildinstallpkg.pl) 
# will also be redirected. Explicit calls to print_log will be sent to both
# the log and the screen.
open SCREENOUT, ">&STDOUT";

open STDOUT, ">".MAINTX_LOGFILE or warn "Redirect STDOUT to ". MAINTX_LOGFILE . " failed: $!\n";
open STDERR, ">&STDOUT"         or warn "Duplicate STDERR to STDOUT failed: $!\n";

select STDOUT; $| = 1;
select STDERR; $| = 1;

# Required InstallShield variables
my $IS_BASE = "c:\\Program Files\\InstallShield";
my $IS5_DIR = "$IS_BASE\\InstallShield 5.5 Professional Edition";
my $PFW_DIR = "$IS_BASE\\PackageForTheWeb 4";

our $INCLUDE_DIR  = $ENV{IS5_INCLUDE_DIR}  || "$IS5_DIR\\Include";
our $COMPILE_PATH = $ENV{IS5_COMPILE_PATH} || "$IS5_DIR\\Program";
our $PACKAGE_EXE  = $ENV{IS5_PACKAGE_EXE}  || "$IS5_DIR\\Program\\isbuild.exe";
our $PFW_EXE      = $ENV{IS5_PFW_EXE}      || "$PFW_DIR\\pftwwiz.exe";

# Verify InstallShield is installed before continuing by looking for the IS compiler.
if (! -e "$COMPILE_PATH/Compile.exe") {
    print_log("ERROR: InstallShield compiler does not exist in expected location. Webdownload package will not be created.\n"); 
    exit 0;
}

# Set the current working directory to the top level directory. If specified
# on the command line, use it. Otherwise, the expectation is that AIG is
# local in the build tree, so step back from the script directory.
my $cwd_backup = &cwd;
if ($opt_t) {
    chdir abs_path($opt_t) || die "chdir " . abs_path($opt_t) . " : $!";
} else {
    my $scripts_dir = &get_script_directory;
    chdir $scripts_dir || die "chdir $scripts_dir : $!";
    chdir "..\\.."     || die "chdir ..\\.. : $!";
}

# Locate the configuration file containing the package configuration information. 
# This information is read by read_package_requests, defined below.
my $PKG_CONF_PATH = $opt_p || ".\\pkg.conf";

# Define the directories that contain the other scripts and 
# the templates used to create the packages.
my $script_dir      = &get_script_directory;
my $template_dir    = "$script_dir\\..\\templates";

# Create a central location for the specific app installs.
# The "packages" directory will contain sub-directories for each of the 
# module-specific packages. The "packages\webdownloads" directory will contain 
# the final web downloadable packages, also known as stagetwo packages.
# Variables for both locations are used elsewhere, so define the separately.
my $maintx_pkgs_dir     = "AIG\\packages";
my $maintx_webdownloads = "$maintx_pkgs_dir\\webdownloads";

unless (-d $maintx_webdownloads) {
    eval { mkpath($maintx_webdownloads, 0, 0777) };
    if ($@) {
        die "Could not create $maintx_webdownloads: $@";
    }
}

# The top level directory name under which maintenance install project exists.
# This directory is used when applying patches to an app specific install.
# The final portion of the PatchDir option/value pair MUST MATCH THIS DIR.
my $maintx_top_dir = "MAINTX\\";

# This array contains the information for the various packages to build.
# The array is populated by read_package_requests, defined below.
my @packagestobuild;

# Specify the package build script to use. 
# (Someday we may want to expose this as an input argument.)
my $pkg_build_script = "$script_dir\\buildInstallPackage.pl";


###  Format the License Agreement
&format_license_agreement;

###  Read the package reqests
&read_package_requests();

###  Validate packages
&validate_package_options;

###  Now generate the packages
&gen_packages;

# Change back to the original directory
chdir $cwd_backup || warn "chdir $cwd_backup : $!";

&print_log("Finished building AM Packages\n");

close STDERR;
close STDOUT;

### Search the maintx log for any warnings and errors.
&dump_packaging_errors(MAINTX_LOGFILE);


###########################################################################
###                 End of Main Script
###########################################################################
##
## Overview of procedures defined below:
##
## format_license_agreement
##   Rewrites any found license agreements to ensure line endins use
##   Windows style (CRLF).
##
## read_package_requests
##   Read the pkg.conf file to determine what packages to build. If the 
##   specified install config file does not exist, do not attempt to build
##   the package.
##
## validate_package_options
##   Validate the option-value pairs of each package. Validation enforces 
##   requirements placed on parameters, such as valid values or the setting
##   of default values.
##
## gen_packages
##   Generate the packages using the information in the package array
##
## build_module_specific_install
##   Generates a module specific install project from the template install.
##
## add_child_installs
##   Move child installs from the childinstalls directory to Media/.../Disk1
##
## build_stageone_package
##   Generate the stage one package by compiling the install scripts, building
##   the installation, and then generating the package for the web self-extracting
##   installer.
##
## build_stagetwo_package
##   Generate the stage two package. This package will be posted to the web.
##
## build_stagetwo_pfw
##   Build the Stage Two package for web config file from the template
##
## apply_patches
##   Copy files from the patch_dir directory over the corresponding files in
##   the app specific module install project directory.
##
## apply_patch
##   Copy the patch file to the project directory, overwriting the existing
##   file, if any.  This subroutine is intended to be called as the "wanted"
##   function passed to File::Find, and probably won't work as expected
##   otherwise.
##
## reformat_text_file
##   Reformats specified files with Windows style line endings (CRLF).
##
## unix2dos
##   Convert the line endings in the specified file from UNIX (LF) to Windows
##   style (CRLF).
##
## does_file_exist
##   Verify that the specified file(s) exist.
##   Returns: 1 if all files exist. Else 0.
##   Side Effect: If a file does not exist, write to STDOUT message indicating such
##
## get_script_directory
##   Return the full path to the directory containing this script.
##
################################################################################

##
## format_license_agreement
##
## Rewrites any found license agreements to ensure line endins use
## Windows style (CRLF). License agreements are searched from the dev/
## or build directory. All found agreements are updated.
##
sub format_license_agreement {
    my @LA = `dir /b LicenseAgreement.txt /s`;
    for my $file (@LA) {
        chomp($file);

        if(-s $file) {
            print_log("Found LicenseAgreement.txt file...converting from Unix to Dos format\n");
            &unix2dos($file);
        }
    }
}

##
## read_package_requests
##
## Read the pkg.conf file to determine what packages to build. If the 
## specified install config file does not exist, do not attempt to build
## the package.
##
sub read_package_requests {
    my $print_options = shift @_;

    if (open (PKG_CONF, $PKG_CONF_PATH)) {
        my $line = "";
        my $rec;
        my $array_block;
        my $array_id;
        my $valid_array = 0;

        while (defined($line = <PKG_CONF>)) {
            next if $line =~ m/^VERSION=\d*$/;  # Remove the version line
            next if $line =~ m/^\s*#/;          # Remove comments
            next if $line =~ m/^\s*$/;          # Remove blank lines

          # Handle 6 line cases. NOTE: The order of checks is significant.
            # Line is a definition OPTION=VALUE; add to rec hash
            if ($line !~ m/^\s+(\w+)\s*=\s*\[\s*$/ &&
                $line =~ m/^\s+(\w+)\s*=\s*(.+?)\s*$/) { $rec->{$1} = $2; } 

            # Line is right bracket; end array block and add to hash
            if ($line =~ m/^\s+\]\s*$/ && $valid_array) { 
                $rec->{$array_id} = $array_block; 
                $valid_array = 0;
            }

            # Line is ARRAYVALUE; add to array_block array
            if ($line =~ m/^\s+(.+?)\s*$/ && $valid_array) { push @$array_block, $1; }

            # Line is start of array block; initialize array_block array
            if ($line =~ m/^\s+(\w+)\s*=\s*\[\s*$/ && !$valid_array) { 
                $valid_array = 1;
                $array_id    = $1;
                $array_block = []; 
            }

            # Line is left brace; initialize rec hash
            if ($line =~ m/^\{/) { $rec = {}; }

            # Line is right brace - add rec to packagestobuild array
            if ($line =~ m/^\}/) {
                push @packagestobuild, $rec;

                # Print out the options for the package request
                if ($print_options) {
                    my @hk = keys %$rec;
                    for my $hkey (@hk) { print_log("$hkey:\t$rec->{$hkey}\n"); }
                }

                # Prepare for the next package request
                $rec = undef;
            }
        }
        close PKG_CONF;
    }
}


##
## validate_package_options
##
## Validate the option-value pairs of each package. Validation enforces 
## requirements placed on parameters, such as valid values or the setting
## of default values.
##
sub validate_package_options {

    my %marked_for_death;

    # Validate the option-value pairs for all packages to build.
    # The first pass validates and logs errors.
    for my $pkg_index (0 .. $#packagestobuild) {
        my $pkg_options = $packagestobuild[$pkg_index];
        my $stanza_name = ($pkg_options->{'PackageName'} or "Undefined Package").":".($pkg_options->{'AMTarget'} or "Undefined Target");


        ##
        ## These checks do not prevent package generation, but inform the user
        ## of potential problems and/or set default values.
        ##

        # Set version field defaults, if needed.
        if    ($pkg_options->{'AMTarget'} eq "AM50") 
        {
            $pkg_options->{'Version'}    = "4.5.78.0" if $pkg_options->{'Version'}    eq ""; 
            $pkg_options->{'MinVersion'} = "4.5.78.0" if $pkg_options->{'MinVersion'} eq ""; 
            $pkg_options->{'MaxVersion'} = "4.6.0.0"  if $pkg_options->{'MaxVersion'} eq ""; 
        }
        elsif ($pkg_options->{'AMTarget'} eq "AM501")
        {
            $pkg_options->{'Version'}    = "4.6.204.0" if $pkg_options->{'Version'}    eq ""; 
            $pkg_options->{'MinVersion'} = "4.6.204.0" if $pkg_options->{'MinVersion'} eq ""; 
            $pkg_options->{'MaxVersion'} = "4.7.0.0"   if $pkg_options->{'MaxVersion'} eq ""; 
        }
        elsif ($pkg_options->{'AMTarget'} eq "AM501SP1")
        {
            $pkg_options->{'Version'}    = "4.6.262.0" if $pkg_options->{'Version'}    eq ""; 
            $pkg_options->{'MinVersion'} = "4.6.204.0" if $pkg_options->{'MinVersion'} eq ""; 
            $pkg_options->{'MaxVersion'} = "4.7.0.0"   if $pkg_options->{'MaxVersion'} eq ""; 
        }
        elsif ($pkg_options->{'AMTarget'} eq "AM501SP2")
        {
            $pkg_options->{'Version'}    = "4.6.262.0" if $pkg_options->{'Version'}    eq ""; 
            $pkg_options->{'MinVersion'} = "4.6.204.0" if $pkg_options->{'MinVersion'} eq ""; 
            $pkg_options->{'MaxVersion'} = "4.7.0.0"   if $pkg_options->{'MaxVersion'} eq ""; 
        }
        elsif ($pkg_options->{'AMTarget'} eq "AM60")
        {
            $pkg_options->{'Version'}    = "6.0.0.0" if $pkg_options->{'Version'}    eq ""; 
            $pkg_options->{'MinVersion'} = "6.0.0.0" if $pkg_options->{'MinVersion'} eq ""; 
            $pkg_options->{'MaxVersion'} = "7.0.0.0" if $pkg_options->{'MaxVersion'} eq ""; 
        }
        elsif ($pkg_options->{'AMTarget'} eq "AM65")
        {
            $pkg_options->{'Version'}    = "6.5.0.0" if $pkg_options->{'Version'}    eq ""; 
            $pkg_options->{'MinVersion'} = "6.5.0.0" if $pkg_options->{'MinVersion'} eq ""; 
            $pkg_options->{'MaxVersion'} = "7.0.0.0" if $pkg_options->{'MaxVersion'} eq ""; 
        }
        elsif ($pkg_options->{'AMTarget'} eq "ALL_VERSIONS")
        {
            print_log("INFORMATION: Option 'AMTarget' set to 'ALL_VERSIONS'. The 'Version', 'MinVersion' and 'MaxVersion' "
                      ."options must be defined for the stanza or a webdownload will not be generated.\n");
        }


        ##
        ## The following checks prevent a package from being generated. The AMTarget 
        ## and InstallConfFile checks are designed pkg.conf functionality. The warnings
        ## serve only to inform the user.
        ##

        # Check PackageName defined.
        if ($pkg_options->{'PackageName'} eq "") {
            print_log("ERROR: Option 'PackageName' for stanza '$stanza_name' in file '$PKG_CONF_PATH' is required.\n");
            $marked_for_death{$pkg_index} = 1;
        }

        # Check that the stanza matches the AM Target being built.
        unless ($pkg_options->{'AMTarget'} eq $ENV{'AM_TARGET'} || $pkg_options->{'AMTarget'} eq "ALL_VERSIONS") {
            print_log("INFORMATION: AMTarget for stanza '$stanza_name' in file '$PKG_CONF_PATH' does not match current AM_Target.\n");
            $marked_for_death{$pkg_index} = 1;
        }

        # Check Version defined.
        if ($pkg_options->{'Version'} eq "") {
            print_log("ERROR: Option 'Version' for stanza '$stanza_name' in file '$PKG_CONF_PATH' is required.\n");
            $marked_for_death{$pkg_index} = 1;
        }

        # Check MinVersion defined.
        if ($pkg_options->{'MinVersion'} eq "") {
            print_log("ERROR: Option 'MinVersion' for stanza '$stanza_name' in file '$PKG_CONF_PATH' is required.\n");
            $marked_for_death{$pkg_index} = 1;
        }

        # Check MaxVersion defined.
        if ($pkg_options->{'MaxVersion'} eq "") {
            print_log("ERROR: Option 'MaxVersion' for stanza '$stanza_name' in file '$PKG_CONF_PATH' is required.\n");
            $marked_for_death{$pkg_index} = 1;
        }

        # Check that install config file exists.
        unless (-s "$pkg_options->{'InstallConfFile'}") {
            print_log("WARNING: InstallConfFile for stanza '$stanza_name' in file '$PKG_CONF_PATH' has zero size.\n");
            $marked_for_death{$pkg_index} = 1;
        }

        # Check ProductName defined.
        if ($pkg_options->{'ProductName'} eq "") {
            print_log("ERROR: Option 'ProductName' for stanza '$stanza_name' in file '$PKG_CONF_PATH' is required.\n");
            $marked_for_death{$pkg_index} = 1;
        }
 
        # Check S1Outname defined. If so, verify format matches the standard.
        if ($pkg_options->{'S1Outname'} eq "") {
            print_log("ERROR: Option 'S1Outname' for stanza '$stanza_name' in file '$PKG_CONF_PATH' is required.\n");
            $marked_for_death{$pkg_index} = 1;
        } elsif ($pkg_options->{'S1Outname'} !~ /^AM\d+_.*_setup$/i) {
            print_log("WARNING: Option 'S1Outname' for stanza '$stanza_name' in file '$PKG_CONF_PATH' is improperly formatted.\n"
                      ."The correct format is 'AM<version>_<Module>_setup'.\n");
        }

        # Check S2Outname format.
        if ( ($pkg_options->{'EnableStageTwo'} eq "enable") && 
             ($pkg_options->{'S2Outname'} !~ /^AM\d+_.*_\d\d$/) ){
            print_log("WARNING: Option 'S2Outname' for stanza '$stanza_name' in file '$PKG_CONF_PATH' is improperly formatted.\n"
                      ."The correct format is 'AM<version>_<Module>_<AppMajor><AppMinor>'.\n");
        }

    }

    # The second pass prevents packages from being built.
    {
        my @temp_packagestobuild;

        for my $pkg_index (0 .. $#packagestobuild) {
            push @temp_packagestobuild, $packagestobuild[$pkg_index] unless (defined($marked_for_death{$pkg_index}));
        }

        @packagestobuild = ();
        @packagestobuild = @temp_packagestobuild;

        print_log("Number of packages to build: ".scalar @packagestobuild."\n");
    }

}


##
## gen_packages
##
## Generate the packages using the information in the package array
##
sub gen_packages {

    # Save the current directory
    my $dev_dir = abs_path(&cwd);
    # Change slashes to backslashes
    $dev_dir =~ s/\//\\/g;

    my $cmd = "";
    for my $pkg_options (@packagestobuild) {
        print_log("\n\nBuilding package for $pkg_options->{'PackageName'}\n\n");

        my $maint_pkg = "MAINTX_$pkg_options->{'Version'}-$pkg_options->{'PackageName'}";
        my $app_specific_pkg_dir = "$maintx_pkgs_dir\\$maint_pkg";

        # Reformat specified text files. This can also be done using the line
        # ending option of the clientspec, but let's do it here too. Sometime
        # we pull all files with unix endings because they're used on both
        # Windows and UNIX systems.
        &reformat_text_files($pkg_options->{'ReformatFiles'});

        # Create the module-specific install project. This includes generating
        # the install project from a template, creating the file groups, making
        # KSs writeable, and copying module-specific install scripts.
        &build_module_specific_install(\$pkg_options, 
                                       $app_specific_pkg_dir, 
                                       $maint_pkg);

        # Generate the stageone installation from the module-specific project.
        # This includes compiling the install scripts, building the install
        # and generating the first package for the web.
        if (&build_stageone_package(\$pkg_options, $app_specific_pkg_dir, $maint_pkg)) {

            # Build a StageTwo package for those that need one
            if ($pkg_options->{'EnableStageTwo'} eq "enable") {
                my $s2_pkg_success = &build_stagetwo_package(\$pkg_options, 
                                                             $app_specific_pkg_dir, 
                                                             $dev_dir);
    
                # Sign the web downloadable stage two packages
                if ($pkg_options->{'SignPackage'} eq "enable" && $s2_pkg_success) {
    
                    my $webdownloads_abs_path = abs_path($maintx_webdownloads);
    
                    if (-e "$script_dir\\digitallysignfile.pl") {
                        my $cmd = "perl $script_dir\\digitallysignfile.pl "
                                 .      "\"$webdownloads_abs_path\\$pkg_options->{'S2Outname'}.exe\" "
                                 .      "\"$webdownloads_abs_path\\$pkg_options->{'S2Outname'}_pwd.exe\""; 
                        print_log("Execute Command: $cmd\n");
                        system($cmd);
                    } else {
                        print_log("INFORMATION: Digital signing of packages not performed.\n");
                    }
                }
            }
        } else {
            print_log("ERROR: StageOne package not created!\n");
        }
    } 
}


##
## build_module_specific_install
##
## Generates a module specific install project from the template install.
## 
sub build_module_specific_install {
    my $pkg_options_ref = $_[0];
    my $app_package_dir = $_[1];
    my $app_package     = $_[2];

    # Dereference the reference to a reference to a hash to make accessing
    # the hash elements easier.
    my $pkg_options = $$pkg_options_ref;
    $app_package_dir =~ s/\//\\/g;

    # Use the buildInstallPackage Perl script to do the work of creating
    # the module specific install project
    my $cmd = "perl $pkg_build_script "
            . "-l $pkg_options->{'MinVersion'} "
            . "-u $pkg_options->{'MaxVersion'} "
            . "-v $pkg_options->{'Version'} "
            . "-o $pkg_options->{'S1Outname'} "
            . "$pkg_options->{'InstallConfFile'} $maintx_pkgs_dir";
    print_log("Execute Command: $cmd\n");
    system($cmd) && die "ERROR: Create module specific install project failed: $?";

    # Copy app module specific patches over standard maintenance installer
    # files. This allows per-project patches to be applied to the 
    # maintenance installer code without affecting other projects.
    if (defined $pkg_options->{'PatchDir'}) {
        &apply_patches($app_package_dir, $pkg_options->{'PatchDir'});
    }

    # Add another Patch Dir variable, but this one handles multiple
    # patch directories. At some point the first should be phases out.
    if (defined $pkg_options->{'PatchDirs'}) {
        for ( @{$pkg_options->{'PatchDirs'}} ) {
            print_log("Patch Dir: $_\n");
            &apply_patches($app_package_dir, $_);
        }
    }

    # Make the project file and script files writeable
    system("attrib -r \"$app_package_dir\\$app_package.ipr\"");
    system("attrib -r \"$app_package_dir\\Script Files\\Setup.*\"");

    # bmg - 5.12.2004: Removed support for KSDirs and SQLDirs macros.
}


##
## build_stageone_package
##
## Generate the stage one package by compiling the install scripts, building
## the installation, and then generating the package for the web self-extracting
## installer.
##
sub build_stageone_package {
    my $pkg_options_ref = $_[0];
    my $app_package_dir = $_[1];
    my $app_package     = $_[2];

    my $fatal_error = "";

    # Dereference the reference to a reference to a hash to make accessing
    # the hash elements easier.
    my $pkg_options = $$pkg_options_ref;
    $app_package_dir =~ s/\//\\/g;

    # Change into the script files directory to compile
    my $saved_dir = abs_path(&cwd);
    chdir("$app_package_dir\\Script Files");

    # Add the InstallShield compile directory to the path. This step is
    # needed because otherwise long paths would be used for both the 
    # command name and the include directory. Experience showed that windows
    # did not like this at all.
    $ENV{PATH} = "$COMPILE_PATH;$ENV{PATH}";
    my $cmd_results = "";
    my $cmd = "Compile /i\"$INCLUDE_DIR\" setup.rul > ..\\ISBuild.log";
    print_log("Execute Command: $cmd\n");
    $cmd_results = `$cmd`;
    print STDOUT "$cmd_results";
    $fatal_error = 1 if (&check_errors_warnings($cmd_results));

    # Change back to the dev dir to run the build step
    chdir $saved_dir;
    $cmd = "\"$PACKAGE_EXE\" /mdefault /p$app_package_dir";
    print_log("Execute Command: $cmd\n");
    $cmd_results = `$cmd`;
    print STDOUT "$cmd_results";
    $fatal_error = 1 if (&check_errors_warnings($cmd_results));

    # Now that media is built, it's safe to move the child installs to 
    # their final location
    &add_child_installs($app_package_dir, "childinstalls") 
        if (-d "$app_package_dir\\childinstalls");

    # If packaging encountered what AIG considers to be a fatal error, don't do 
    # the PFW step. This will prevent the stage two package from being created.
    if ($fatal_error == 0) {
        # Now package everything in silent mode
        $cmd = "\"$PFW_EXE\" $app_package_dir\\$app_package.pfw -a -s";
        print_log("Execute Command: $cmd\n");
        system($cmd);
    }

    # Verify that the stageone package was created
    return &does_file_exist("$app_package_dir\\$pkg_options->{'S1Outname'}.exe");
}


##
## build_stagetwo_package
##
## Generate the stage two package. This package will be posted to the web.
##
sub build_stagetwo_package {
    my $pkg_options_ref = $_[0];
    my $app_package_dir = $_[1];        # App Module specific package dir
    my $s2_base_path    = $_[2];        # Base path for .pfw file

    # Dereference the reference to a reference to a hash to make accessing
    # the hash elements easier.
    my $pkg_options = $$pkg_options_ref;

    my $pkg_generated = 1;

    # First create a StageTwo PFW
    &build_stagetwo_pfw($s2_base_path,
                        $pkg_options->{'S2Outname'},
                        $maintx_webdownloads,
                        $pkg_options->{'ProductName'},
                        $pkg_options->{'Version'},
                        $pkg_options->{'S2Password'});

    # Add the StageOne output to the list of files for StageTwo.
    push @{$pkg_options->{'S2Files'}}, "$app_package_dir\\$pkg_options->{'S1Outname'}.exe";

    # Prepare the "live" directory for StageTwo packages
    &prepare_s2_package_dir("$maintx_webdownloads\\s2temp",
                            $pkg_options->{'S2Files'});

    # Generate the packages. The first package generates an webdownloadable
    # unprotected by a password. The second package generates a password
    # protected webdownloadable.
    my $cmd = "\"$PFW_EXE\" $maintx_webdownloads\\$pkg_options->{'S2Outname'}.pfw -a -s";
    print_log("Execute Command: $cmd\n");
    system($cmd);

    $cmd = "\"$PFW_EXE\" $maintx_webdownloads\\$pkg_options->{'S2Outname'}_pwd.pfw -a -s";
    print_log("Execute Command: $cmd\n");
    system($cmd);

    # Verify that web downloadable package was generated
    my $s2_exists  = &does_file_exist("$maintx_webdownloads\\$pkg_options->{'S2Outname'}.exe");
    my $s2p_exists = &does_file_exist("$maintx_webdownloads\\$pkg_options->{'S2Outname'}_pwd.exe");

    if ($s2_exists == 0 || $s2p_exists == 0) {
        print_log("ERROR: StageTwo Packages were not created.\n");
        $pkg_generated = 0;

        # Check that the files included in StageTwo exist
        for (@{$pkg_options->{'S2Files'}}) { &does_file_exist($_); }
    }

    return $pkg_generated;
}


##
## build_stagetwo_pfw
##
## Build the Stage Two package for web config file from the template
##
sub build_stagetwo_pfw {
    my $s2basepath    = $_[0];
    my $s2outname     = $_[1];
    my $s2outpath     = $_[2];
    my $module_name   = $_[3];
    my $version       = $_[4];
    my $password      = $_[5] || "";


    # Different output name for password protected packages
    my $s2outname_pwd = $s2outname . "_pwd";

    my $stagetwo_template = "$template_dir\\StageTwo.pfw";
    my $pfw_stagetwo      = "$s2basepath\\$s2outpath\\$s2outname.pfw";
    my $pfw_stagetwo_pwd  = "$s2basepath\\$s2outpath\\$s2outname_pwd.pfw";

    open(STAGETWO,     "< $stagetwo_template") || die "open $stagetwo_template: $!";
    open(PFW_S2_FILE,  "> $pfw_stagetwo")      || die "open $pfw_stagetwo: $!";
    open(PFW_S2P_FILE, "> $pfw_stagetwo_pwd")  || die "open $pfw_stagetwo_pwd: $!";

    # Replace the macros in the template file with actual values
    while (<STAGETWO>) {
        s/\$\{MODULE_NAME\}/$module_name/g;
        s/\$\{MODULE_VERSION\}/$version/g;
        s/\$\{STAGE2_BASE_PATH\}/$s2basepath/g;
        s/\$\{STAGE2_OUTPATH\}/$s2outpath/g;

        # Generate two .pfw files, one with a password, one without. 
        # The only differences between the files will be the inclusion
        # of the password and a slightly different output name.
        if (/\$\{STAGE2_OUTNAME\}/) {
            my $line = $_;
            s/\$\{STAGE2_OUTNAME\}/$s2outname/g;
            print PFW_S2_FILE;
            $line =~ s/\$\{STAGE2_OUTNAME\}/$s2outname_pwd/g;
            print PFW_S2P_FILE $line;
        } elsif (/\$\{PASSWORD\}/) {
            my $line = $_;
            s/\$\{PASSWORD\}//g;
            print PFW_S2_FILE;
            $line =~ s/\$\{PASSWORD\}/$password/g;
            print PFW_S2P_FILE $line;
        } else {
            print PFW_S2_FILE;
            print PFW_S2P_FILE;
        }
    }

    close(PFW_S2_FILE);
    close(PFW_S2P_FILE);
    close(STAGETWO);
}


##
## add_child_installs
##
## Move the child installs from their temporary location under childinstalls
## to the final location of Media/default/Disk Images/Disk1. This is done
## here because the media build wizard deletes all files under the media
## directory when making new media.
##
sub add_child_installs {
    my $app_module_dir    = $_[0];
    my $childinstalls_dir = $_[1];

    ##
    ## add_child_install_file -- For directories other than the starting dir,
    ##     move the child install setup files under Disk1.
    ##
    sub add_child_install_file {
        unless ($File::Find::dir eq "$app_module_dir/$childinstalls_dir") {
            # Ignore the path up until the childinstalls directory
            my $file_dir = $File::Find::dir;
            $file_dir =~ s/.*\Q$app_module_dir\/$childinstalls_dir\/\E//;
            my $final_file_dir = "$app_module_dir/Media/Default/Disk Images/Disk1/$file_dir";

            mkpath($final_file_dir, 0, 0777) unless (-d $final_file_dir);
            move($File::Find::name, $final_file_dir);
        }
    }

    # File::Find is just too cooooool.....
    find({ wanted => \&add_child_install_file, no_chdir => 1 }, 
         "$app_module_dir/$childinstalls_dir");
}


##
## prepare_s2_package_dir
##
## Prepares a working directory for StageTwo packages. All pre-existing files
## in the directory are removed. Files to be packaged in the StageTwo
## webdownloadable are then copied to the directory. 
##
sub prepare_s2_package_dir {
    my $s2_working_dir = $_[0];
    my $file_list_ref  = $_[1];

    # Create the directory if it doesn't exist
    mkdir $s2_working_dir if (! -d $s2_working_dir);

    # Remove all files from the directory
    my @existing_files = glob("$s2_working_dir\\*");
    my $files_unlinked = unlink @existing_files;
    warn "WARNING: Not all files were deleted: Files: ".scalar @existing_files
        ." Deleted: $files_unlinked. $!\n" 
        if (scalar @existing_files != $files_unlinked);

    # Copy the files into the empty working directory. 
    #
    # bmg 5.14.2004 -- Use the DosGlob to properly expand wildcards.
    # All matches will be copied.
    for (@$file_list_ref) { 
        # Replace backslash with forward slash. This is so that we can 
        # escape spaces properly. Don't need all whitespace, just the space.
        # This also means we need to use the builtin Perl copy, and not
        # shell out to system to do it.
        s/\\/\//g;
        s/ /\\ /g;

        for my $s2file (glob($_)) {
            print_log("Copy:$s2file\tto:$s2_working_dir\n");
            print_log("Copy Failed: $!\n") unless copy($s2file, "$s2_working_dir\\"); 
        }
    }
}

##
## apply_patches
##
## Copy files from the patch_dir directory over the corresponding files in
## the app specific module install project directory.
##
sub apply_patches {
    my $app_package_dir = $_[0];
    my $patch_dir       = $_[1];

    if (-d $patch_dir) {
        # Convert the patch_dir from a (potentially) relative path to an
        # absolute path. Since relative paths are from dev/ and the current
        # working directory is about to change away from dev/ the relative
        # path becomes invalid
        $patch_dir = abs_path($patch_dir);

        # Save the current directory (should be dev/)
        my $saved_dir = abs_path(&cwd());

        # Change to the app specific module install project directory
        chdir($app_package_dir);

        # Traverse the patch directory and apply the updates
        find({ wanted => \&apply_patch, no_chdir => 1 }, $patch_dir);

        # Change back to the original directory
        chdir($saved_dir);
    } else {
        print_log("WARNING: Patch Directory $patch_dir defined but "
                    ."does not exist. Patches WILL NOT BE APPLIED.\n");
    }
}


##
## apply_patch
##
## Copy the patch file to the project directory, overwriting the existing
## file, if any.  This subroutine is intended to be called as the "wanted"
## function passed to File::Find, and probably won't work as expected
## otherwise.
##
sub apply_patch {
    my $patch_file = $File::Find::name;
    my $maint_file = $patch_file;

    # Convert all forward slashes (/) to backslashes (\)
    $patch_file =~ s/\//\\/g;
    $maint_file =~ s/\//\\/g;

    # The path to the file found is different up until $maintx_top_dir. 
    # Remove this portion of the path from the maintenance file. This makes
    # the maintenance file path relative to the app specific module install
    # directory.
    $maint_file =~ s/.*\Q$maintx_top_dir\E//;

    if (-d $patch_file) {
        # If the directory doesn't exist, make it or die trying
        -d $maint_file || mkdir($maint_file, 0777) || die "mkdir $maint_file";
    }
    elsif (-f $patch_file) {
        # Delete the existing maintenance file 
        unlink($maint_file, 0777) if -f $maint_file;

        # Copy the patch file over the original maintenance file. Since the
        # current directory is the app specific install project directory,
        # the maintenance file path can be relative (and is).
        copy($patch_file, $maint_file) || die "copy($patch_file, $maint_file)";

        # Apply proper file attributes
        chmod($maint_file, 0444) if ! -w $patch_file;
        chmod($maint_file, 0666) if   -w $patch_file;
    }
}


##
## reformat_text_files
##
## Reformat the specified text files with correct Windows line endings.
##
## Side Effect: The files are replaced with versions containing line
##              endings using CRLF.
##
sub reformat_text_files {
    my $file_list_ref = $_[0];

    for my $file ( @$file_list_ref ) {
        # only try to convert the file if it really exists
        &unix2dos($file) if (-e $file);
    }
}


##
## does_file_exist
##
## Verify that the specified file(s) exist.
##
## Returns: 1 if all files exist. Else 0.
## Side Effect: If a file does not exist, write message to STDOUT
##
sub does_file_exist {
    my @file_list = @_;
    my $exists    = 1;
    my $file      = "";

    foreach $file (@file_list) {
        unless (-e $file) {
            print_log("ERROR: The file: $file does not exist.\n");
            $exists = 0;
        }
    }

    return $exists;
}


##
## unix2dos
##
## Reformat a file from just carriage returns to carriage returns and 
## line feeds
##
## Side Effect: The file is rewritten using CRLF line endings
##
sub unix2dos {
    my $source = $_[0];

    open(FILEIN,  "< $source")     or die "unix2dos: Unable to open source file $source";
    open(FILEOUT, "> $source.new") or die "unix2dos: Unable to open destination file $source.new";

    while(chomp($_=<FILEIN>)) { print FILEOUT "$_\n"; }

    close FILEIN;
    close FILEOUT;
	
    # replace source file with the new file only if the new file exists
    if( -e "$source.new" ) {
        unlink $source;
        &move("$source.new", $source);        
    } else {
        warn "unix2dos: $source was not reformatted because modified version of file $source.new was not found";
    }
}


##
## check_errors_warnings
##
## This function checks for errors and warnings in the input. The input is typically
## from a third party tool, which may generate errors/warnings, but still succeed.
## However, we may consider these warnings to be fatal.
## 
## The caller is responsible for stopping the packaging when a fatal error is encountered.
##
sub check_errors_warnings {
    my $to_check = $_[0];

    my @check_lines = ();
    my $fatal_error = 0;

    # If a filename has been passed in, read the file into an array. Otherwise,
    # split the file into an array to search.
    if (-f $to_check) {
        open ERR_FILE, "< $to_check";
        @check_lines = <ERR_FILE>;
        close ERR_FILE;
    } else {
        @check_lines = split(/\n/, $to_check);
    }

    # Search the input for errors or warnings that should cause the install to fail.
    # The build should explicitly fail when certain errors/warnings are encountered.
    # Since we're using an external tool to create the packages, all we can do it
    # look at what it generates, then die if we find something we don't like.
    for (@check_lines) {
        # If a file to be included cannot be found, mark it as an error.
        $fatal_error = 1 if (/Warning -5000:/);
    }

    return $fatal_error;
}


##
## print_log
##
## Prints messages to logfile and the screen. The filehandles are opened at
## the start of this script.
##
sub print_log {

    print STDOUT           join " ", @_;
    print main::SCREENOUT  join " ", @_;
}


##
## dump_packaging_errors
##
## Searches the maintx logfile for packaging errors and warnings. If encountered,
## they're dumped to the screen.
##
sub dump_packaging_errors {
    my $aig_logfile     = $_[0];

    #print SCREENOUT "Entering dump_packaging_errors\n";

    if (-e $aig_logfile) {
        open MLOG, "< $aig_logfile" or die "Failed to open the AIG logfile: $!\n";
        print SCREENOUT "Dumping additional packaging information...\n\n";
        while (<MLOG>) { 
            # Look for lines that are errors or warnings.
            if (/\berror\b/i || /\bwarning\b/i) {
                # Special processing based on specific warning/errors

                # If a file to be included cannot be found, mark it as an error.
                if (/Warning -5000:/) {
                    $_ = "ERROR: Attempting to package a non-existing file. InstallShield Message: $_";
                }
                print SCREENOUT $_; 
            }
        }
        print SCREENOUT "Finished packaging output.\n";
        close MLOG;
    } else {
        print SCREENOUT "WARNING: AIG logfile: $aig_logfile does not exist! Warnings and errors may have been missed.\n";
    }

}


##
## get_script_directory
##
## Return the full path to the directory containing this script.
##
sub get_script_directory {

    my($path) = $0 =~ /(.*)\\[^\\]*$/;

    $path ||= '.';

    if ( $path && $path !~ /^([a-z]:|\\)/i ) {
        $path = abs_path(&cwd . "\\$path");
    }

    $path =~ s/\//\\/g;
    return $path;
}
