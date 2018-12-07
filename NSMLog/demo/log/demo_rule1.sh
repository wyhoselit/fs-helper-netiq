#!/bin/bash

datenow=$(date +"[%m/%d/%Y %H:%M:%S]")
echo "$datenow      CAUAJM_I_40245 EVENT: STARTJOB         JOB: Cdywsea_test001"  >> event_demon.BU3
echo "$datenow      CAUAJM_I_40245 EVENT: STARTJOB         JOB: Cdywsea_test002"  >> event_demon.BU3
echo "$datenow      CAUAJM_I_40245 EVENT: STARTJOB         JOB: Cdywseb_test001"  >> event_demon.BU3
echo "$datenow      CAUAJM_I_40245 EVENT: STARTJOB         JOB: Cdywseb_test002"  >> event_demon.BU3
echo "$datenow      CAUAJM_I_40245 EVENT: STARTJOB         JOB: Cdywsec_test001"  >> event_demon.BU3
echo "$datenow      CAUAJM_I_40245 EVENT: STARTJOB         JOB: Cdywsec_test002"  >> event_demon.BU3



echo "$datenow      CAUAJM_I_40245 EVENT: CHANGE_STATUS    STATUS: STARTING        JOB: Cdywsea_test001     MACHINE: WDSDBPD1" >> event_demon.BU3
echo "$datenow      CAUAJM_I_40245 EVENT: CHANGE_STATUS    STATUS: STARTING        JOB: Cdywsea_test002     MACHINE: WDSDBPD1" >> event_demon.BU3
echo "$datenow      CAUAJM_I_40245 EVENT: CHANGE_STATUS    STATUS: STARTING        JOB: Cdywseb_test001     MACHINE: WDSDBPD1" >> event_demon.BU3
echo "$datenow      CAUAJM_I_40245 EVENT: CHANGE_STATUS    STATUS: STARTING        JOB: Cdywseb_test002     MACHINE: WDSDBPD1" >> event_demon.BU3
echo "$datenow      CAUAJM_I_40245 EVENT: CHANGE_STATUS    STATUS: STARTING        JOB: Cdywsec_test001     MACHINE: WDSDBPD1" >> event_demon.BU3
echo "$datenow      CAUAJM_I_40245 EVENT: CHANGE_STATUS    STATUS: STARTING        JOB: Cdywsec_test002     MACHINE: WDSDBPD1" >> event_demon.BU3

echo "$datenow      CAUAJM_I_40245 Job has been in the STARTING state more than 120 seconds" >> event_demon.BU3


echo "$datenow      CAUAJM_I_10082 [WDSDBPD1 connected for Cdywsnw0101 1488.6909067.1]" >> event_demon.BU3
sleep 5
datenow=$(date +"[%m/%d/%Y %H:%M:%S]")

echo "$datenow      CAUAJM_I_40245 EVENT: ALARM            ALARM: JOBFAILURE      JOB: Cdywsea_test001  MACHINE: WDSDBPD1" >> event_demon.BU3
echo "$datenow      CAUAJM_I_40245 EVENT: ALARM            ALARM: JOBFAILURE      JOB: Cdywsea_test002  MACHINE: WDSDBPD1" >> event_demon.BU3
echo "$datenow      CAUAJM_I_40245 EVENT: ALARM            ALARM: JOBFAILURE      JOB: Cdywseb_test001  MACHINE: WDSDBPD1" >> event_demon.BU3
echo "$datenow      CAUAJM_I_40245 EVENT: ALARM            ALARM: JOBFAILURE      JOB: Cdywseb_test002  MACHINE: WDSDBPD1" >> event_demon.BU3
echo "$datenow      CAUAJM_I_40245 EVENT: ALARM            ALARM: JOBFAILURE      JOB: Cdywsec_test001  MACHINE: WDSDBPD1         EXITCODE:  127" >> event_demon.BU3
echo "$datenow      CAUAJM_I_40245 EVENT: ALARM            ALARM: JOBFAILURE      JOB: Cdywsec_test002  MACHINE: WDSDBPD1         EXITCODE:  127" >> event_demon.BU3


echo "$datenow      CAUAJM_I_40245 EVENT: CHANGE_STATUS    STATUS: STARTING        JOB: Cdywsea_test001     MACHINE: WDSDBPD2" >> event_demon.BU3
echo "$datenow      CAUAJM_I_40245 EVENT: CHANGE_STATUS    STATUS: STARTING        JOB: Cdywsea_test002     MACHINE: WDSDBPD2" >> event_demon.BU3
echo "$datenow      CAUAJM_I_40245 EVENT: CHANGE_STATUS    STATUS: STARTING        JOB: Cdywseb_test001     MACHINE: WDSDBPD2" >> event_demon.BU3
echo "$datenow      CAUAJM_I_40245 EVENT: CHANGE_STATUS    STATUS: STARTING        JOB: Cdywseb_test002     MACHINE: WDSDBPD2" >> event_demon.BU3
echo "$datenow      CAUAJM_I_40245 EVENT: CHANGE_STATUS    STATUS: STARTING        JOB: Cdywsec_test001     MACHINE: WDSDBPD2" >> event_demon.BU3
echo "$datenow      CAUAJM_I_40245 EVENT: CHANGE_STATUS    STATUS: STARTING        JOB: Cdywsec_test002     MACHINE: WDSDBPD2" >> event_demon.BU3
echo "$datenow      CAUAJM_I_10082 [WDSDBPD2 connected for Cdywsnw0101 1488.6909067.1]" >> event_demon.BU3
echo "$datenow      CAUAJM_I_40245 EVENT: ALARM            ALARM: JOBFAILURE      JOB: Cdywsea_test001  MACHINE: WDSDBPD2" >> event_demon.BU3
echo "$datenow      CAUAJM_I_40245 EVENT: ALARM            ALARM: JOBFAILURE      JOB: Cdywsea_test002  MACHINE: WDSDBPD2" >> event_demon.BU3
echo "$datenow      CAUAJM_I_40245 EVENT: ALARM            ALARM: JOBFAILURE      JOB: Cdywseb_test001  MACHINE: WDSDBPD2" >> event_demon.BU3
echo "$datenow      CAUAJM_I_40245 EVENT: ALARM            ALARM: JOBFAILURE      JOB: Cdywseb_test002  MACHINE: WDSDBPD2" >> event_demon.BU3
echo "$datenow      CAUAJM_I_40245 EVENT: ALARM            ALARM: JOBFAILURE      JOB: Cdywsec_test001  MACHINE: WDSDBPD2         EXITCODE:  127" >> event_demon.BU3
echo "$datenow      CAUAJM_I_40245 EVENT: ALARM            ALARM: JOBFAILURE      JOB: Cdywsec_test002  MACHINE: WDSDBPD2         EXITCODE:  127" >> event_demon.BU3

echo "$datenow      CAUAJM_I_00002 EVENT: ALARM            JOB: test         EXITCODE:  001" >> event_demon.BU3
sleep 5
datenow=$(date +"[%m/%d/%Y %H:%M:%S]")

echo "$datenow      CAUAJM_I_40245 Job has been in the ENDING state more than 120 seconds" >> event_demon.BU3

echo "$datenow      <Event was scheduled based on job definition.>" >> event_demon.BU3

