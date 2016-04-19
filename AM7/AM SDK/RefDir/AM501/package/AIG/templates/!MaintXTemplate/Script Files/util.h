//
//  util.h
//

//
//
//
#define NQUTIL_SERVICE_RETRY	10

#define MAX_WINSUB_MSGSTRING_LENGTH     255			//Used in _WinSubErrDLLFunc ( szDLLFuncName ) function
//
//
//
STRING gsvInstDllPath;
BOOL gbSilent;
NUMBER gnErrorFile;
BOOL gbErrorFile;
NUMBER gnOutFile;
BOOL gbOutFile;


//
//  interface to nqinst.dll
//
prototype NQUtilDllIsAdmin();
prototype NQUtilDllCall(STRING);
prototype NQDllCallConsole(STRING);
prototype NQUtilDllServiceUp(STRING);
prototype NQDllServiceExist(STRING);
prototype NQUtilDllStartService(STRING);
prototype NQUtilDllStopService(STRING);
prototype NQUtilDllGetFileVersion(BYREF STRING);
prototype NQUtilDllEncrypt(BYREF STRING);
prototype NQUtilDllDecrypt(BYREF STRING);
prototype NQChangePathToUnc(STRING,STRING, BYREF STRING);
//
prototype NQUtilInit();
prototype NQUtilSdShowMsg(STRING, NUMBER);
prototype NQUtilStopService(STRING);
prototype NQUtilStartService(STRING);
prototype NQUtilGetHostName(BYREF STRING);
prototype NQUtilMessage(STRING, NUMBER);
prototype NQUtilWarning(STRING);
prototype NQUtilError(STRING);
prototype NQUtilAbort(STRING);
prototype NQUtilParseCmdLine();
prototype NQUtilSilent();
prototype NQUtilLogInit();
prototype NQUtilLogWrite(STRING);
prototype NQUtilLogExit();
prototype NQUtilRegisterFileVersion (STRING, STRING);
prototype NQUtilLicenseAgreement(STRING);
prototype NQUtilDllIsProcessRunning (STRING);

prototype NQClusterDll_IS();
prototype NQOnlineClusterResourceA(STRING);

prototype nqcluster.nqSetClusterNameA(STRING);
prototype nqcluster.nqOnClusterA(BYREF BOOL,BYREF STRING);
prototype nqcluster.nqClusterEnumRes(BYREF NUMBER);
prototype nqcluster.nqClusterLogicalDiskA(NUMBER,BYREF STRING,BYREF STRING,BYREF STRING);
prototype nqcluster.nqClusterNewResGenericServiceA(STRING,STRING,STRING,STRING,STRING,STRING,STRING,STRING);
prototype nqcluster.nqOnlineClusterResourceA(STRING);
prototype nqcluster.nqOfflineClusterResourceA(STRING);
prototype nqcluster.nqResourceOnClusterExA(STRING);
prototype nqcluster.nqClusterEnumNodeA(BYREF NUMBER, BYREF STRING);
//prototype nqcluster.nqMSOnClusterEx();

prototype NQCompareVersion(STRING, STRING);

prototype _WinSubEnableControl   ( HWND, INT, INT );
prototype _WinSubFocusControl    ( HWND, INT );
prototype _WinSubFocusWindow     ( HWND );

prototype _WinSubIsWindow        ( HWND );
prototype _WinSubGetChildWindow  ( HWND, INT );
prototype _WinSubEnableWindow    ( HWND, INT );
prototype _WinSubErrDLLFunc    ( STRING );

prototype NQParseLongVersion (STRING, BYREF STRING);
prototype NQHandleLongVersion (BYREF STRING);
prototype NQGetFileVersion (STRING,STRING, BYREF STRING);
prototype NQVerGetFileVersion (STRING, BYREF STRING);



