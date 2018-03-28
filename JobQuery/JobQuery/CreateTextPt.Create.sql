USE [QDB]
GO

/****** Object:  StoredProcedure [dbo].[CreateTextPt]    Script Date: 2018/3/23 ¤U¤È 03:45:59 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[CreateTextPt]
	@textfield text,
	@textpointerid int OUT
AS
DECLARE @mt int, @now int
EXEC nq_time @mt out
EXEC nq_now @now out
IF (ISNULL(DATALENGTH(@textfield),0) = 0) OR (@textfield IS NULL)
BEGIN
	SELECT @textpointerid = -1	-- meaning it's NULL TEXT column
	RETURN 0
END
INSERT	dbo.TextPt (CreateTime, ModificationTime, TextField)
  VALUES	(@now, @mt, @textfield)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CreateTextPt: insert failed',18,-1)
  RETURN -1
END
SELECT 	@textpointerid = @@IDENTITY
RETURN 0

GO


