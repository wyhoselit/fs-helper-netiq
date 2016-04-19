
' Execute main until the maximum iteration count is reached
Do While ((NQEXT.m_IterationCount <= NQEXT.ScheduleXNumberOfTimes) Or _
          (NQEXT.ScheduleXNumberOfTimes < 0))
	Main
	
	If ((NQEXT.m_IterationCount >= NQEXT.ScheduleXNumberOfTimes) And _
          Not (NQEXT.ScheduleXNumberOfTimes < 0)) Then
		Exit Do
	End If
	
	NQEXT.NextIteration
Loop
