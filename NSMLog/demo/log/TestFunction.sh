#!/bin/bash

#第三欄位 <JOB>:
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            ALARM: JOBFAILURE       JOB: Cdywsec0022     MACHINE: WDSDBPD1 " >> event_demon.BU3
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            ALARM: JOBFAILURE       JOB: Cdywsec0023     MACHINE: WDSDBPD2 " >> event_demon.BU3
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            ALARM: JOBFAILURE       JOB: Ddzwsec0023     MACHINE: WDSDBPD3 " >> event_demon.BU3
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            ALARM: JOBFAILURE       JOB: Cdykwsec0023     MACHINE: WDSDBPD2 " >> event_demon.BU3
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            ALARM: JOBFAILURE       JOB: Cdyywsec0023     MACHINE: WDSDBPD2" >> event_demon.BU3
 

#第五欄位 <CustomMachineName>
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            ALARM: JOBFAILURE       JOB: Cdywsec0022     MACHINE: WDSDBPD1 " >> event_demon.BU3
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_402466 EVENT: ALARM            ALARM: JOBFAILURE       JOB: Cdywsec0023     MACHINE: WDSDBPD2" >> event_demon.BU3
 

#使用於”應用2”類型，可過濾目標檔案中之所有事件，凡符合<FilterMessage>之事件
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_40245    EVENT: ALARM		ALARM: JOBFAILURE JOB: Cdywsec0022 MACHINE: WDSDBPD1 EXITCODE:  1 " >> event_demon.BU3
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_00151   Job has been in the STARTING state more than 120 seconds " >> event_demon.BU3
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_00151    Job has been in the ENDING state more than 120 seconds " >> event_demon.BU3




#過濾優先權(Filter Priority): NSM過濾清單檔案，每行為一種關鍵字組合設定
echo "[`date '+%m/%d/%Y %H:%M:%S'`]      CAUAJM_I_40245 EVENT: ALARM            ALARM: JOBFAILURE       JOB: Cdywsec0022     MACHINE: WDSDBPD1        EXITCODE:  1 " >> event_demon.BU3
#ALARM,JOBFAILURE,Cdy(wsec|wsnt|wsaa),WDSDBPD1,,,Server= %machine%; Message: %job% %alarm%,
#ALARM,JOBFAILURE,Cdy(wsec|wsnt|wsaa),WDSDBPD2,WDSSrv,,Server= %machine%; Message: %job% %alarm%,
#ALARM,JOBFAILURE,,,,,Server= %machine%; Message: %job% %alarm%,


#在NSM過濾清單FilterList.txt檔案中，當”單行”過濾設定若包含 應用一 及 應用二 過濾
echo "[`date '+%m/%d/%Y %H:%M:%S'`]       CAUAJM_I_40245 EVENT: ALARM            ALARM: JOBFAILURE       JOB: Cdywsec0022     MACHINE: WDSDBPD1        EXITCODE:  1 " >> event_demon.BU3;
echo "[`date '+%m/%d/%Y %H:%M:%S'`]       CAUAJM_I_40245 EVENT: ALARM            ALARM: JOBFAILURE       JOB: Cdywsec0022     MACHINE: WDSDBPD1   System Failure  Simple Critical    EXITCODE:  1 " >> event_demon.BU3
echo "[`date '+%m/%d/%Y %H:%M:%S'`]       CAUAJM_I_40245 EVENT: ALARM            ALARM: JOBFAILURE       JOB: Cdywsec0022     MACHINE: WDSDBPD1   System Failure  Simple Warning    EXITCODE:  1 " >> event_demon.BU3
#ALARM,JOBFAILURE,Cdy(wsec),,CustomName,Failure.*Critical, %machine% | job is ERROR.,%ALL%
