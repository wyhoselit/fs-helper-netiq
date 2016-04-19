//Versioning.h
//This file contains the code to implement version checking against a
//File in the CAB
//Original Date 4/30/2001

prototype StrSepFileGroupPath(STRING, BYREF STRING, BYREF STRING);
prototype GetComponentFiles(STRING, LIST, BYREF LIST);
prototype CheckCompVersions(STRING,LIST,STRING,BYREF LIST);
prototype ProductInstalled(STRING,LIST,STRING);
prototype ClearList(BYREF LIST);
prototype PassMask(LIST, STRING);

