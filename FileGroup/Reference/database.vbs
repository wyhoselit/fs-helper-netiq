
'http://eddiejackson.net/wp/?p=4337

'
Dim Connection, Recordset, query , field, strAllFields

Dim sqlserver, sqluser, sqlpwd, sqldatabase , sqlconnectionstring
sqlserver = "10.2.10.26"
sqluser = "fileadmin"
sqlpwd = "fileadmin"
sqldatabase = "qdb92"
sqlconnectionstring = "Driver={SQL Server};Server="& sqlserver &";database="& sqldatabase &";uid="& sqluser &";pwd=" & sqlpwd
wscript.echo "sqlconnectionstring", sqlconnectionstring
'Declare the SQL statement that will query the database
'https://docs.microsoft.com/en-us/sql/relational-databases/system-catalog-views/sys-database-files-transact-sql?view=sql-server-2017'
'size	int	Current size of the file, in 8-KB pages.
'0 = Not applicable
'For a database snapshot, size reflects the maximum space that the snapshot can ever use for the file.
'For FILESTREAM filegroup containers, size reflects the current used size of the container.
'max_size	int	Maximum file size, in 8-KB pages:
'0 = No growth is allowed.
''-1 = File will grow until the disk is full.
'268435456 = Log file will grow to a maximum size of 2 TB.
'For FILESTREAM filegroup containers, max_size reflects the maximum size of the container.
'Note that databases that are upgraded with an unlimited log file size will report -1 for the maximum size of the log file.
'growth	int	0 = File is fixed size and will not grow.
' >0 = File will grow automatically.
' If is_percent_growth = 0, growth increment is in units of 8-KB pages, rounded to the nearest 64 KB.
' If is_percent_growth = 1, growth increment is expressed as a whole number percentage.
'is_percent_growth	bit	1 = Growth of the file is a percentage.
' 0 = Absolute growth size in pages.
'https://docs.microsoft.com/en-us/sql/t-sql/functions/fileproperty-transact-sql?view=sql-server-2017
'SpaceUsed	Amount of space that is used by the specified file.	Number of pages allocated in the file
' SELECT d.name as DatabaseName, fg.groupname as FileGroupName, df.name as LogicalFileName,
' CASE df.type WHEN 0 then 'Data' ELSE 'Log' END AS UsageType,
' df.size/128.0 as SpaceInMB,
' df.size/128.0 - CAST(FILEPROPERTY(df.name, 'SpaceUsed') AS int)/128.0 AS AvailableSpaceInMB,
' (df.size/128.0 - CAST(FILEPROPERTY(df.name, 'SpaceUsed') AS int)/128.0)/1024 as AvailSpaceInGB
' ,df.physical_name
' FROM ((sys.sysdatabases d join sys.master_files df on d.dbid = df.database_id )
' join sys.sysfiles f on df.file_id = f.fileid )
' left outer join sys.sysfilegroups fg on f.groupid = fg.groupid
' ORDER by d.name, fg.groupname, df.file_id;
' Size of a file is stored in "8-KB Pages". So what would I do if I wanted the file size in MB? How about GB?
' pages/128 = MB
' pages/(128*1024) = GB
' Convert pages to DECIMAL(25,13) for max precision.

query = "select DF.*, FG.*,(CAST(FILEPROPERTY(DF.[name], 'SpaceUsed')AS int) ) AS [SpaceUsed],DF.name as DFname, FG.name as FileGroup from sys.database_files AS DF RIGHT JOIN sys.filegroups AS FG ON DF.[data_space_id]=FG.[data_space_id]"
wscript.echo "query: " , query

'Create an instance of the ADO connection and recordset objects
Set Connection = CreateObject("ADODB.Connection")
Set Recordset = CreateObject("ADODB.Recordset")

'Open the connection to the database
Connection.Open sqlconnectionstring
'Open the recordset object executing the SQL statement and return records
Recordset.Open query,Connection

Dim fileGroupList

  Set fileGroupList = CreateObject("System.Collections.SortedList")

'Determine whether there are any records
If Recordset.EOF Then
  wscript.echo "There are no records to retrieve; Check that you have the correct: "& query
Else
'if there are records then loop through the fields
Do While NOT Recordset.Eof
  'Dim thisData

      Dim thisData

      ' Creates a list.
      Set thisData = CreateObject("System.Collections.SortedList")
      thisData.Add "DFName", CStr(Recordset("DFname"))
      thisData.Add "size", CDbl(Recordset("size"))
      thisData.Add "SpaceUsed", CDbl(Recordset("SpaceUsed"))
      thisData.Add "max_size", CDbl(Recordset("max_size"))
      thisData.Add "growth",  CDbl(Recordset("growth"))
      thisData.Add  "is_percent_growth",  CStr(Recordset("is_percent_growth"))
      thisData.Add  "physical_name",  CStr(Recordset("physical_name"))
      thisData.Add  "FileGroup",  CStr(Recordset("FileGroup"))
    'What I want to return
    ' wscript.echo "DFname: ",  Recordset("DFname")
    ' wscript.echo "name: ",  Recordset("name")
    ' wscript.echo "size: ",  Recordset("size")
    ' wscript.echo "SpaceUsed: ",  Recordset("SpaceUsed")
    ' wscript.echo "max_size: ",  Recordset("max_size")
     ' wscript.echo "growth: ",   CStr(Recordset("growth"))
     ' wscript.echo "is_percent_growth: ",   CStr(Recordset("is_percent_growth"))
     ' wscript.echo "physical_name: ",   CStr(Recordset("physical_name"))
     ' wscript.echo "FileGroup: ",   CStr(Recordset("FileGroup"))


  'Set thisData = CreateObject("System.Collections.SortedList"
  'https://gist.github.com/simply-coded/feb68898fad5b900116b479035ab7f05
    if not fileGroupList.contains(CStr(Recordset("FileGroup"))) then
      ' wscript.echo "fileGroupList.Add : ",  thisKey
      Dim thisGroup

      ' Creates a list.
      Set thisGroup = CreateObject("System.Collections.ArrayList")
      thisGroup.Add thisData
      fileGroupList.Add CStr(Recordset("FileGroup")) , thisGroup
    Else

      ' wscript.echo "fileGroupList.Modified : ",  Recordset("FileGroup"), Recordset("DFname")

      fileGroupList.Item(CStr(Recordset("FileGroup"))).add thisData
    End If


  'return more than one column
  'field = Recordset(“au_lname”) & “, ” & Recordset(“au_fname”)

  'Store all returned values into a string
  ' if field <> “” then
  ' strAllFields = chr(13) & field + strAllFields
  'end if

      ' wscript.echo "=========================="

  Recordset.MoveNext
Loop
End If


'Close the connection and recordset objects to free up resources
Recordset.Close
Set Recordset=nothing
Connection.Close
Set Connection=nothing
wscript.echo "LastData"

Dim i, j

For i = 0 To fileGroupList.Count - 1
  Dim fileGroup: fileGroup= fileGroupList.GetKey(i)
  Dim thisPartitionList, thisPartition
  wscript.echo "=========================="
  wscript.echo "fileGroup:", fileGroup
  wscript.echo "---------------------------"
  Dim totalSpaceUsedMB, totalFileSizeMB
  totalSpaceUsedMB = 0
  totalFileSizeMB = 0
  Dim fso
  Set fso = CreateObject("Scripting.FileSystemObject")

  Dim objWMIService, colItems
  Dim DriveSpace

  ' Creates a list.
  Set DriveSpace = CreateObject("System.Collections.SortedList")

  For j = 0 To fileGroupList.Item(fileGroup).Count - 1
      ' wscript.echo "P: ", j

      totalSpaceUsedMB = totalSpaceUsedMB + (fileGroupList.Item(fileGroup)(j)("SpaceUsed")/128)

      If fileGroupList.Item(fileGroup)(j)("max_size") = -1 and fileGroupList.Item(fileGroup)(j)("growth") = 0 then
        wscript.echo fileGroup, "無設定自動成長 (file_max_size=NULL、growth=0)  "
        ' wscript.echo "FileGroup使用率= (spaceUsed加總) / (file_size加總)"
        ' wscript.echo "FileGroup剩餘空間=(file_size加總) - (spaceUsed加總)"
        totalFileSizeMB = totalFileSizeMB + (fileGroupList.Item(fileGroup)(j)("size")/128)
      End If
      If fileGroupList.Item(fileGroup)(j)("max_size") > 0  and fileGroupList.Item(fileGroup)(j)("growth") > 0 then
        wscript.echo fileGroup , "自動成長、有上限(file_max_size>0、growth>0)  "
        ' wscript.echo "FileGroup使用率= (spacedUsed加總) / (file_max_size加總) "
        ' wscript.echo "FileGroup剩餘空間= (file_max_size加總) - (spaceUsed加總)"
        totalFileSizeMB = totalFileSizeMB + (fileGroupList.Item(fileGroup)(j)("max_size")/128)
      End If

      If fileGroupList.Item(fileGroup)(j)("max_size") = -1  and fileGroupList.Item(fileGroup)(j)("growth") > 0 then
        wscript.echo fileGroup, "自動成長、無上限 (file_max_size=NULL、growth>0) Partition剩餘空間  "
        ' Set d = fso.GetDrive( fso.GetDriveName(fileGroupList.Item(fileGroup)(j)("physical_name")) )
        ' Set d = fso.GetDrive( "C:" )
        ' WScript.Echo "d.FreeSpace", d.FreeSpace
        Dim thisDrive: thisDrive = fso.GetDriveName(fileGroupList.Item(fileGroup)(j)("physical_name"))
        if not DriveSpace.contains(thisDrive) then


            Set objWMIService = GetObject("winmgmts:\\" & sqlserver & "\root\CIMV2")
            Set colItems = objWMIService.ExecQuery( _
                "SELECT * FROM Win32_LogicalDisk where DeviceID='" & thisDrive  &"'",,48)
' FreeSpace
' Data type: uint64
' Access type: Read-only
' Qualifiers: units ("bytes")
' Space, in bytes, available on the logical disk.
' This property is inherited from CIM_LogicalDisk.
' For more information about using uint64 values in scripts, see Scripting in WMI.

                For Each objItem in colItems

                    if len(objItem.VolumeName)>0 then
                    '
                    ' Wscript.Echo "-----------------------------------" & vbCrLf _
                    '       & "fileGroup:" & vbTab & fileGroup & vbCrLf _
                    '       & "VolumeName:" & vbTab & objItem.VolumeName  & vbCrLf _
                    '       & "-----------------------------------" & vbCrLf _
                    '       & "FreeSpace:" & vbTab _
                    '       & FormatNumber((CDbl(objItem.FreeSpace)/1024/1024/1024))  & vbCrLf _
                    '       & "Size:" & vbTab & vbTab _
                    '       & FormatNumber((CDbl(objItem.Size)/1024/1024/1024))  & vbCrLf _
                    '       & "Occupied Space:" & vbTab _
                    '       & FormatNumber((CDbl(objItem.Size - objItem.FreeSpace)/1024/1024/1024))

                        DriveSpace.Add thisDrive, CDbl(objItem.FreeSpace)/1024/1024
                        ' wscript.echo fileGroup, "DriveSpace.Count", DriveSpace.Count
                     end if
                  Next
            End if
      End if
      ' wscript.echo "混合計算方式："
      ' wscript.echo "fileGroupList.Item(fileGroup)(j).Count ", fileGroupList.Item(fileGroup)(j).count
      ' wscript.echo "thisPartition(DFName):", fileGroupList.Item(fileGroup)(j)("DFName")
      ' wscript.echo "thisPartition(FileGroup):", fileGroupList.Item(fileGroup)(j)("FileGroup")
      ' wscript.echo fileGroup, "thisPartition(growth):", fileGroupList.Item(fileGroup)(j)("growth")
      ' wscript.echo "thisPartition(is_percent_growth):", fileGroupList.Item(fileGroup)(j)("is_percent_growth")
      ' wscript.echo fileGroup, "thisPartition(max_size):", fileGroupList.Item(fileGroup)(j)("max_size")
''      wscript.echo "thisPartition(physical_name):", fileGroupList.Item(fileGroup)(j)("physical_name")

      ' wscript.echo "thisPartition(size):", fileGroupList.Item(fileGroup)(j)("size")
      ' wscript.echo "thisPartition(SpaceUsed):", fileGroupList.Item(fileGroup)(j)("SpaceUsed")
      ' wscript.echo "--------------------------------------------"
      ' for k = 0 to fileGroupList.Item(fileGroup)(j).count -1
      '   wscript.echo  fileGroupList.Item(fileGroup)(j).GetKey(k), fileGroupList.Item(fileGroup)(j).GetByIndex(k)
      ' Next

  Next

  ' wscript.echo fileGroup, "(file_size加總)before" , totalFileSizeMB

  wscript.echo fileGroup, "DriveSpace.Count", DriveSpace.Count
  For d = 0 To DriveSpace.Count - 1
    wscript.echo fileGroup, "Drive", DriveSpace.GetKey(d) , DriveSpace.GetByIndex(d)
    totalFileSizeMB = totalFileSizeMB + DriveSpace.GetByIndex(d)
  Next
  wscript.echo fileGroup, "(file_size加總MB)" , totalFileSizeMB
  wscript.echo fileGroup, "(spaceUsed加總MB)" , totalSpaceUsedMB
  wscript.echo fileGroup, "Usage Percent" ,  totalSpaceUsedMB / totalSpaceUsedMB ,"%"

  Set DriveSpace = nothing

  ' wscript.echo "FileGroup使用率= (spaceUsed加總) / (file_size加總)" , totalSpaceUsedMB/totalFileSizeMB
  ' wscript.echo "FileGroup剩餘空間=(file_size加總) - (spaceUsed加總)", totalFileSizeMB - totalSpaceUsedMB

  wscript.echo fileGroup , "=========================="
Next
set fileGroupList = Nothing
set fso = nothing
