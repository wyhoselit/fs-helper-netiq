///////////////////////////////////////////////////////////
//
// 	 File Name: parsing.h
//
// Description: This header file provides all the function
// 				prototypes of parsing.rul as the interfaces
//				for any other *.rul file to use, all the 				
//				global variables' declarations, and global
//				data or data structure definition.
//
//	    Author: Philip Chao
//
//	   Version: 1.0
//
//		  Date: 5/8/01
//
///////////////////////////////////////////////////////////

// -- Pre-defined constants --
#define IS_LIST		  	1	// Element is a list header
#define ARE_ITEMS		2  // Elements are actual items themselves	

// -- Data storing list --
LIST glistComponentNameEng;
LIST glistComponentNameIS;
LIST glistIsNew;
LIST glistMSFlag;
LIST glistQDBFlag;
LIST glistRegAsmFlag;
LIST glistRDBFlag;
LIST glistRDBTarget;
LIST glistDominoFlag;
LIST glistKillEXEs;
LIST glistServices;
LIST glistRegistryVersionInfo;
LIST glistRegisterCOM;
LIST glistFileGroups;
//LIST glistOIDCheck;
//LIST glistRegistryCheck;
LIST glistPreCheck;
LIST glistPostCheck;

// -- Global variables --
STRING gszXMLVersion;
STRING gszListVersion;
STRING gszMaintVersion;
STRING gszMaintVersionLowerRange;
STRING gszMaintVersionHigherRange;
STRING gszQDBVersion;
STRING gszRDBVersion;
NUMBER gnComponentCount;
NUMBER gnThisComponent;
BOOL   gbRegAsm_Flag;

// -- Interfaces to parsing.rul --
prototype ParseXML(STRING, STRING, BOOL);
prototype ReadXMLVersion(STRING);
prototype ReadElementValue(STRING, STRING, BYREF LIST);
prototype ReadItemValue(NUMBER, STRING, STRING, BYREF LIST);
prototype GetElementValue(BYREF LIST, BYREF STRING);
prototype GetItemValue(BYREF LIST, BYREF LIST);
prototype DeNumberlize(BYREF STRING);
prototype InitInfoList();
prototype DestroyInfoList();
prototype Retrieve(STRING);
prototype RetrieveIS(STRING);
prototype IsTagSet(STRING, BYREF LIST, STRING);







