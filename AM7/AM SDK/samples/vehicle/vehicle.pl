#!/usr/bin/perl

#-------------------------------------------------------------------------------
#
#  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
#
#-------------------------------------------------------------------------------

#-------------------------------------------------------------------------------
#
#  Global variables
#
#-------------------------------------------------------------------------------

our $vehicle_intervalInSeconds = 60;
our $vehicle_numberOfTires     = 4;
our $vehicle_bIncludeAC        = 1;

our $vehicle_distance = 0;
our $vehicle_fuel     = 1.0;
our $vehicle_acTemp   = 72;

our $vehicle_maxPassengers;

#-------------------------------------------------------------------------------
#
#  Constants for file names
#
#-------------------------------------------------------------------------------

our @filename = (
    "Vehicle/Passenger/P",
    "Vehicle/Passenger/Driver.txt",
    "Vehicle/Engine/RPM.txt",
    "Vehicle/Engine/Temperature.txt",
    "Vehicle/AC/Setting.txt",
    "Vehicle/AC/Temperature.txt",
    "Vehicle/Tires/T",
    "Vehicle/Fuel.txt",
    "Vehicle/Speed.txt",
    "Vehicle/Odometer.txt",
    "Vehicle/Config.txt",
    "Vehicle/Engine/Config.txt",
    "Vehicle/Tires/Config.txt",
    "Vehicle/Activation.txt",
);

our $PASSENGER_FILE   = 0;
our $DRIVER_FILE      = 1;
our $ENGINE_RPM_FILE  = 2;
our $ENGINE_TEMP_FILE = 3;
our $AC_SETTING_FILE  = 4;
our $AC_TEMP_FILE     = 5;
our $TIRE_FILE        = 6;
our $FUEL_FILE        = 7;
our $SPEED_FILE       = 8;
our $ODOMETER_FILE    = 9;
our $VEHICLE_CONFIG   = 10;
our $ENGINE_CONFIG    = 11;
our $TIRE_CONFIG      = 12;
our $ACTIVATION_FILE  = 13;

#-------------------------------------------------------------------------------
#
#  Constants for driver names
#
#-------------------------------------------------------------------------------

our @driverNames = (
    "Fred",
    "Barney",
    "Speed Racer",
    "Dick Dastardly",
    "Penelope Pitstop",
);

our $numDrivers = $#driverNames + 1;

#-------------------------------------------------------------------------------
#
#  Constants for passenger names
#
#-------------------------------------------------------------------------------

our @passengerNames = (
    "Wilma",
    "Pebbles",
    "Dino",
    "Betty",
    "Bam Bam",
    "Mr. Slate",
    "Muttley",
    "Bugs Bunny",
    "Daffy Duck",
    "Yosemite Sam",
    "Foghorn Leghorn",
    "Pepe LePew",
    "Sylvester",
    "Tweety",
    "Roadrunner",
    "Wile E. Coyote",
    "Porky Pig",
    "Elmer Fudd",
    "Marvin the Martian",
    "Mr. Peabody",
    "Sherman",
    "Rocky the Flying Squirrel",
    "Bullwinkle J. Moose",
    "Yogi Bear",
    "Boo Boo",
    "Mr. Ranger Sir!",
    "Wally Gator",
    "Snagglepus",
    "Deputy Dog",
    "Muskie",
    "Vincent Van Gopher",
);

our $numPassengers = $#passengerNames + 1;

#-------------------------------------------------------------------------------
#
#  Constants for vehicle makes
#
#-------------------------------------------------------------------------------

our @vehicleMakes = (
    "Acme",
    "Generic",
    "Widget",
);

our $numMakes = $#vehicleMakes + 1;

#-------------------------------------------------------------------------------
#
#  Constants for model names
#
#-------------------------------------------------------------------------------

our @modelNames = (
    "Alpha",
    "Beta",
    "Gamma",
    "Delta",
    "Epsilon",
);

our $numModels = $#modelNames + 1;

#-------------------------------------------------------------------------------
#
#  Constants for tire brands 
#
#-------------------------------------------------------------------------------

our @tireBrands = (
    "Hare",
    "Rabbit",
    "Bunny",
    "Tortoise",
    "Turtle",
    "Terrapin",
);

our $numBrands = $#tireBrands + 1;

#-------------------------------------------------------------------------------
#
#  My_min
#
#  Returns the minimum of two values
#
#-------------------------------------------------------------------------------

sub My_min {
    my $a = $_[0];
    my $b = $_[1];

    if ($a <= $b) {
        return $a;
    }
    else {
        return $b;
    }
}

#-------------------------------------------------------------------------------
#
#  My_max
#
#  Returns the maximum of two values
#
#-------------------------------------------------------------------------------

sub My_max {
    my $a = $_[0];
    my $b = $_[1];

    if ($a >= $b) {
        return $a;
    }
    else {
        return $b;
    }
}

#-------------------------------------------------------------------------------
#
#  ProcessArguments
#
#  Processes arguments to the program.
#
#-------------------------------------------------------------------------------

sub ProcessArguments {
    my $argc = $#ARGV + 1;
      
    if ($argc >= 1) {
        $vehicle_intervalInSeconds = $ARGV[0];
    }

    if ($argc >= 2) {
        $vehicle_numberOfTires = $ARGV[1];
    }

    if ($argc >= 3) {
        $vehicle_bIncludeAC = $ARGV[2];
    }
}

#-------------------------------------------------------------------------------
#
#  RemovePassengerFiles
#
#-------------------------------------------------------------------------------

sub RemovePassengerFiles {
    my $passengerFileBase = $filename[$PASSENGER_FILE];

    my $passengerID = 0;

    my $numDeleted = 0;

    do {
        $passengerID++;
        my $passengerFile = "$passengerFileBase$passengerID.txt";
        $numDeleted = unlink($passengerFile);
    } while (1 == $numDeleted);
}

#-------------------------------------------------------------------------------
#
#  RemoveOldFiles
#
#  Removes any old files from the last time the program was run.
#
#-------------------------------------------------------------------------------

sub RemoveOldFiles {
    RemovePassengerFiles();

    unlink $filename[$DRIVER_FILE];
    unlink $filename[$ENGINE_RPM_FILE];
    unlink $filename[$ENGINE_TEMP_FILE];
    unlink $filename[$AC_SETTING_FILE];
    unlink $filename[$AC_TEMP_FILE];
    unlink $filename[$FUEL_FILE];
    unlink $filename[$SPEED_FILE];
    unlink $filename[$ODOMETER_FILE];
    unlink $filename[$VEHICLE_CONFIG];
    unlink $filename[$ENGINE_CONFIG];
    unlink $filename[$TIRE_CONFIG];

    my $tireFileBase = $filename[$TIRE_FILE];

    my $numDeleted = 0;
    my $tireID = 0;

    do {
        $tireID++;
        my $tireFile = "$tireFileBase$tireID.txt";
        $numDeleted = unlink($tireFile);
    } while (1 == $numDeleted);
}

#-------------------------------------------------------------------------------
#
#  InitializeConfig
#
#  Creates the Config.txt files for the vehicle, the engine, and the tires.
#
#-------------------------------------------------------------------------------

sub InitializeConfig {
    my $now = time();
    my @tmInfo = localtime($now);

    my $createDate = $now - (int(rand(4) + 1) * 365 * 24 * 60 * 60);

    my $year = 1900 + $tmInfo[5] - (int(rand(4) + 1));

    printf STDOUT "Creating config files\n";

    open(OUTPUT, ">$filename[$VEHICLE_CONFIG]");
    my $vehicle = $vehicleMakes[int(rand($numMakes))];
    my $model = $modelNames[int(rand($numModels))];

    printf STDOUT "Vehicle Config.txt:\n%s\n%s\n%u\n", $vehicle, $model, $year;
    printf OUTPUT "%s\n%s\n%u\n", $vehicle, $model, $year;
    close(OUTPUT);

    open(OUTPUT, ">$filename[$ENGINE_CONFIG]");
    my $numCylinders = 2 * (2 + int(rand(3)));
    my $horsePower = 100 + int(rand(350));

    printf STDOUT "Engine Config.txt:\n%u\n%u\n", $numCylinders, $horsePower;
    printf OUTPUT "%u\n%u\n", $numCylinders, $horsePower;
    close(OUTPUT);

    open(OUTPUT, ">$filename[$TIRE_CONFIG]");
    printf STDOUT "Tire Config.txt:\n%u\n", $vehicle_numberOfTires;
    printf OUTPUT "%u\n", $vehicle_numberOfTires;

    my $tireSize = 11 + int(rand(9));

    for (my $tireID = 1; $tireID <= $vehicle_numberOfTires; $tireID++) {
        my $installDate = $createDate + ((($now - $createDate) * int(rand(100))) / 100);
        my $brand = $tireBrands[int(rand($numBrands))];

        printf STDOUT "%u\n%s\n%u\n%s\n", 
            $tireID,
            $brand, 
            $tireSize,
            scalar localtime($installDate);

        printf OUTPUT "%u\n%s\n%u\n%s\n",
            $tireID,
            $brand, 
            $tireSize,
            scalar localtime($installDate);
    }

    close(OUTPUT);
}

#-------------------------------------------------------------------------------
#
#  Initialize
#
#-------------------------------------------------------------------------------

sub Initialize {
    srand(0);

    $vehicle_maxPassengers = 2 * $vehicle_numberOfTires;

    RemoveOldFiles();

    #---------------------------------------------------------------------------
    #
    #  Create directories in which the files will be created.
    #
    #---------------------------------------------------------------------------

    mkdir("Vehicle");
    mkdir("Vehicle/Tires");
    mkdir("Vehicle/AC");
    mkdir("Vehicle/Engine");
    mkdir("Vehicle/Passenger");

    InitializeConfig();

    if ($vehicle_bIncludeAC) {
        open(OUTPUT, ">$filename[$AC_SETTING_FILE]");
        printf STDOUT "AC Setting: %u\n", 0;
        printf OUTPUT "%u\n", 0;
        close(OUTPUT);
    }

    my $currentTime = scalar localtime;

    open(ACTIVATION, ">$filename[$ACTIVATION_FILE]");
    printf STDOUT "Activation time: %s\n", $currentTime;
    printf ACTIVATION "%s\n", $currentTime;
    close(ACTIVATION);
}

#-------------------------------------------------------------------------------
#
#  SimulateVehicle
#
#-------------------------------------------------------------------------------

sub SimulateVehicle {
    my $iteration = $_[0];

    my $speed = 0;
    my $rpm = 0;
    my $engineTemp = 72;

    if (open(INPUT, "<$filename[$FUEL_FILE]")) {
        $vehicle_fuel = <INPUT>;
        chomp($vehicle_fuel);
        close(INPUT);
    }

    if ($vehicle_fuel > 0.0) {
        $vehicle_fuel -=  0.10;

        $engineTemp = 72 + 10 * (My_min(15, $iteration));

        my $temp = $iteration % 8;

        if ($temp == 0) {
            $speed = 10;
            $rpm = 1000;
            $vehicle_distance += 3;
        }
        elsif (($temp == 1) || ($temp == 7)) {
            $speed = 20;
            $rpm = 1500;
            $vehicle_distance += 7;
        }
        elsif (($temp == 2) || ($temp == 6)) {
            $speed = 30;
            $rpm = 2000;
            $vehicle_distance += 13;
        }
        elsif (($temp == 3) || ($temp == 5)) {
            $speed = 40;
            $rpm = 2500;
            $vehicle_distance += 23;
        }
        else {
            $speed = 50;
            $rpm = 3000;
            $vehicle_distance += 37;
        }
    }

    open(OUTPUT, ">$filename[$FUEL_FILE]");
    printf STDOUT "Fuel: %g\n", $vehicle_fuel;
    printf OUTPUT "%g\n", $vehicle_fuel;
    close(OUTPUT);

    open(OUTPUT, ">$filename[$SPEED_FILE]");
    printf STDOUT "Speed: %u\n", $speed;
    printf OUTPUT "%u\n", $speed;
    close(OUTPUT);

    open(OUTPUT, ">$filename[$ODOMETER_FILE]");
    printf STDOUT "Odometer: %u\n", $vehicle_distance;
    printf OUTPUT "%u\n", $vehicle_distance;
    close(OUTPUT);

    open(OUTPUT, ">$filename[$ENGINE_RPM_FILE]");
    printf OUTPUT "%u\n", $rpm;
    close(OUTPUT);

    open(OUTPUT, ">$filename[$ENGINE_TEMP_FILE]");
    printf OUTPUT "%u\n", $engineTemp;
    close(OUTPUT);

    if ($vehicle_bIncludeAC) {
        my $acSetting = 0;

        open(INPUT, "<$filename[$AC_SETTING_FILE]");
        $acSetting = <INPUT>;
        chomp($acSetting);
        close(INPUT);

        $vehicle_acTemp = My_min(120,
            My_max(50, $vehicle_acTemp + 3 * (2 - $acSetting)));
        
        open(OUTPUT, ">$filename[$AC_TEMP_FILE]");
        printf OUTPUT "%u\n", $vehicle_acTemp;
        close(OUTPUT);
    }

    for (my $tireID = 1; $tireID <= $vehicle_numberOfTires; $tireID++) {
        my $fname = "$filename[$TIRE_FILE]$tireID.txt";
        open(OUTPUT, ">$fname");
        my $pressure = 30 + (2 - (int(rand(5))));

        if (int(rand(20)) == 5) {
            $pressure = 0;
        }

        printf OUTPUT "%u\n", $pressure;
        close(OUTPUT);
    }

    RemovePassengerFiles();

    my $driverID = int(rand($numDrivers));
    my $weight = (50 + rand(2950)) / 10.0;

    open(OUTPUT, ">$filename[$DRIVER_FILE]");
    printf OUTPUT "%s\n%g\n", $driverNames[$driverID], $weight;
    close(OUTPUT);

    if ($vehicle_maxPassengers > 0) {
        my $numPass = int(rand($vehicle_maxPassengers));
        my $nextPass = int(rand($numPassengers));

        for (my $passID = 0; $passID < $numPass; $passID++) {
            my $temp = 1 + $passID;
            my $fname = "$filename[$PASSENGER_FILE]$temp.txt";
            open(OUTPUT, ">$fname");
            my $passName = $passengerNames[$nextPass];

            $nextPass++;

            if ($nextPass >= $numPassengers) {
                $nextPass = 0;
            }

            if (($passID != 0) && (int(($passID / $numPassengers)) > 0)) {
                $passName = $passName . " - " . (1 + $passID / $numPassengers);
            }

            $weight = (50 + rand(2950)) / 10.0;

            printf OUTPUT "%s\n%g\n", $passName, $weight;
            close(OUTPUT);
        }
    }
}

#-------------------------------------------------------------------------------
#
#  Main
#
#-------------------------------------------------------------------------------

ProcessArguments(argc, argv);

Initialize();

my $iteration = 0;

while (1) {
    printf STDOUT "\nIteration %u\n", $iteration;
    SimulateVehicle($iteration);
    $iteration++;

    sleep($vehicle_intervalInSeconds);
}
