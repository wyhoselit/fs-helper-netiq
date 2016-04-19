#
# buildPFW.pl -- Build a PFW file for use with PackageForTheWeb.
#
# Usage: perl buildPFW.pl [-d module_description] [-c module_comment] \
#                         [-v module_version] package_path
#
# The package_path is the InstallShield package directory (which contains
# subdirectories such as "File Groups", "Setup Files", etc.).  The output
# is a file in the package directory with the same basename as the last
# component of the package directory path, and an extension of ".pfw".
#
# -d  Description, e.g., "AppManager for Web ResponseTime"
# -c  Comment, e.g., "Response time measurements for web and Internet mail"
# -v  Version, e.g., 1.0
# -o  Package output name, e.g., "AM50_MaintenanceInstaller"
#
# Note that the version is the module version, not the AppManager version
# that this project is intended to work with.
#

use strict;

use Cwd 'cwd', 'abs_path';
use Getopt::Std;

our($opt_c, $opt_d, $opt_v, $opt_o);

getopt('c:d:v:o:');

my $package_path = shift @ARGV || usage();
   $package_path =~ s/\//\\/g;

my $package_name = $package_path;
   $package_name =~ s/.*\\//;

my $package_desc    = $opt_d;
my $package_comment = $opt_c;
my $package_version = $opt_v;
my $package_outname = $opt_o;

my $template_path = getScriptDirectory() . "\\..\\templates\\StageOne.pfw";
my $pfw_file_path = "$package_path\\$package_name.pfw";

open(TEMPLATE, "< $template_path") || die "open $template_path: $!";
open(PFW_FILE, "> $pfw_file_path") || die "open $pfw_file_path: $!";

while (<TEMPLATE>) {
    s/\$\{MODULE_PATH\}/$package_path/g;
    s/\$\{MODULE_NAME\}/$package_name/g;
    s/\$\{MODULE_DESC\}/$package_desc/g;
    s/\$\{MODULE_COMMENT\}/$package_comment/g;
    s/\$\{MODULE_VERSION\}/$package_version/g;
    s/\$\{MODULE_OUTNAME\}/$package_outname/g;
    print PFW_FILE;
}

close(PFW_FILE);
close(TEMPLATE);

exit 0;


sub usage
{
    print STDERR "Usage: $0 package_path\n";
    exit 1;
}


sub getScriptDirectory
{
    my($path) = $0 =~ /(.*)\\[^\\]*$/;

    $path ||= '.';

    if ($path && $path !~ /^([a-z]:|\\)/i) {
        $path = abs_path(cwd() . "\\$path");
    }

    $path =~ s/\//\\/g;
    $path;
}

