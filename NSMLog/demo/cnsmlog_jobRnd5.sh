#!/bin/bash

datenow=$(date +"[%m/%d/%Y %H:%M:%S]")
echo "$datenow      <Event was scheduled based on job definition.>" >> /opt/CA/WorkloadAutomationAE/autouser.BU3/out/event_demon.BU3

