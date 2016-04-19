UPDATE [QDB].[dbo].[Event]
   SET [LastOccurTime] = [LastOccurTime]+(60*60*24*365) --+(60*60*24*180)
      ,[ModificationTime] = ModificationTime+(60*60*24*365) --+(60*60*24*180)
      

UPDATE dbo.EventDetail
set FirstOccurTime = FirstOccurTime + ((60*60*24*365) )
,AckTime = AckTime + ((60*60*24*365))