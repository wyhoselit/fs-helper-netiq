#!/bin/bash

datenow=$(date +"[%m/%d/%Y %H:%M:%S]")
echo "$datenow      CAUAJM_I_00001 EVENT: ALARM            ALARM: JOBFAILURE       JOB: dyooxx_test001  MACHINE: bujs3tm         EXITCODE:  000" >> /opt/CA/WorkloadAutomationAE/autouser.BU3/out/event_demon.BU3

echo "$datenow      CAUAJM_I_00002 EVENT: ALARM            JOB: test         EXITCODE:  001" >> /opt/CA/WorkloadAutomationAE/autouser.BU3/out/event_demon.BU3



