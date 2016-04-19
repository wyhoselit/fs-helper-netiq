-- ================================================
-- Template generated from Template Explorer using:
-- Create Trigger (New Menu).SQL
--
-- Use the Specify Values for Template Parameters 
-- command (Ctrl-Shift-M) to fill in the parameter 
-- values below.
--
-- See additional Create Trigger templates for more
-- examples of different Trigger statements.
--
-- This block of comments will not be included in
-- the definition of the function.
-- ================================================
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE TRIGGER   [dbo].[updateDataHeader] on [dbo].[DataHeader]
   AFTER INSERT
AS 
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for trigger here
INSERT INTO  FSKPI.dbo.DataHeader (DataID, Legend, MachineName,KPName)
SELECT [DataID]
	  , [Legend] +'@'+MachineName as Legend
      ,[MachineName]
      ,[KPName]
  FROM [QDB].[dbo].[ArchiveDataHeader]
where dataid NOT IN (
select Dataid FROM FSKPI.dbo.DataHeader
)
END
GO
