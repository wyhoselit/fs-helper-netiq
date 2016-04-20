#!/usr/bin/perl -w


my $xml_doc ="";
my $pMemory ="N/A";
my $osversion ="N/A";
my $kernel ="N/A";
my $hostname ="N/A";

our ($ret, $sysname, $nodename, $release, $version, $machine);  
our $start_time = time();
our $swap_total = 0;
our $partial_disc = 0;      # set it if any portion is partially discovered
our $partial_result = "Discovery partially successful.";



$_ = `uname -a`;
($sysname, $nodename, $release) = split(/\s+/);
$version = `uname -v`;
$machine = `uname -m`;

our $uid = `id`;
if ($uid =~ /euid=(\d+)/) {
    $uid = $1;
} elsif ($uid =~ /^uid=(\d+)/) {
    $uid = $1;
}


#debug
# Debug function
our ($debug);

#truncate old debug file
open(DEBUG, ">/tmp/discovery_debug");
close(DEBUG);

$debug = 1;
sub printd {
    if ($debug) {
        my $time = time()- $start_time;
        open(DEBUG, ">>/tmp/discovery_debug");
        print DEBUG "$time: @_";
        close(DEBUG);  
    }
}

my ($debug_date);

$debug_date = `date`;
printd("\n-------------------------------------------------------------------------\n$debug_date\n");


&disc_machine();



print "+++$xml_doc+++";







##################
# Discover Machine
sub disc_machine {
    my @MACHINE_HEADER = ("Name", "O.S.", "Release", "Architecture", "Kernel ID", "Domain");


    my $machine_name        =   0;
    my $machine_os          =   1;
    my $machine_release     =   2;
    my $machine_architecture    =   3;
    my $machine_kernelid        =   4;
    my $machine_installTime      =   5;
    my $machine_cpucount = 0;
    my (@MACHINE, $i);

    # set diagnostic information
    $mainsection = "discover_machine";

	
    # Get number of CPUs for licensing information
    if ($sysname eq 'SunOS') {
        $machine_cpucount = `psrinfo | wc -l`;
    } elsif ($sysname eq 'Linux') {
        # count hyperthreaded CPU's as 1 for licensing, but N when monitoring.  Non-hyperthreaded CPU's don't 
        #   have a "Physical Processor" line.
        $machine_cpucount = `cat /proc/cpuinfo | grep -i \"^physical processor\" | sort -u | wc -l`;
        if ($machine_cpucount == 0) {
            $machine_cpucount = `cat /proc/cpuinfo | grep -i ^processor | sort -u | wc -l`;
        }
    } elsif ($sysname eq 'AIX') {
        $machine_cpucount = `lscfg -vl proc\* | grep proc | wc -l`;
    } else {
        # HP-UX
        $machine_cpucount = `ioscan -kC processor | grep processor | wc -l`;
    }

    # Get machine information
	$nodename =~ tr/a-z/A-Z/;
    $MACHINE[$machine_name] = $nodename;
    $MACHINE[$machine_os] = $sysname;
    $MACHINE[$machine_release] = $release;
    $MACHINE[$machine_installTime] = $version;

    if ($sysname eq 'SunOS') {
        $MACHINE[$machine_architecture] = "32-bit";
        if ($MACHINE[$machine_release] >= 5.7) {
            $MACHINE[$machine_architecture] = `isainfo -b`;
            $MACHINE[$machine_architecture] = "$MACHINE[$machine_architecture]-bit";
        }
        $MACHINE[$machine_kernelid] = $version;
    } elsif ($sysname eq 'Linux') {
    	if ( -e "/etc/redhat-release"){
	        $MACHINE[$machine_release] = `cat /etc/redhat-release`;	
    	}elsif(-e "/etc/SuSE-release"){
    		$MACHINE[$machine_release] = `head -1 /etc/SuSE-release`;	
    	}
        $MACHINE[$machine_kernelid] = $release;
	my $arch = `arch`;
	if ( $arch =~ /i386/ ) {
		$MACHINE[$machine_architecture] = "32-bit i386";	
	}elsif( $arch =~ /i686/ ) {
		$MACHINE[$machine_architecture] = "32-bit i686";	
	}elsif( $arch =~ /ia64/ ) {
		$MACHINE[$machine_architecture] = "64-bit Itanium";	
        }elsif( $arch =~ /x86(_|-)64|/ ) {
        	$MACHINE[$machine_architecture] = "32/64-bit Opteron";	
        }
    } elsif ($sysname eq 'AIX') {
        my $aix_level = `oslevel`;
        my $aix_level3 = 0;
        $MACHINE[$machine_release] = $version.$release;
        $MACHINE[$machine_architecture] = "32-bit";

                # expecting oslevel output in form: 4.3.3.0
        if ( $aix_level =~ /\d+\.\d+\.(\d+)\.\d+/ ) {
            $aix_level3 = $1;
            printd( "oslevel = $aix_level; aix_level3 = $aix_level3\n" );
        }
                # 64-bit is available in release 4.3.3 and after
        if ( $version > 4 || $release > 3 || $aix_level3 > 2 ) {
            if ($uid == 0) {
                $MACHINE[$machine_architecture] = `bootinfo -K`;
            }
            else {
                $MACHINE[$machine_architecture] = `getconf LONG_BIT`;
            }

            $MACHINE[$machine_architecture] = "$MACHINE[$machine_architecture]-bit";
        }
        $MACHINE[$machine_kernelid] = `oslevel`;
    } else {
        #HP-UX
        if($MACHINE[$machine_release] gt "B.10.20")
        {
            $MACHINE[$machine_architecture] = `getconf KERNEL_BITS` . "-bit";
        }
        else
        {
            $MACHINE[$machine_architecture] = "32-bit";
        }
        $MACHINE[$machine_kernelid] = $release;
    }


    checkNA($MACHINE[$machine_name], "Machine $MACHINE_HEADER[$machine_name]");
    $xml_doc .= "    <LINUX_MACHINEFOLDER INST_NAME=\"LINUX:$MACHINE[$machine_name]\" IconID=\"32\"";
    for ($i = 1; $i <= $#MACHINE_HEADER; $i++) {

        #Insert processor count after the machine_os for licensing info
        $machine_cpucount =~ s/\s//g;
        if ($i == $machine_os) {
            if ($machine_cpucount == 1) {
                $xml_doc .= " DETAIL$i=\"$MACHINE[$i] ($machine_cpucount CPU)\"";
            }
            else {
                $xml_doc .= " DETAIL$i=\"$MACHINE[$i] ($machine_cpucount CPUs)\"";
            }
        }
        else {
            $xml_doc .= " DETAIL$i=\"$MACHINE[$i]\"";
        }
    }
    $xml_doc .= " DETAIL6=\"N/A\">\n";

    &disc_cpu();
    &disc_memory();
    &disc_filesystem();
    &disc_network();

    $xml_doc .= "    </LINUX_MACHINEFOLDER>\n";
}



##############
# Discover CPU


sub disc_cpu {
#   @CPU_HEADER = ("Name", "Manufacture", "Architecture", "Speed (MHz)", "Frequency (MHz)", "Cache (MB)");
    my $CPU_HEADER_SIZE = 5;


    my $cpu_name            =   0;  # Indices of CPU structure
    my $cpu_manufacture     =   1;
    my $cpu_architecture        =   2;
    my $cpu_speed           =   3;
    my $cpu_frequency           =   4;
    my $cpu_cache           =   5;
    my ($ret, $num_cpu, $get_cpu, $i, $j, @CPU,$arch);
        my ($proc_name, $cpu_frequency_val);

    # set diagnostic information
    $mainsection = "discover_cpu";
	if ($sysname eq 'Linux') {
        $num_cpu = `cat /proc/cpuinfo | grep ^processor | wc -l`;

        # Get individual CPU information
        for ($i = 0; $i < $num_cpu; $i++) {
            my $arch = `uname -p`;
            $CPU[$i][$cpu_name]   = GetUtilityValue("cat /proc/cpuinfo | grep ^processor", $i + 1, 3);
            $CPU[$i][$cpu_manufacture] = GetUtilityValue("cat /proc/cpuinfo | grep vendor", $i + 1, 3);
            $i++;
            if ($arch =~ /ia64/i) {
			    $CPU[$i - 1][$cpu_architecture] = $arch;
			} else {
                $CPU[$i - 1][$cpu_architecture] = `cat /proc/cpuinfo | grep \"model name\" | head -n $i | tail -1l | cut -d : -f2`;
            }
            $CPU[$i - 1][$cpu_architecture] =~ s/^\s+//;
            $CPU[$i - 1][$cpu_architecture] =~ s/\s+$//;
            $i--;
            $CPU[$i][$cpu_speed]  = GetUtilityValue("cat /proc/cpuinfo | grep \"cpu MHz\"", $i + 1, 4);
            if ($arch =~ /ia64/i) {
			    $CPU[$i][$cpu_cache]  = "N/A";
			} else {
                $CPU[$i][$cpu_cache]  = GetUtilityValue("cat /proc/cpuinfo | grep \"cache size\"", $i + 1, 4) / 1000;
            }
            $CPU[$i][$cpu_frequency] = "N/A";
        }
    }

    $xml_doc .= "      <LINUX_CPUFOLDER INST_NAME=\"CPU\">\n";
    for ($i = 0; $i < $num_cpu; $i++) {
        checkNA($CPU[$i][$cpu_name], "CPU $i, CPU name");
        $xml_doc .= "        <LINUX_CPUOBJ INST_NAME=\"$CPU[$i][$cpu_name]\"";
        for ($j = 1; $j <= $CPU_HEADER_SIZE; $j++) {
            checkNA($CPU[$i][$j], "CPU $i, detail $j");
            $xml_doc .= " DETAIL$j=\"$CPU[$i][$j]\"";
        }
        $xml_doc .= "/>\n";
    }
    $xml_doc .= "      </LINUX_CPUFOLDER>\n";


}


#################
# Discover Memory


sub disc_memory {
    my $memory_physical =   0;
    my $memory_physical_name        =   0;
    my $memory_physical_size        =   1;
    my $memory_swap     =   1;
    my $memory_swap_name        =   0;
    my $memory_swap_size        =   1;
    my (@MEMORY_HEADER, $i, $j, @MEMORY_HEADER_SIZE, @MEMORY, $num_swap);

    # set diagnostic information
    $mainsection = "discover_memory";

#   $MEMORY_HEADER[$memory_physical][$memory_physical_name] = "Name";
#   $MEMORY_HEADER[$memory_physical][$memory_physical_size] = "Size (MB)";
#   $MEMORY_HEADER[$memory_swap][$memory_swap_name]     = "Name";
#   $MEMORY_HEADER[$memory_swap][$memory_swap_size]     = "Size (KB)";
    $MEMORY_HEADER_SIZE[$memory_physical]   =   1;
    $MEMORY_HEADER_SIZE[$memory_swap]   =   1;


    $MEMORY[$memory_physical][$memory_physical_name] = "Physical Memory";

	if ($sysname eq 'Linux') {
        $MEMORY[$memory_physical][$memory_physical_size] = GetUtilityValue("cat /proc/meminfo | grep \"MemTotal:\"", 1, 2) / 1000;


        $num_swap = `cat /proc/swaps | wc -l`- 1;
        for ($i = 0; $i < $num_swap; $i++) {
            $MEMORY[$memory_swap][$i][$memory_swap_name] = GetUtilityValue("cat /proc/swaps", $i + 2, 1);
            $MEMORY[$memory_swap][$i][$memory_swap_size] = GetUtilityValue("cat /proc/swaps", $i + 2, 3);
            $swap_total += $MEMORY[$memory_swap][$i][$memory_swap_size];
        }
    } 

    $xml_doc .= "      <LINUX_MEMORYFOLDER INST_NAME=\"Memory\">\n";
    checkNA($MEMORY[$memory_physical][$memory_physical_name], "Physical Memory name");
    $xml_doc .= "        <LINUX_PHYSICALMEMORYOBJ INST_NAME=\"$MEMORY[$memory_physical][$memory_physical_name]\"";
    for ($i = 1; $i <= $MEMORY_HEADER_SIZE[$memory_physical]; $i++) {
        checkNA($MEMORY[$memory_physical][$i], "Physical Memory, detail $i");
        $xml_doc .= " DETAIL$i=\"$MEMORY[$memory_physical][$i]\"";
    }
    $xml_doc .= "/>\n";
    $xml_doc .= "        <LINUX_SWAPFOLDER INST_NAME=\"Swap\">\n";
    for ($i = 0; $i < $num_swap; $i++) {
        checkNA($MEMORY[$memory_swap][$i][$memory_swap_name], "Swap Memory $i name");
        $xml_doc .= "          <LINUX_SWAPOBJ INST_NAME=\"$MEMORY[$memory_swap][$i][$memory_swap_name]\"";
        for ($j = 1; $j <= $MEMORY_HEADER_SIZE[$memory_swap]; $j++) {
            checkNA($MEMORY[$memory_swap][$i][$j], "Swap Memory $i, detail $j");
            $xml_doc .= " DETAIL$j=\"$MEMORY[$memory_swap][$i][$j]\"";
        }
        $xml_doc .= "/>\n";
    }
    $xml_doc .= "        </LINUX_SWAPFOLDER>\n";
    $xml_doc .= "      </LINUX_MEMORYFOLDER>\n";


}


#####################
# Discover Filesystem


sub disc_filesystem {

    my $fsys_physical       =   0;
    my $fsys_physical_name      =   0;
    my $fsys_physical_model     =   1;
    my $fsys_physical_size      =   2;
    my $fsys_physical_cyl       =   3;
    my $fsys_physical_hd        =   4;
    my $fsys_physical_sec       =   5;
    my $fsys_logical        =   1;
    my $fsys_logical_name       =   3;
    my $fsys_logical_fsys       =   1;
    my $fsys_logical_size       =   2;
    my $fsys_logical_mountpt        =   0;
    my $fsys_misc       =   2;
    my $fsys_misc_name          =   0;
    my $fsys_misc_num_hd        =   1;
    my $fsys_misc_num_cd        =   2;
    my $fsys_misc_num_fd        =   3;
    my $fsys_misc_num_td        =   4;
    my $fsys_misc_num_misc      =   5;
    my (@FSYS_HEADER, $section_begin, $section_end, $i, $section_text, $num_physical_disk, @FSYS, @FSYS_HEADER_SIZE, @num_logical_disk, $j, @possible_disks, $disk_type, @ide_disks, $disk_string, $k, @actual_disks);
            # variables required to support multipath
    my ($skip_it, %phys_found, $phys_dev, $phys_mod, $phys_cyl, $phys_hd, $phys_sec);
    my $full_info;
    my %logical_disk_hash=();
    my $df_worked = 0;
    my $cached_df_output = '/tmp/df_output';    # kludge to get past "df -k" hang
    my $tmp_fname = "/tmp/netiq_discovery.$$";

    # set diagnostic information
    $mainsection = "discover_filesystem";

#   $FSYS_HEADER[$fsys_physical][$fsys_physical_name]   =   "Name";
#   $FSYS_HEADER[$fsys_physical][$fsys_physical_model]  =   "Model";
#   $FSYS_HEADER[$fsys_physical][$fsys_physical_size]   =   "Total Size (KB)";
#   $FSYS_HEADER[$fsys_physical][$fsys_physical_cyl]    =   "Cylinder";
#   $FSYS_HEADER[$fsys_physical][$fsys_physical_hd]     =   "Head";
#   $FSYS_HEADER[$fsys_physical][$fsys_physical_sec]    =   "Sector";
#   $FSYS_HEADER[$fsys_logical][$fsys_logical_name]     =   "Name";
#   $FSYS_HEADER[$fsys_logical][$fsys_logical_fsys]     =   "File System";
#   $FSYS_HEADER[$fsys_logical][$fsys_logical_size]     =   "Size (KB)";
#   $FSYS_HEADER[$fsys_logical][$fsys_logical_mountpt]  =   "Mount Point";
#   $FSYS_HEADER[$fsys_misc][$fsys_misc_name]   =   "Name";
#   $FSYS_HEADER[$fsys_misc][$fsys_misc_num_hd] =   "Hard Drive(s)";
#   $FSYS_HEADER[$fsys_misc][$fsys_misc_num_cd] =   "CD-ROM(s)";
#   $FSYS_HEADER[$fsys_misc][$fsys_misc_num_fd] =   "Floppy Drive(s)";
#   $FSYS_HEADER[$fsys_misc][$fsys_misc_num_td] =   "Tape Device(s)";
#   $FSYS_HEADER[$fsys_misc][$fsys_misc_num_misc]   =   "Unkown Device(s)";
    $FSYS_HEADER_SIZE[$fsys_physical]   =   5;
    $FSYS_HEADER_SIZE[$fsys_logical]    =   3;
    # $FSYS_HEADER_SIZE[$fsys_misc]     =   5;

        # df command hangs occassionally, so may not want to block on its output
    printd( "Gathering logical disk info\n" );

    if ($sysname eq 'Linux') {
        my $hd_name = 0;
        my $hd_name_len = 0;
        my $scsicount = 0;
        my $lx = `cat /proc/partitions | tail +3l | awk '{print \$4}'`;
        @possible_disks = split/\s/, $lx;       
        
        # rely on partition names being additional chars concatenated to the hard disk name.
        # also rely on /proc/partitions being sorted so that partitions always follow the parent
        #  hard drive.
        for($i = 0, $num_physical_disk = 0; $i <= $#possible_disks; $i++){ # fill $actual_disks by filtering from the /proc/partitions file entries
            if ( (! $hd_name) || (length($possible_disks[$i]) <= $hd_name_len) || 
                 (substr($possible_disks[$i],0,$hd_name_len) ne $hd_name) ) {   #test if this is a physical disk
                $hd_name = $possible_disks[$i];
                $hd_name_len = length( $hd_name );
                if($possible_disks[$i] =~ /^hd/){
                    if(GetUtilityValue("cat /proc/ide/$possible_disks[$i]/driver", 1, 1) ne "ide-cdrom"){ 
                        # what is this for?  do cdrom drives show up in /proc/scsi/scsi? why would an ide device affect the contents of /proc/scsi/scsi
                        # It seems to suggest that if a system has an ide drive(hd*), then an entry will be in /proc/scsi/scsi which should be skipped later when extracting the disk properties of scsi disks
                        # Doesn't seem to be caussing problems, so I will leave it in.
                        $scsicount = $scsicount + 1;
                        $actual_disks[$num_physical_disk++] = $possible_disks[$i];
                    }
                }else{
                    $actual_disks[$num_physical_disk++] = $possible_disks[$i];
                }
            }
        }

        for($i = 0; $i < $num_physical_disk; $i++) {
            $FSYS[$fsys_physical][$i][$fsys_physical_name] = $actual_disks[$i];
            if($actual_disks[$i] =~ /sd/) {
                my @filetext = split("\n",`cat /proc/scsi/scsi`);
                
                if ($filetext[$scsicount*3+2] =~ /Vendor:\s+(.*)\s+Model:\s+(.*)\s+Rev:\s+(.*)\s*$/ ) { 
                    $FSYS[$fsys_physical][$i][$fsys_physical_model] = $2;
                }else{
                    # This field does not affect the operation of AM, so scsi will be set in case of problems
                    $FSYS[$fsys_physical][$i][$fsys_physical_model] = "scsi";
                }
                $scsicount = $scsicount + 1; # move on to the next entry
            }elsif ( $actual_disks[$i] =~ /ida/ ) {
                $FSYS[$fsys_physical][$i][$fsys_physical_model] = "raid";
            }elsif ( $actual_disks[$i] =~ /cciss/ ) {
                $FSYS[$fsys_physical][$i][$fsys_physical_model] = "Compaq Smart Array controller";
            }else {
                # 12/11 kfarh linux port -- /proc/ide/hda/model only has one column.  Instead get full contents.
                #$FSYS[$fsys_physical][$i][$fsys_physical_model] = GetUtilityValue("cat /proc/ide/$FSYS[$fsys_physical][$i][$fsys_physical_name]/model", 1, 2);
                $FSYS[$fsys_physical][$i][$fsys_physical_model] = `cat /proc/ide/$FSYS[$fsys_physical][$i][$fsys_physical_name]/model`;
                chomp ($FSYS[$fsys_physical][$i][$fsys_physical_model]);
            }
         	if ($uid == 0){
				if(`/sbin/fdisk -l /dev/$actual_disks[$i]` =~ /(\d+)\s+heads,\s+(\d+)\s+sectors.*,\s+(\d+)\s+cylinders/) {
	            	$FSYS[$fsys_physical][$i][$fsys_physical_hd] = $1;
		            $FSYS[$fsys_physical][$i][$fsys_physical_sec] = $2;
    		        $FSYS[$fsys_physical][$i][$fsys_physical_cyl] = $3;
	        	    $FSYS[$fsys_physical][$i][$fsys_physical_size] = $FSYS[$fsys_physical][$i][$fsys_physical_cyl] * $FSYS[$fsys_physical][$i][$fsys_physical_hd] * $FSYS[$fsys_physical][$i][$fsys_physical_sec] / 2;
	            }else{
                    $partial_disc = 1;
                    $partial_result .= "\n$mainsection: error in matching physical disk info from /sbin/fdisk -l /dev/$actual_disks[$i]";
	            }
            }else{ #sudo included
				if(`sudo /sbin/fdisk -l /dev/$actual_disks[$i]` =~ /(\d+)\s+heads,\s+(\d+)\s+sectors.*,\s+(\d+)\s+cylinders/) {
	            	$FSYS[$fsys_physical][$i][$fsys_physical_hd] = $1;
		            $FSYS[$fsys_physical][$i][$fsys_physical_sec] = $2;
    		        $FSYS[$fsys_physical][$i][$fsys_physical_cyl] = $3;
	        	    $FSYS[$fsys_physical][$i][$fsys_physical_size] = $FSYS[$fsys_physical][$i][$fsys_physical_cyl] * $FSYS[$fsys_physical][$i][$fsys_physical_hd] * $FSYS[$fsys_physical][$i][$fsys_physical_sec] / 2;
	            }else{
                    $partial_disc = 1;
                    $partial_result .= "\n$mainsection: error in matching physical disk info from sudo /sbin/fdisk -l /dev/$actual_disks[$i]";
	            }
            }
        }

# ignore stuff with ":/" since they are nfs.  keep anything that has a dev name that starts with "/"
#[eleung@linux15:~ 14:49> df -T
#Filesystem    Type   1K-blocks      Used Available Use% Mounted on
#/dev/hda8     ext2     6332928   2742968   3268260  46% /
#none         tmpfs      516540         0    516540   0% /dev/shm
#/dev/hda10    ext2     6301256     90872   5890292   2% /agt
#shmfs          shm      516540         0    516540   0% /dev/shm
#10.26.2.3:/code
#               nfs    69827099  53763869  15364960  78% /code
#/file_sys     ext2      495844         2    470242   1% /usr/netiq
#sun220a:/export/home/dubinski
#               nfs    69697659  47521967  21478716  69% /home/dubinski

        my @dfOutput = split(/\n/,`df -T | awk 'NF < 2 { printf \$0; next } { print }' `);
        $i = 0;
        $j = 0;
        my $line;
        foreach $line (@dfOutput){
            printd "line from df -T is: [$line]\n";
            if ( $line =~ /^(\/\S+)\s+(\S+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)%\s+(\/\S*)\s*$/ ) {
                printd "valid disk was found $7 ($1)\n";
                $FSYS[$fsys_logical][$i][$j][$fsys_logical_name] = $1;
                $FSYS[$fsys_logical][$i][$j][$fsys_logical_mountpt] = $7;
                $FSYS[$fsys_logical][$i][$j][$fsys_logical_fsys] = $2;
                $FSYS[$fsys_logical][$i][$j][$fsys_logical_size] = $3;
                $j++;
            } else {
                printd "not a line from df -T we want: $line\n";
            }
        }
        $num_logical_disk[$i] = $j;

    }

# write out the data collected to the XML
    $xml_doc .= "      <LINUX_FILESYSTEMFOLDER INST_NAME=\"FileSystem\">\n";
    $xml_doc .= "        <LINUX_PHYSICALDISKFOLDER INST_NAME=\"PhysicalDisk\">\n";
    for ($i = 0; $i < $num_physical_disk; $i++) {
        checkNA($FSYS[$fsys_physical][$i][$fsys_physical_name], "Physical Filesystem $i name");
        $xml_doc .= "          <LINUX_PHYSICALDISKOBJ INST_NAME=\"$FSYS[$fsys_physical][$i][$fsys_physical_name]\"";
        for ($j = 1; $j <= $FSYS_HEADER_SIZE[$fsys_physical]; $j++) {
            checkNA($FSYS[$fsys_physical][$i][$j], "Physical Filesystem $i, detail $j");
            $xml_doc .= " DETAIL$j=\"$FSYS[$fsys_physical][$i][$j]\"";
        }
        $xml_doc .= "/>\n";
    }
    $xml_doc .= "        </LINUX_PHYSICALDISKFOLDER>\n";
    
	if ($sysname ne 'HP-UX' && $sysname ne 'AIX') {
	for ($i = 0; $i < $num_physical_disk; $i++) {
	    for ($j = 0; $j < $num_logical_disk[$i]; $j++) {
		# 12/11 kfarh linux port -- do not report invalid unmounted partitions
		if (!($FSYS[$fsys_logical][$i][$j][$fsys_logical_mountpt] eq "INVALID")) {
			checkNA($FSYS[$fsys_logical][$i][$j][$fsys_logical_name], 
				"Logical Filesystem $j (Physical Filesystem $i) name");
			$logical_disk_hash{ $FSYS[$fsys_logical][$i][$j][$fsys_logical_mountpt] } = 
					[ $FSYS[$fsys_logical][$i][$j][$fsys_logical_mountpt], 
					  $FSYS[$fsys_logical][$i][$j][$fsys_logical_fsys],
					  $FSYS[$fsys_logical][$i][$j][$fsys_logical_size],
					  $FSYS[$fsys_logical][$i][$j][$fsys_logical_name] ];
                }
            }
        }
    }
	
            # 2/4/2003 sac -- leaving the 2D array of
            #   [physical][logical] alone until the end.  Correct structure 
            #   would not have the logical disk as a child of the physical
            #   since it's a many-to-many relationship.  My implementation is inefficient.
            #   2/25/03 sac -- made HPUX more efficient for large disk installations...
    $xml_doc .= "        <LINUX_LOGICALDISKFOLDER INST_NAME=\"LogicalDisk\">\n";


            # extract the keys (logical disk names) from the hash
            #   table and sort them to create entries in the xml doc. 
    my @logical_disk_names = sort keys %logical_disk_hash;
    for ( $j = 0; $j <= $#logical_disk_names; $j++ ) {
        $xml_doc .= "          <LINUX_LOGICALDISKOBJ INST_NAME=\"$logical_disk_names[$j]\"";
        for ($k = 1; $k <= $FSYS_HEADER_SIZE[$fsys_logical]; $k++) {
            checkNA($logical_disk_hash{$logical_disk_names[$j]}[$k], 
                    "Logical Filesystem $logical_disk_names[$j], detail $k");
            $xml_doc .= " DETAIL$k=\"$logical_disk_hash{$logical_disk_names[$j]}[$k]\"";
        }
        $xml_doc .= "/>\n";
    }
    $xml_doc .= "        </LINUX_LOGICALDISKFOLDER>\n";
    $xml_doc .= "      </LINUX_FILESYSTEMFOLDER>\n";

    %logical_disk_hash=();  # unemptied hashes cause memory leak?
}




##################
# Discover Network


sub disc_network {


    my $net_interface       =   0;
    my $net_interface_name      =   0;
    my $net_interface_type      =   1;
    my $net_interface_ip        =   2;
    my $net_interface_submask       =   3;
    # my $net_interface_mac     =   4;
    my (@NET_HEADER, $num_interface, $i, @NET, $j, $k, @NET_HEADER_SIZE);

    # set diagnostic information
    $mainsection = "discover_network";

#   $NET_HEADER[$net_interface][$net_interface_name]    =   "Name";
#   $NET_HEADER[$net_interface][$net_interface_type]    =   "Type";
#   $NET_HEADER[$net_interface][$net_interface_ip]      =   "IP Address";
#   $NET_HEADER[$net_interface][$net_interface_submask] =   "Subnet Mask";
    # $NET_HEADER[$net_interface][$net_interface_mac]   =   "MAC Address";


    $NET_HEADER_SIZE[$net_interface]    =   3;


   if ($sysname eq 'Linux') {
        $num_interface = `/sbin/ifconfig | grep 'Link encap' | wc -l`;


        for ($i = 0; $i < $num_interface; $i++) {
            $NET[$net_interface][$i][$net_interface_name] = GetUtilityValue("/sbin/ifconfig | grep 'Link encap'", $i + 1, 1);
            $NET[$net_interface][$i][$net_interface_type] = GetUtilityValue("/sbin/ifconfig | grep 'Link encap'", $i + 1, 3);
            if ($NET[$net_interface][$i][$net_interface_type] eq "encap:Ethernet") {
                $NET[$net_interface][$i][$net_interface_type] = "Ethernet";
            } elsif ($NET[$net_interface][$i][$net_interface_type] eq "encap:Local") {
                $NET[$net_interface][$i][$net_interface_type] = "Loopback";
            } else {
                $NET[$net_interface][$i][$net_interface_type] = "Unknown";
            }
            $NET[$net_interface][$i][$net_interface_ip] = GetUtilityValue("/sbin/ifconfig | grep 'inet '", $i + 1, 2);
            $NET[$net_interface][$i][$net_interface_ip] =~ s/addr://;
            $NET[$net_interface][$i][$net_interface_submask] = GetUtilityValue("/sbin/ifconfig | grep 'inet '", $i + 1, 4, 1);
            if ($NET[$net_interface][$i][$net_interface_submask] eq "") {
                $NET[$net_interface][$i][$net_interface_submask] = GetUtilityValue("/sbin/ifconfig | grep 'inet '", $i + 1, 3);
            }
            $NET[$net_interface][$i][$net_interface_submask] =~ s/Mask://;
        }
    } 


    $xml_doc .= "      <LINUX_NETWORKFOLDER INST_NAME=\"Network\">\n";
    $xml_doc .= "        <LINUX_INTERFACEFOLDER INST_NAME=\"Interface\">\n";
    for ($i = 0; $i < $num_interface; $i++) {
        checkNA($NET[$net_interface][$i][$net_interface_name], "Network Interface $i name");
        $xml_doc .= "          <LINUX_INTERFACEOBJ INST_NAME=\"$NET[$net_interface][$i][$net_interface_name]\"";
        for ($j = 1; $j <= $NET_HEADER_SIZE[$net_interface]; $j++) {
            checkNA($NET[$net_interface][$i][$j], "Network Interface $i, detail $j");
            $xml_doc .= " DETAIL$j=\"$NET[$net_interface][$i][$j]\"";
        }
        $xml_doc .= "/>\n";
    }


    $xml_doc .= "        </LINUX_INTERFACEFOLDER>\n";
    $xml_doc .= "      </LINUX_NETWORKFOLDER>\n";


}





# this needs to be rewritten to use native perl, not command line utilities
# first row and column is 1, not 0
sub GetUtilityValue
{
    my($command, $row, $col, $no_errors) = @_;
    my $retval;

    if ($col eq "") {
        $retval = `$command | head -n $row | tail -1l`;
    }
    else {
        $retval = `$command | head -n $row | tail -1l | awk '{print \$$col}'`;
    }
    chomp($retval);

    if (($retval eq "") && ($no_errors == 0)) {
        $partial_disc = 1;
        $partial_result .= "\n$mainsection: GetUtilityValue received missing or unexpected output from command \'$command\'"; 
    }

    return $retval;
}




###############################################################################
#  returns the domain of the host specified as the argument.
###############################################################################
sub GetDomainName
{
    my $hostname = $_[0];
    my $line;
    my $domainname = "N/A";

    if ( $hostname =~ /\.(\S+)/ ) {
        $domainname = $1;
        printd( "Found domainname [$domainname] in host name: [$hostname]\n" );
    }
    else {
        $line =`nslookup $hostname | grep $hostname`;
        printd( "nslookup output: [$line]\n" );
        if ( $line ) {
            if ( $line =~ /${hostname}\.(\S+)/ ) {
                $domainname = $1;
                printd( "Found domainname [$domainname] from nslookup\n" );
            }
        }
        else {
            printd( "Couldn't find domain for host [$hostname] in nslookup output [$line]\n" );
        }
    }
    return $domainname;
}



# replaces null results with N/A
# returns 0 normally, 1 on N/A
sub checkNA
{
    # ensures that we don't return any null results -- we'll return "N/A" instead and set partial discovery
    for my $item ($_[0]) {
        if ($item eq "") {
            $partial_disc = 1;
            $item = "N/A";
            if ($_[1]) 
            {
                $partial_result .= "\n$mainsection: Could not discover ";
                $partial_result .= $_[1];
            }
        }
    }
}

