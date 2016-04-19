//Original Date 4/30/2001

#define SD_PBUT_CONTINUE2               3
#define IDC_OPT                         101
#define IDC_DESCRIPT                    1005
#define IDC_PWD                         65535
#define IDC_PASSWORD                    1012
#define IDC_NT_AUTH                     1013

#define IDC_QUESTION                    9345

// for retry dlg box
#define IDD_RETRY                       102
#define ID_MSG                          1000
#define IDC_RETRYABORT                  1014
#define ID_RETRY2                       1015
#define ID_ABORT2                       1016

#define DLG_LISTBOXONLY_ID				23008
#define	DLG_LISTBOXONLY_STR				"CustQDBListBoxDlg"
#define	RES_LISTBOX						401
#define	RES_PBUT_CANCEL					9
#define	RES_PBUT_NEXT					1
#define	RES_PBUT_BACK					12

	typedef CustomDialogData
		begin
			STRING	szDialogName[150];		//holds Dialog name for Silent install
			NUMBER	nDialogNumber;					//holds a counter which increments each
													//time dialog is called.
			STRING	szTitle[150];			//holds Screen Title
			STRING	szMsg[150];				//holds Screen SubTitle
	end;

	CustomDialogData StructCustomDialogData;
	CustomDialogData POINTER pStructCustomDialogData;
	
prototype DLGGetSaPwd(STRING, STRING, BYREF STRING);

//Added due to TT ENG123231 
prototype custom_SdShowListBoxDialog( CustomDialogData POINTER, LIST );	
