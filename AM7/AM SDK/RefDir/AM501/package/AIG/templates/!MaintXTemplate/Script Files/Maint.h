////////////////////////////////////////////////////////////////////////////////
//  File Name:  hotfix.h
//
//  Description:  This file is for hotfix
//
//  James Tu, 1999-09-30
//
////////////////////////////////////////////////////////////////////////////////

// HotFix's #define

	#define HOTFIX_LOG_FILE		"Maint.err"	// Only errors
	#define MAINT_OUT_FILE		"Maint.log"	// any log message
    #define NQINSTALL_DLL		"nqinst.dll"
    #define REGISTRY_ROOTKEY	HKEY_LOCAL_MACHINE
    #define REG_NQ_ROOT			"SOFTWARE\\NetIQ\\AppManager"
    #define REG_NQ4_KEY			"SOFTWARE\\NetIQ\\AppManager\\4.0"
    #define REG_NQ4_WEB_KEY		"SOFTWARE\\NetIQ\\AppManager\\4.0\\Web"
    #define REG_NQCMN_KEY		"SOFTWARE\\NetIQ\\Common"
    #define REG_RDB_KEY			"SOFTWARE\\NetIQ\\AnalysisCenter\\ReportDB"
    #define ISQL 				"osql.exe"
    #define	KSCHECKOUT			0
    #define	KSCHECKIN			1
    #define	XMLCHECKOUT			2	
    #define	XMLCHECKIN			3
    #define	SQL					4
	#define KSGCHECKOUT			5
	#define KSGCHECKIN			6

	#define	PREINST				1
	#define	POSTINST			2	
	#define	TRUEPREINST			3
	
 	#define CPU_INTEL	0;
	#define CPU_ALPHA	1;

	#define DLG_BITMAP_FILE		"side.bmp"
    #define READ_INFO			"setup.txt"

    #define REGISTRY_CLUSTERKEY	"CLUSTER\\NODES"
	#define INSTALLPATH_NAME	"InstallPath"


	#define SERVICE_CCM		"NetIQccm"
	#define SERVICE_MC		"NetIQmc"
	#define SERVICE_MS		"NetIQms"
	#define STOP			1
	#define START			2
	
	#define MSG1_FINISHDLG	"Setup completed"
	#define MSG2_FINISHDLG	""
	#define TITLE_FINISHDLG	"AppManager Maintenance Completed"

	#define ZERO_VERSION	"0"
	#define SKIP_VERSION	"-1"
	

/// HotFix's global variables

	STRING	gsvInstallPath;
	STRING  gsvFrameWorkInstalledPath;
	STRING  gsvRegAsmExeInstalledPath;
	STRING	gsvWebInstallPath;
	STRING  gsvClusterDLL;
	STRING	gszMCVersion;
	STRING	gszUIVersion;
	STRING	gszMSVersion;
	STRING	gszWebVersion;
	STRING  gszQDBRepositoryVersion;
	STRING	gsvCommonPath;
	STRING	gszSQLVersion;
	STRING	gszSQLMode;
	STRING	gszRepositoryDatabaseName;
	STRING	gszRepositorySaPassword;
	STRING  gszRepositoryServerName;
	STRING	gsvSQLPath;
	STRING 	gsvISqlPath;
	STRING	gszDominoPath;
	STRING	gszMSClusterPath;	
	STRING	gszMCClusterPath;
	STRING	gszKSClusterPath;
	STRING  gszInstName;
	STRING	gszClusterName[256];
	BOOL	gbIsCluster;
	BOOL	gbIsMSCluster;
	STRING	gszFileName;
	LIST	gListServiceGroup;
	LIST 	glistFixComp;
	STRING	gszISComp;
	STRING	gszQDBServiceName;
	NUMBER	gnApplyQDBFix;
	NUMBER	gnApplyRDBFix;
	NUMBER	gnNewCompFlag;
	STRING	gsvHostName;
	LIST	glistFileName;
	LIST	glistSummary;
	LIST 	gListFixComp;
	LIST	gListFixPath;
	LIST	gListNewComp;
	LIST 	glistPostInstSummary;
	NUMBER  nInx;
	BOOL 	gbQDBInfoFlag;
	BOOL	gbRDBInfoFlag;
	NUMBER	gnCPUType;
	STRING	gszRDB;
	STRING	gszRDBServer;
	STRING  gszCube;	
	BOOL	gbQDBFlag;
	BOOL	gbInstAllComp;
	LIST 	gListSummaryNewComp;
	LIST	gListFixNewComp;
	BOOL 	bQDBFlag, bMCFlag, bUIFlag, bMSFlag, bWebFlag;
	BOOL	gbOSXPDotNet;
	/*
	NUMBER gnFilesCount
	
	NUMBER	gnMultiVersion;	
	BOOL	gbRightSQLVersion;
	BOOL	gbIsNode2;
	
	STRING	gszVersionL;
	STRING	gszVersionU;	
	STRING	gszVerNameL;
	STRING	gszVerNameU;		
	STRING  gszInstalledVersion;
	STRING	gszCompVersion;
	STRING  gszComponent;
	BOOL	gbV30GQDB;
	BOOL	gbV34QDB;	
	NUMBER	gnHotFixGrp;
	
	//STRING  gszServiceName;
	STRING	gszInstallCompName;
	NUMBER  gnInstalledCmp;
	
	NUMBER	gnRegistryGroup;
	NUMBER  gnServiceGroup;
	NUMBER  gnMOCOMObj;	
	STRING	gszMOCOMFile;
	NUMBER	gnVersionCheck;
	NUMBER	gnReboot;

	STRING  gszCompName;
	STRING  gszFGName;
	STRING	gszGrpKey;
	STRING	gszRegistrySet;
	STRING	gsvStrPath, gsvStrEbsName;
	
	LIST	glstComponent;
	LIST	glstMO;
	BOOL	gbAppMgrMachine;
	*/
	
// 	Function Declaration
	prototype IsAM4Installed();
	prototype InitMaintParam();
	prototype GetDominoPath();
	prototype isRegCompInstalled(STRING, STRING);
	prototype GetQDBName();
	prototype AddQDBNametoList(LIST, STRING, BYREF LIST, BYREF STRING );  //Added last para due to TT ENG123231
	prototype AddtoList(LIST, BYREF LIST);
	prototype GetSQLPath();
	prototype GetRDBInfo();
		
	prototype ManageService(NUMBER,LIST);
	prototype RegisterCOMObj(STRING, STRING);
	prototype KillExe();
	prototype LogThisFix();
	
	prototype NQRepositoryParameters();
	
	prototype SetServiceGroup();
	prototype CleanLists();
	prototype PickCompByVersion(NUMBER);	
	prototype ConfigRepository();
	prototype ConvertFileName(STRING);
	prototype ConvertCompName(STRING);
	prototype UpdateRegistry();
		
	// for cluster
	prototype GetClusterMSPath();
	prototype GetClusterMCPath();
	prototype GetClusterKSPath();
	prototype GetClusterSQLPath();
	prototype CompareAndMove();//STRING, STRING, STRING );
	prototype MoveDataToSharedDir();
	prototype GetFileName(STRING);	
	prototype FindMSOwner();
	prototype UpdateRemoteRegistry(STRING, STRING, STRING, NUMBER, NUMBER);
	prototype UpdateClusterNodeRegistry(STRING, STRING);
	prototype GetClusterNodeNames();
	
	//prototype CleanSpecialRegKey();
	prototype CleenupLists();
	prototype PromptNewCompForInstall();		
	prototype isFixApplicable(NUMBER, STRING);
	prototype InstallComponents();
	prototype BackupComponents();
	prototype ChkFileType(STRING);
	prototype ApplyQDBRDB(STRING);
	prototype RunSQL(STRING, STRING);
	prototype Checkinout(STRING, STRING, NUMBER);
	prototype ClearBackupDir(STRING);
	prototype GetFileNameEx(BYREF STRING, BYREF STRING);
	prototype SetTargetPath(BYREF STRING, STRING);
	//prototype GetFileList(STRING, BYREF LIST);
	prototype CallPrePostInst(STRING, NUMBER);
	prototype PredefinedPreInstall();
	prototype SortByFileType (BYREF LIST, STRING);
	prototype GetFileVersion(STRING, STRING, BYREF STRING);
	prototype IsNewCompInstalled(STRING);
	prototype Add30DaysLic();
	prototype IsOSXPDotNet();
	prototype getSetFrameWorkInstalledPath( BYREF STRING );
	prototype findSetValidNetFrameWorkPath( BYREF STRING );
	prototype findSetValidRegAsmExeInstalledPath( BYREF STRING, BYREF STRING );

	prototype isKSCustExe();
	prototype CallKSCustom(STRING);
	prototype MsgAMNotMeetMinVersion (BYREF STRING, STRING, STRING, STRING);
	prototype ConvertDollarToBackSlash (BYREF STRING);

