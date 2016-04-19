' A subset of the AM callbacks are in the class CNQEXT.  This
' class is meant as a replacement for the NQEXT exposed through
' the AppManager agent.  This script fragment instantiates an
' instance of this class, NQEXT, that scripts can use in lieu of
' the agent's NQEXT.
'
' In some cases, AM callbacks (e.g., AbortScript) accept
' optional parameters.  Because VBScript does not allow optional
' parameters or function overloading, the NQEXT class's version
' of the callback does not accept any of the optional parameters.
' For convenience, other versions of the callback with the 
' optional parameters are included, but commented out.  Users can
' remove the comments from whichever version of the callback they
' want to meet their scripts' needs.
'

' CNQEXT Definition
'
Class CNQEXT

	' ----------------------------------------
	' Class member variables
	' ----------------------------------------
	Public ScheduleXNumberOfTimes
	Public ScheduleIntervalInSeconds
	Public m_IterationCount

	' ----------------------------------------
	' Class_Initialize
	' ----------------------------------------
	Private Sub Class_Initialize()
		' Simluate the 'Run once' 'Schedule type'
		ScheduleXNumberOfTimes = 1
		ScheduleIntervalInSeconds = 0
		m_IterationCount = 1
	End Sub


	' ----------------------------------------
	' Class_Terminate
	' ----------------------------------------
	Private Sub Class_Terminate()
	End Sub


	' ----------------------------------------
	' AbortScript 
	' ----------------------------------------
	Public Sub AbortScript(objList,abortMsg,sev,raise_err)
		MsgBox "Callback function AbortScript:" & vbNewLine & _
			"objList = " & objList & vbNewLine & _
			"abortMsg = " & abortMsg & vbNewLine & _
			"sev = " & sev & vbNewLine & _
			"raise_err = " & raise_err
	End Sub

'	Public Sub AbortScript(objList,abortMsg,sev)
'		MsgBox "Callback function AbortScript:" & vbNewLine & _
'			"objList = " & objList & vbNewLine & _
'			"abortMsg = " & abortMsg & vbNewLine & _
'			"sev = " & sev
'	End Sub

'	Public Sub AbortScript(objList,abortMsg)
'		MsgBox "Callback function AbortScript:" & vbNewLine & _
'			"objList = " & objList & vbNewLine & _
'			"abortMsg = " & abortMsg
'	End Sub


	' ----------------------------------------
	' CreateEvent 
	' ----------------------------------------
	Public Sub CreateEvent(sev,evtmsg,akp,obj,val,agentmg,evtsrc,evtid,msgtype,deletefile)
		MsgBox "Callback function CreateEvent:" & vbNewLine & _
			"sev = " & sev & vbNewLine & _
			"evtmsg = " & evtmsg & vbNewLine & _
			"akp = " & akp & vbNewLine & _
			"obj = " & obj & vbNewLine & _
			"val = " & val & vbNewLine & _
			"agentmg = " & agentmg & vbNewLine & _
			"evtsrc = " & evtsrc & vbNewLine & _
			"evtid = " & evtid & vbNewLine & _
			"msgtype = " & msgtype & vbNewLine & _
			"deletefile = " & deletefile
	End Sub

'	Public Sub CreateEvent(sev,evtmsg,akp,obj,val,agentmg,evtsrc,evtid,msgtype)
'		MsgBox "Callback function CreateEvent:" & vbNewLine & _
'			"sev = " & sev & vbNewLine & _
'			"evtmsg = " & evtmsg & vbNewLine & _
'			"akp = " & akp & vbNewLine & _
'			"obj = " & obj & vbNewLine & _
'			"val = " & val & vbNewLine & _
'			"agentmg = " & agentmg & vbNewLine & _
'			"evtsrc = " & evtsrc & vbNewLine & _
'			"evtid = " & evtid & vbNewLine & _
'			"msgtype = " & msgtype
'	End Sub


	' ----------------------------------------
	' CreateData 
	' ----------------------------------------
	Public Sub CreateData(streamId,legend,dynaleg,objlist,val,agentmsg,msgtype,schema,loglimit,lowWM,hiWM,deletefile)
		MsgBox "Callback function CreateData:" & vbNewLine & _
			"streamId = " & streamId & vbNewLine & _
			"legend = " & legend & vbNewLine & _
			"dynaleg = " & dynaleg & vbNewLine & _
			"objlist = " & objlist & vbNewLine & _
			"val = " & val & vbNewLine & _
			"agentmg = " & agentmg & vbNewLine & _
			"msgtype = " & msgtype & vbNewLine & _
			"schema = " & schema & vbNewLine & _
			"loglimit = " & loglimit & vbNewLine & _
			"lowWM = " & lowWM & vbNewLine & _
			"hiWM = " & hiWM & vbNewLine & _
			"deletefile = " & deletefile
	End Sub

'	Public Sub CreateData(streamId,legend,dynaleg,objlist,val,agentmsg,msgtype)
'		MsgBox "Callback function CreateData:" & vbNewLine & _
'			"streamId = " & streamId & vbNewLine & _
'			"legend = " & legend & vbNewLine & _
'			"dynaleg = " & dynaleg & vbNewLine & _
'			"objlist = " & objlist & vbNewLine & _
'			"val = " & val & vbNewLine & _
'			"agentmg = " & agentmg & vbNewLine & _
'			"msgtype = " & msgtype
'	End Sub


	' ----------------------------------------
	' ExportData
	' ----------------------------------------
	Public Function ExportData(name, value)
		MsgBox "Callback function ExportData:" & vbNewLine & _
			"name = " & name & vbNewLine & _
			"value = " & value
		ExportData = True
	End Function


	' ----------------------------------------
	' GetAgentInfo
	' ----------------------------------------
	Public Sub GetAgentInfo(ByRef prodtype, ByRef agtver, ByRef installdir)
		prodtype = "AM"
		agtver = AppManID
		installdir = "C:\Program Files\NetIQ\AppManager"
		MsgBox "Callback function GetAgentInfo:" & vbNewLine & _
			"prodtype = " & prodtype & vbNewLine & _
			"agtver = " & agtver & vbNewLine & _
			"installdir = " & installdir
	End Sub


	' ----------------------------------------
	' GetJobId
	' ----------------------------------------
	Public Function GetJobId()
		Dim ReturnValue
		
		' Return value for this function
		ReturnValue = 1

		MsgBox "Callback function GetJobId:" & vbNewLine & _
			"ReturnValue = " & ReturnValue
		GetJobId = ReturnValue
	End Function


	' ----------------------------------------
	' GetMachName
	' ----------------------------------------
	Public Function GetMachName()
		Dim ReturnValue
		
		' Return value for this function
		ReturnValue = "MachineName"
		MsgBox "Callback function GetMachName:" & vbNewLine & _
			"ReturnValue = " & ReturnValue
		GetMachName = ReturnValue
	End Function


	' ----------------------------------------
	' GetProgId
	' ----------------------------------------
	Public Function GetProgId(progid,scriptver)
		Dim ReturnValue
		
		' Return value for this function
		ReturnValue = progid

		MsgBox "Callback function GetProgId:" & vbNewLine & _
			"ReturnValue = " & ReturnValue
		GetProgId = ReturnValue
	End Function


	' ----------------------------------------
	' GetScriptInterval
	' ----------------------------------------
	Public Function GetScriptInterval()
		Dim ReturnValue
		
		' Return value for this function
		ReturnValue = 10
		MsgBox "Callback function GetScriptInterval:" & vbNewLine & _
			"ReturnValue = " & ReturnValue
		GetScriptInterval = ReturnValue
	End Function


	' ----------------------------------------
	' GetSecurityContext
	' ----------------------------------------
	Public Function GetSecurityContext(label_val,sublabal,name,ByRef value) 
		Dim ReturnValue
		
		' Return value for this function
		ReturnValue = ""

		value = ReturnValue
		MsgBox "Callback function GetScriptInterval:" & vbNewLine & _
			"label_val = " & label_val & vbNewLine & _
			"sublabal = " & sublabal & vbNewLine & _
			"name = " & name & vbNewLine & _
			"value (ret) = " & value
		GetSecurityContext = True
	End Function

	
	' ----------------------------------------
	' GetTempFileName
	' ----------------------------------------
	Public Function GetTempFileName(file,prefix,uniqid)
		Dim ReturnValue
		
		' Return value for this function
		ReturnValue = prefix & file & uniqid

		MsgBox "Callback function GetTempFileName:" & vbNewLine & _
			"file = " & file & vbNewLine & _
			"prefix = " & prefix & vbNewLine & _
			"uniqid = " & uniqid
		GetTempFileName = ReturnValue
	End Function


	' ----------------------------------------
	' GetVersion
	' ----------------------------------------
	Public Sub GetVersion(file,ByRef verstr)
		Dim ReturnValue
		
		' Return value for this function
		ReturnValue = AppManId

		verstr = ReturnValue
		MsgBox "Callback function GetVersion:" & vbNewLine & _
			"file = " & file & vbNewLine & _
			"verstr (ret) = " & verstr
	End Sub


	' ----------------------------------------
	' ImportData
	' ----------------------------------------
	Public Function ImportData(name,ByRef value)
		Dim ReturnValue
		
		' Return value for this function
		ReturnValue = "a"

		value = ReturnValue
		MsgBox "Callback function ImportData:" & vbNewLine & _
			"name = " & name & vbNewLine & _
			"value (ret) = " & value
		ImportData = True
	End Function


	' ----------------------------------------
	' IterationCount
	' ----------------------------------------
	Public Function IterationCount()
		MsgBox "Callback function IterationCount:" & vbNewline & _
			"ReturnValue = " & m_IterationCount
			
		IterationCount = m_IterationCount
	End Function


	' ----------------------------------------
	' NextIteration
	' ----------------------------------------
	Public Sub NextIteration()
		m_IterationCount= m_IterationCount + 1
		
		MsgBox "Simulation function NextIteration:" & vbNewline & _
			"IterationCount = " & m_IterationCount & vbNewline & _
			"ScheduleIntervalInSeconds = " & ScheduleIntervalInSeconds 
			
		If (ScheduleIntervalInSeconds > 0) Then
			WScript.Sleep(ScheduleIntervalInSeconds * 1000)
		End If
	End Sub

	' ----------------------------------------
	' Item
	' ----------------------------------------
	Public Function Item(list, idx, delim)
		Dim ReturnValue		

		ReturnValue = ""

		MsgBox "Callback function Item:" & vbNewline & _
			"list = " & list & vbNewline & _
			"idx = " & idx & vbNewline & _
			"delim =" & delim
			
		Item = ReturnValue
	End Function

	' ----------------------------------------
	' ItemCount
	' ----------------------------------------
	Public Function ItemCount(list, delim)
		Dim ReturnValue
		
		ReturnValue = 10	

		MsgBox "Callback function ItemCount:" & vbNewline & _
			"list = " & list & vbNewline & _
			"delim =" & delim

		ItemCount = ReturnValue
	End Function
	
	' ----------------------------------------
	' GetObjItem
	' ----------------------------------------
	Public Function GetObjItem(component, objname, idx)
		Dim ReturnValue

		ReturnValue = ""

		MsgBox "Callback function GetObjItem:" & vbNewline & _
			"component = " & component & vbNewline & _
			"objname = " & objname & vbNewline & _
			"idx =" & idx

		GetObjItem = ReturnValue
	End Function


	' ----------------------------------------
	' GetObjItemCnt
	' ----------------------------------------
	Public Function GetObjItemCnt(component, objname)
		Dim ReturnValue

		ReturnValue = 10

		MsgBox "Callback function GetObjItemCnt:" & vbNewline & _
			"component = " & component & vbNewline & _
			"objname = " & objname

		GetObjItemCnt = ReturnValue
	End Function

	' ----------------------------------------
	' GetParameter
	' ----------------------------------------
	Public Function GetParameter(name)
		Dim ReturnValue

		ReturnValue = name

		MsgBox "Callback function GetParameter:" & vbNewline & _
			"name = " & name

		GetParameter = ReturnValue
	End Function

	' ----------------------------------------
	' GetObjList
	' ----------------------------------------
	Public Function GetObjList(component, objname, delim, fullpath, detailmask)
		Dim ReturnValue

		ReturnValue = ""

		MsgBox "Callback function GetObjList:" & vbNewline & _
			"component = " & component & vbNewline & _
			"objname = " & objname & vbNewline & _
			"delim = " & delim & vbNewline & _
			"fullpath = " & fullpath & vbNewline & _
			"detailmask = " & detailmask

		GetObjList = ReturnValue
	End Function

	' ----------------------------------------
	' NQSleep
	' ----------------------------------------
	Public Function NQSleep(intv, noabort)
		Dim ReturnValue
		
		ReturnValue = 10

		MsgBox "Callback function NQSleep:" & vbNewline & _
			"intv = " & intv & vbNewline & _
			"noabort = " & noabort

		NQSleep = ReturnValue
	End Function

	' ----------------------------------------
	' WaitForObject
	' ----------------------------------------
	Public Function WaitForObject(hobj, waitintv, noabort)
		Dim ReturnValue

		ReturnValue = ""

		MsgBox "Callback function WaitForObject:" & vbNewline & _
			"hobj = " & hobj & vbNewline & _
			"waitintv = " & waitintv & vbNewline & _
			"noabort = " & noabort

		WaitForObject = ReturnValue
	End Function

	' ----------------------------------------
	' CreateProxyEvent
	' ----------------------------------------
	Public Sub CreateProxyEvent(sev, evtmsg, akp, obj, val, agtmsg, evtsrc, evtid, msgtype, deletefile)
		MsgBox "Callback function CreateProxyEvent:" & vbNewline & _
			"sev = " & sev & vbNewline & _
			"evtmsg = " & evtmsg & vbNewline & _
			"akp = " & akp & vbNewline & _
			"obj = " & obj & vbNewline & _
			"val = " & val & vbNewline & _
			"agtmsg = " & agtmsg & vbNewline & _
			"evtsrc = " & evtsrc & vbNewline & _
			"evtid = " & evtid & vbNewline & _
			"msgtype = " & msgtype & vbNewline & _
			"deletefile = " & deletefile
	End Sub

	' ----------------------------------------
	' DynaCollectData
	' ----------------------------------------
	Public Sub DynaCollectData ( stream_id, legend, dynaleg, objlist, value, detail, msgtype)
 		MsgBox "Call back function DynaDataLog with parameters: " & vbNewLine & _
 			   "stream_id: " & stream_id & vbNewLine & _		   
			   "legend: " & legend & vbNewLine & _
			   "dynaleg: " & dynaleg & vbNewLine & _
 			   "objlist: " & objlist & vbNewLine & _
 			   "value: " & value & vbNewLine & _
 			   "detail: " & detail & vbNewLine & _
 			   "msgtype: " & msgtype
	End Sub

	' ----------------------------------------
	' QTrace
	' ----------------------------------------
	Public Sub QTrace(msgs)
		MsgBox "Call back function QTrace with parameters: " & vbNewLine & _
			   "msgs: " & msgs
	End Sub

	' ----------------------------------------
	' MCCompactDB
	' ----------------------------------------
	Public Function MCCompactDB(errmsg)
		Dim ReturnValue
		ReturnValue = true

		MsgBox "Call back function MCCompactDB with parameters: " & vbNewLine & _
			   "errmsg: " & errmsg 

		MCCompactDB = ReturnValue
	End Function

	' ----------------------------------------
	' MCSetBlackOut
	' ----------------------------------------
	Public Function MCSetBlackOut(rsc, reslist, svclist, errmsg)
		Dim ReturnValue
		ReturnValue = true

		MsgBox "Call back function MCSetBlackOut with parameters: " & vbNewLine & _
			   "rsc: " & rsc & vbNewLine & _
			   "reslist: " & reslist & vbNewLine & _
			   "svclist: " & svclist & vbNewLine & _
			   "errmsg: " & errmsg

		MCSetBlackOut = ReturnValue
	End Function

	' ----------------------------------------
	' MCSetMasterMC
	' ----------------------------------------
	Public Function MCSetMasterMC(rsc, mc, errmsg)
		Dim ReturnValue
		ReturnValue = true

		MsgBox "Call back function MCSetMasterMC with parameters: " & vbNewLine & _
			   "rsc: " & rsc & vbNewLine & _
			   "mc: " & mc & vbNewLine & _
			   "errmsg: " & errmsg


		MCSetMasterMC = ReturnValue
	End Function

	' ----------------------------------------
	' MCSetPrimaryMS
	' ----------------------------------------
	Public Function MCSetPrimaryMS(ms, errmsg, ms2, lupdateType, mchost)
		Dim ReturnValue
		ReturnValue = true

		MsgBox "Call back function MCSetPrimaryMS with parameters: " & vbNewLine & _
			   "ms: " & rsc & vbNewLine & _
			   "errmsg: " & rsc & vbNewLine & _
			   "ms2: " & mc & vbNewLine & _
			   "lupdateType: " & rsc & vbNewLine & _
			   "mchost: " & errmsg

		MCSetPrimary = ReturnValue
	End Function

	' ----------------------------------------
	' MCConfigNetFlow
	' ----------------------------------------
	Public Function MCConfigNetFlow (hiWM, loWM, intv, dynaflow, errmsg)
		Dim ReturnValue
		ReturnValue = true

		MsgBox "Call back function MCConfigNetFlow with parameters: " & vbNewLine & _
			   "hiWM: " & hiWM & vbNewLine & _
			   "loWM: " & loWM & vbNewLine & _
			   "intv: " & intv & vbNewLine & _
			   "dynaflow: " & dynaflow & vbNewLine & _
			   "errmsg: " & errmsg

		MCConfigNetFlow = ReturnValue
	End Function

	' ----------------------------------------
	' MCSetCommType
	' ----------------------------------------
	Public Function MCSetCommType(ct, errmsg)
		Dim ReturnValue
		ReturnValue = true

		MsgBox "Call back function MCSetCommType with parameters: " & vbNewLine & _
			   "ct: " & ct & vbNewLine & _
			   "errmsg: " & errmsg

		MCSetCommType = ReturnValue
	End Function

	' ----------------------------------------
	' MCUpload
	' ----------------------------------------
	Public Function MCUpload(ult)
		Dim ReturnValue
		ReturnValue = true

		MsgBox "Call back function MCUpload with parameters: " & vbNewLine & _
			   "ult: " & ult

		MCUpload = ReturnValue
	End Function

	' ----------------------------------------
	' MCEnableUpload
	' ----------------------------------------
	Public Function MCEnableUpload(ult)
		Dim ReturnValue
		ReturnValue = true

		MsgBox "Call back function MCEnableUpload with parameters: " & vbNewLine & _
			   "ult: " & ult

		MCEnableUpload = ReturnValue
	End Function


	' ----------------------------------------
	' MCIsActionRunning
	' ----------------------------------------
	Public Function MCIsActionRunning(akpname)
		Dim ReturnValue
		ReturnValue = true

		MsgBox "Call back function MCIsActionRunning with parameters: " & vbNewLine & _
			   "akpname: " & akpname

		MCIsActionRunning = ReturnValue
	End Function

	' ----------------------------------------
	' MCInCluster
	' ----------------------------------------
	Public Function MCInCluster()
		Dim ReturnValue
		ReturnValue = 1

		MsgBox "Call back function MCInCluster called."

		MCInCluster = ReturnValue
	End Function

	' ----------------------------------------
	' MCRebootNT
	' ----------------------------------------
	Public Function MCRebootNT(message1, timeout, forceClose, restart, errmsg)
		Dim ReturnValue
		ReturnValue = true

		MsgBox "Call back function MCRebootNT with parameters: " & vbNewLine & _
			   "message1: " & message1 & vbNewLine & _
			   "timeout: " & timeout & vbNewLine & _
			   "forceClose: " & forceClose & vbNewLine & _
			   "restart: " & restart & vbNewLine & _
			   "errmsg: " & errmsg

		MCRebootNT = ReturnValue
	End Function

	' ----------------------------------------
	' UpdateAction
	' ----------------------------------------
	Public Sub UpdateAction()
		MsgBox "Call back function UpdateAction called."
	End Sub


	' ----------------------------------------
	' IsActionAllow
	' ----------------------------------------
	Public Function IsActionAllow (actType, actTimer, errmsg)
		MsgBox "Call back function IsActionAllow with parameters: " & vbNewLine & _
			   "actType: " & actType & vbNewLine & _
			   "actTimer: " & actTimer & vbNewLine & _
			   "errmsg: " & errmsg
	End Function


	' ----------------------------------------
	' IsMCAction
	' ----------------------------------------
	Public Function IsMCAction ()
		Dim ReturnValue
		ReturnValue = 1

		MsgBox "Call back function IsMCAction returning: " & ReturnValue

		IsMCAction = ReturnValue
	End Function

	' ----------------------------------------
	' MCEnterCS
	' ----------------------------------------
	Public Sub MCEnterCS()
		MsgBox "Call back function MCEnterCS called."
	End Sub

	' ----------------------------------------
	' MCExitCS
	' ----------------------------------------
	Public Sub MCExitCS
		MsgBox "Call back function MCExitCS called."
	End Sub

	' ----------------------------------------
	' MCUpdateKey
	' ----------------------------------------
	Public Function MCUpdateKey(keyfile, password, retstr)
		Dim ReturnValue
		ReturnValue = true

		MsgBox "Call back function MCUpdateKey with parameters: " & vbNewLine & _
			   "keyfile: " & keyfile & vbNewLine & _
	  		   "password: " & password & vbNewLine & _
	  		   "retstr: " & retstr & vbNewLine & _
			   "returning: " & ReturnValue

		MCUpdateKey = ReturnValue
	End Function

	' ----------------------------------------
	' setStandAlone
	' ----------------------------------------
	Public Sub setStandAlone()
		MsgBox "Call back function setStandAlone"
	End Sub

	' ----------------------------------------
	' MCGetMOID
	' ----------------------------------------
	Public Function MCGetMOID ( progid, appman_id)
		Dim ReturnValue

		ReturnValue = progid

		MsgBox "Call back function MCGetMOID with parameters: " & vbNewLine & _
			   "progid: " & progid & vbNewLine & _
	  		   "appman_id: " & appman_id & vbNewLine & _
	  		   "returning: " & ReturnValue

		MCGetMOID = ReturnValue
	End Function

	' ----------------------------------------
	' GetContextEx
	' ----------------------------------------
	Public Function GetContextEx(label, label_val, sublabel, sublabel_val, name1, value)
		Dim ReturnValue
		ReturnValue = true

		MsgBox "Call back function GetContextEx with parameters: " & vbNewLine & _
			   "label: " & label & vbNewLine & _
			   "label_val: " & label_val & vbNewLine & _
			   "sublabel: " & sublabel & vbNewLine & _
			   "sublabel_val: " & sublabel_val & vbNewLine & _
			   "name1: " & name1 & vbNewLine & _
			   "value: " & value

		GetContextEx = ReturnValue
	End Function

	' ----------------------------------------
	' GetKPInterval
	' ----------------------------------------
	Public Function GetKPInterval()
		Dim ReturnValue
		ReturnValue = 1

		MsgBox "Call back function GetKPInterval was called."

		GetKPInterval = ReturnValue
	End Function

	' ----------------------------------------
	' MCVersion
	' ----------------------------------------
	Public Sub MCVersion ( component, ByRef version)
		Dim CurrentVersion
		CurrentVersion = "6.0"

		MsgBox "Call back function MCVersion with parameter: " & vbNewLine & _
			   "component: " & component & vbNewLine & _
			   "version (out): " & CurrentVersion

		version = CurrentVersion
	End Sub

	' ----------------------------------------
	' MCAbort
	' ----------------------------------------
	Public Sub MCAbort ( objlist, message)
		MsgBox "Call back function MCAbort with parameter: " & vbNewLine & _
			   "objlist: " & objlist & vbNewLine & _
			   "message: " & message
	End Sub

	' ----------------------------------------
	' LongDynaDataLog
	' ----------------------------------------
	Public Sub LongDynaDataLog( stream_id, legend, value, msgfile)
 		MsgBox "Call back function LongDynaDataLog with parameters: " & vbNewLine & _
 			   "stream_id: " & stream_id & vbNewLine & _		   
			   "legend: " & legend & vbNewLine & _
 			   "value: " & value & vbNewLine & _
 			   "msgfile: " & msgfile
	End Sub 


	' ----------------------------------------
	' DynaDataLog
	' ----------------------------------------
	Public Sub DynaDataLog( stream_id, legend, value, detail)
 		MsgBox "Call back function DynaDataLog with parameters: " & vbNewLine & _
 			   "stream_id: " & stream_id & vbNewLine & _		   
			   "legend: " & legend & vbNewLine & _
 			   "value: " & value & vbNewLine & _
 			   "detail: " & detail
	End Sub  

	' ----------------------------------------
	' LongDataLog
	' ----------------------------------------
	Public Sub LongDataLog(streamid, value, msgfile, deletefile)
		MsgBox "Call back function LongDataLog with parameters: " & vbNewLine & _
			   "streamid: " & streamid & vbNewLine & _
			   "value: " & value & vbNewLine & _
			   "msgfile: " & msgfile & _
			   "deletefile: " & deletefile
	End Sub


	' ----------------------------------------
	' DataLog
	' ----------------------------------------
	Public Sub DataLog( stream_id, value, detail)
 		MsgBox "Call back function DataLog with parameters: " & vbNewLine & _
 			   "stream_id: " & stream_id & vbNewLine & _		   
 			   "value: " & value & vbNewLine & _
 			   "detail: " & detail
	End Sub 


	' ----------------------------------------
	' LongDataHeader
	' ----------------------------------------
	Public Sub LongDataHeader( legend, graph_id, stream_id, _
					log_limit, color, style, max_value, _
					min_value, high_watermark, low_watermark)
		MsgBox "Call back function DataHeader with parameters: " & vbNewLine & _
			   "legend: " & legend & vbNewLine & _
	  		   "graph_id: " & graph_id & vbNewLine & _
  			   "stream_id: " & stream_id & vbNewLine & _		   
  			   "log_limit: " & log_limit & vbNewLine & _
  			   "color: " & color & vbNewLine & _
  			   "style: " & style & vbNewLine & _
  			   "max_value: " & max_value & vbNewLine & _
  			   "min_value: " & min_value & vbNewLine & _
  			   "high_watermark: " & high_watermark & vbNewLine & _
  			   "low_watermark: " & low_watermark
	End Sub 

	' ----------------------------------------
	' DataHeader
	' ----------------------------------------
	Public Sub DataHeader( legend, graph_id, stream_id)
		MsgBox "Call back function DataHeader with parameters: " & vbNewLine & _
			   "legend: " & legend & vbNewLine & _
	  		   "graph_id: " & graph_id & vbNewLine & _
  			   "stream_id: " & stream_id
	End Sub 


	' ----------------------------------------
	' MSLongActions
	' ----------------------------------------
	Public Sub MSLongActions( sevlevel, shortmsg, AKPName, objlist, agtmsg)
		MsgBox "Call back function MSLongActions with parameters: " & vbNewLine & _
	  		   "Severity: " & sevlevel & vbNewLine & _
	 		   "shortmsg: " & shortmsg & vbNewLine & _
			   "AKPName: " & AKPName & vbNewLine & _
			   "objlist: " & objlist & vbNewLine & _
			   "agtmsg: " & agtmsg
	End Sub 


	' ----------------------------------------
	' MSActions
	' ----------------------------------------
	Public Sub MSActions( sevlevel, shortmsg, AKPName, objlist, agtmsg)
		MsgBox "Call back function MSActions with parameters: " & vbNewLine & _
	  		   "Severity: " & sevlevel & vbNewLine & _
	 		   "shortmsg: " & shortmsg & vbNewLine & _
			   "AKPName: " & AKPName & vbNewLine & _
			   "objlist: " & objlist & vbNewLine & _
			   "agtmsg: " & agtmsg
	End Sub 

	' ----------------------------------------
	' MCConfigPrimaryMS
	' ----------------------------------------
	Public Function MCConfigPrimaryMS(ms, ms2, mchost, lupdateType , errmsg)
		Dim ReturnValue
		ReturnValue = true

		MsgBox "Call back function MCConfigPrimaryMS with parameters: " & vbNewLine & _
	  		   "ms: " & ms & vbNewLine & _
	 		   "ms2: " & ms2 & vbNewLine & _
			   "mchost: " & mchost & vbNewLine & _
			   "lupdateType: " & lupdateType & vbNewLine & _
			   "errmsg: " & errmsg & vbNewLine & _
			   "returning" & ReturnValue

		MCConfigPrimaryMS = ReturnValue
	End Function 


	' ----------------------------------------
	' FetchDataSources
	' ----------------------------------------
	Public Sub FetchDataSources(type1, dataSources1)
		
		MsgBox "Call back function FetchDataSources with parameters: " & vbNewLine & _
	  		   "type1: " & type1 & vbNewLine & _
	 		   "dataSources1: " & dataSources1
	End Sub

	' ----------------------------------------
	' DictionaryInsertValue
	' ----------------------------------------
	Public Function DictionaryInsertValue(name1, value)
		Dim ReturnValue
		ReturnValue = 1

		MsgBox "Call back function DictionaryInsertValue with parameters: " & vbNewLine & _
			   "name1: " & name1 & vbNewLine & _
			   "value: " & value
		
		DictionaryInsertValue = ReturnValue
	End Function 

	' ----------------------------------------
	' DictionaryRetrieveValue
	' ----------------------------------------
	Public Function DictionaryRetrieveValue(name1, value)
		Dim ReturnValue
		ReturnValue = 1

		MsgBox "Call back function DictionaryRetrieveValue with parameters: " & vbNewLine & _
			   "name1: " & name1 & vbNewLine & _
			   "value: " & value
		
		DictionaryRetrieveValue = ReturnValue
	End Function 


	' ----------------------------------------
	' DictionaryRetrieveByPattern
	' ----------------------------------------
	Public Function DictionaryRetrieveByPattern(name1, value)
		Dim ReturnValue
		ReturnValue = 1

		MsgBox "Call back function DictionaryRetrieveByPattern with parameters: " & vbNewLine & _
			   "name1: " & name1 & vbNewLine & _
			   "value: " & value
		
		DictionaryRetrieveByPattern = ReturnValue
	End Function 

	' ----------------------------------------
	' DictionaryRemoveValue
	' ----------------------------------------
	Public Function DictionaryRemoveValue(name1)
		Dim ReturnValue
		ReturnValue = 1

		MsgBox "Call back function DictionaryRemoveValue with parameters: " & vbNewLine & _
			   "name1: " & name1
		
		DictionaryRemoveValue = ReturnValue
	End Function 


	' ----------------------------------------
	' EventXMLToPlainText
	' ----------------------------------------
	Public Function EventXMLToPlainText(message1, newmsg)
		Dim ReturnValue
		ReturnValue = 1

		MsgBox "Call back function EventXMLToPlainText with parameters: " & vbNewLine & _
			   "message1: " & message1 & vbNewLine & _
			   "newmsg: " & newmsg
		
		EventXMLToPlainText = ReturnValue
	End Function 

	' ----------------------------------------
	' SampleLock
	' ----------------------------------------
	Public Function SampleLock(component, oldLockCount, newLockCount)
		Dim ReturnValue
		ReturnValue = true

		MsgBox "Call back function SampleLock with parameters: " & vbNewLine & _
			   "component: " & component & vbNewLine & _
			   "oldLockCount: " & oldLockCount & vbNewLine & _
			   "newLockCount: " & newLockCount & vbNewLine & _
			   "returning: " & ReturnValue

		SampleLock = ReturnValue
	End Function 

	' ----------------------------------------
	' AcquireLock
	' ----------------------------------------
	Public Function AcquireLock(component)
		Dim ReturnValue
		ReturnValue = true

		MsgBox "Call back function AcquireLock with parameters: " & vbNewLine & _
			   "component: " & component
	End Function





End Class

' Create the NQEXT object
Dim NQEXT
Set NQEXT = New CNQEXT

' Set simulated schedule properties
'NQEXT.ScheduleXNumberOfTimes = 3
'NQEXT.ScheduleIntervalInSeconds = 5
