#!/bin/bash

datenow=$(date +"[%m/%d/%Y %H:%M:%S]")
echo "$datenow      CAUAJM_I_40245 EVENT: ALARM            ALARM: JOBFAILURE       JOB: dyooxx_test001  MACHINE: bujs3tm         EXITCODE:  127" >> /opt/CA/WorkloadAutomationAE/autouser.BU3/out/event_demon.BU3

