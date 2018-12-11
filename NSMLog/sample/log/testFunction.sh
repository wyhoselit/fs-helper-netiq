#!/bin/bash
touch event_demon.BU3
sleep 60
#,,,,,is not responding.  Taking offline.*,,
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            ALARM: JOBFAILURE       JOB: Cdywsec0022     MACHINE: WDSDBPD1 is not responding.  Taking offline. ajs;ldjf qweriou qwpeour 123p4oijh23opi4 " >> event_demon.BU3
sleep 20

#,,,,,EVENT: ALARM+\s+ALARM: CHASE*,,
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            ALARM: CHASE       JOB: Cdywsec0023     MACHINE: WDSDBPD2 " >> event_demon.BU3

sleep 20
#ALARM,JOBFAILURE,dyace_chase,setjs*,,,,
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            ALARM: JOBFAILURE       JOB: dyace_chase     MACHINE: setjs1 " >> event_demon.BU3
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            ALARM: JOBFAILURE       JOB: dyace_chase1     MACHINE: setjs2 " >> event_demon.BU3
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            ALARM: JOBFAILURE       JOB: dyace_chase2     MACHINE: setjs3 " >> event_demon.BU3
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            ALARM: JOBFAILURE       JOB: dyace_chase2     MACHINE: setj1 " >> event_demon.BU3
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            ALARM: JOBFAILURE       JOB: dyace_chase2     MACHINE: setj3 " >> event_demon.BU3


sleep 20
#ALARM,JOBFAILURE,\w{2}aeat*,3gautopr1,,,,
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            ALARM: JOBFAILURE       JOB: dyaeat_chase2     MACHINE: 3gautopr1 " >> event_demon.BU3
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            ALARM: JOBFAILURE       JOB: daaeat_chase2     MACHINE: 3gautopr1 " >> event_demon.BU3
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            ALARM: JOBFAILURE       JOB: dabaeat_chase2     MACHINE: 3gautopr1 " >> event_demon.BU3



sleep 20
#ALARM,JOBFAILURE,\w{2}aech*,3gautopr1,,,,
#ALARM,JOBFAILURE,\w{2}aeck*,3gautopr1,,,,
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            ALARM: JOBFAILURE       JOB: ddaech_chase2     MACHINE: 3gautopr1 " >> event_demon.BU3
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            ALARM: JOBFAILURE       JOB: daaech_chase2     MACHINE: 3gautopr1 " >> event_demon.BU3
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            ALARM: JOBFAILURE       JOB: ddaeck_chase2     MACHINE: 3gautopr1 " >> event_demon.BU3
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            ALARM: JOBFAILURE       JOB: daaeck_chase2     MACHINE: 3gautopr1 " >> event_demon.BU3
 
 
 
sleep 20
#,,,,,EVENT: CHANGE_STATUS+\s+STATUS: FAILURE*,,
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: CHANGE_STATUS            STATUS: FAILURE       JOB: daaeck_chase2     MACHINE: 3gautopr1 " >> event_demon.BU3


sleep 20
#,,,,,EVENT: CHANGE_STATUS+\s+STATUS: STARTING+\s+JOB: dymthk02001*,,
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: CHANGE_STATUS            STATUS: STARTING       JOB: dymthk02001     MACHINE: 3gautopr1 " >> event_demon.BU3
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: CHANGE_STATUS            STATUS: STARTING       JOB: dymthk0200     MACHINE: 3gautopr1 " >> event_demon.BU3
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: CHANGE_STATUS            STATUS: STARTING       JOB: dymthk0200911     MACHINE: 3gautopr1 " >> event_demon.BU3 
 

sleep 20
#,,dyace_chk01*,,,,,

echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            ALARM: JOBFAILURE       JOB: dyace_chk013     MACHINE: 3gautopr1 " >> event_demon.BU3
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            ALARM: JOBFAILURE       JOB: dyace_chk01     MACHINE: 3gautopr1 " >> event_demon.BU3
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            ALARM: JOBFAILURE       JOB: dyace_chk019     MACHINE: 3gautopr1 " >> event_demon.BU3

echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            STATUS: STARTING       JOB: dyace_chk013     MACHINE: 3gautopr1 " >> event_demon.BU3
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            STATUS: SUCCESS       JOB: dyace_chk01     MACHINE: 3gautopr1 " >> event_demon.BU3
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            ALARM: MAXRUNALARM       JOB: dyace_chk019     MACHINE: 3gautopr1 " >> event_demon.BU3
 
 
#ALARM,JOBFAILURE,\w{2}aech.*,3gautopr1,,,,
#ALARM,JOBFAILURE,\w{2}aeck.*,3gautopr1,,,,
#ALARM,JOBFAILURE,\w{2}ae.*,3gautopr1,,,,

echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            ALARM: JOBFAILURE       JOB: dyaechaabcd     MACHINE: 3gautopr1 " >> event_demon.BU3
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            ALARM: JOBFAILURE       JOB: dyaeckaabcd     MACHINE: 3gautopr1 " >> event_demon.BU3
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            ALARM: JOBFAILURE       JOB: dyaeabcd     MACHINE: 3gautopr1 " >> event_demon.BU3
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            ALARM: JOBFAILURE       JOB: dyaebbcd     MACHINE: 3gautopr1 " >> event_demon.BU3


 