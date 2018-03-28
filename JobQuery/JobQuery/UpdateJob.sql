


/*


 [dbo].[UpdateJobInfo]
 @jobid int,  -- can be both parent and child; if child, then only update one; if parent, update all children as well
 @versid int,
 @param text,
 @sched text,
 @ds text,
 @advance text,
 @actiondef text,
 @discovery text = null
 
 EXEC @rc = dbo.UpdatePropText @parentvers_propid, @ds, @param, @sched, @advance, @actiondef, NULL,@discovery

 EXEC @rc = dbo.CreateTextPt @param, @parampt OUT

 INSERT	dbo.TextPt (CreateTime, ModificationTime, TextField)
  VALUES	(@now, @mt, @textfield)

 */
exec dbo.UpdateJobInfo 14,2,'<Parameter>
  <Desc>Monitors the use of physical memory, virtual memory, and paging files. Raises an event if memory use exceeds any threshold. If the agent computer is a virtual machine, you can choose to collect physical memory usage from the virtual machine performance data. Click Help for more information.</Desc>
  <Param name="FDR_EventNotification">
    <Desc>Event Notification</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SeverityFail">
    <Desc>Event severity when job fails</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>35</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_EventNotification</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_EVENT_Physical">
    <Desc>Raise event if physical memory usage exceeds threshold?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EventNotification</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Sev_Physical">
    <Desc>Event severity when physical memory usage exceeds threshold</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>15</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <Parent>DO_EVENT_Physical</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_EVENT_Virtual">
    <Desc>Raise event if virtual memory usage exceeds threshold?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EventNotification</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Sev_Virtual">
    <Desc>Event severity when virtual memory usage exceeds threshold</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <Parent>DO_EVENT_Virtual</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_EVENT_Paging">
    <Desc>Raise event if paging file usage exceeds threshold?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EventNotification</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Sev_Paging">
    <Desc>Event severity when paging file usage exceeds threshold</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <Parent>DO_EVENT_Paging</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_Monitoring">
    <Desc>Monitoring</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_UseVMCounters">
    <Desc>Use virtual machine performance counters if available?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_Thresholds">
    <Desc>Thresholds</Desc>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Monitoring</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TH_Physical">
    <Desc>Threshold - Maximum physical memory usage</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>4</Value>
    <Unit>%</Unit>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Thresholds</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TH_Virtual">
    <Desc>Threshold - Maximum virtual memory usage</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>90</Value>
    <Unit>%</Unit>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Thresholds</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TH_Paging">
    <Desc>Threshold - Maximum paging file usage</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>70</Value>
    <Unit>%</Unit>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Thresholds</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_DataCollection">
    <Desc>Data Collection</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_DATA_Physical">
    <Desc>Collect data for physical memory usage?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_DataCollection</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_DATA_Virtual">
    <Desc>Collect data for virtual memory usage?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_DataCollection</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_DATA_Paging">
    <Desc>Collect data for paging file usage?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_DataCollection</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="AKPID">
    <Desc>Action Taken</Desc>
    <Value>1</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
</Parameter>',NULL,NULL,NULL,NULL,NULL