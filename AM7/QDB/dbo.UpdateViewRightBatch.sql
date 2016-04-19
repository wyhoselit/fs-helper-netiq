IF OBJECT_ID ( 'dbo.UpdateViewRightBatch', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateViewRightBatch]
GO


CREATE PROCEDURE [dbo].[UpdateViewRightBatch]
	@cnt int,
    @viewid int,
	@r1 int, @g1 int, @a1 int, @p1 int,
	@r2 int, @g2 int, @a2 int, @p2 int,
	@r3 int, @g3 int, @a3 int, @p3 int,
	@r4 int, @g4 int, @a4 int, @p4 int,
	@r5 int, @g5 int, @a5 int, @p5 int,
	@r6 int, @g6 int, @a6 int, @p6 int,
	@r7 int, @g7 int, @a7 int, @p7 int,
	@r8 int, @g8 int, @a8 int, @p8 int,
	@r9 int, @g9 int, @a9 int, @p9 int,
	@r10 int, @g10 int, @a10 int, @p10 int
WITH ENCRYPTION
AS
IF (@cnt < 1 OR @cnt > 10)
BEGIN
  RAISERROR('UpdateViewRightBatch: invalid cnt %d',18,-1,@cnt)
  RETURN -1
END

exec dbo.UpdateViewRight @r1, @g1, @viewid, @a1, @p1
IF (@cnt > 1)
exec dbo.UpdateViewRight @r2, @g2, @viewid, @a2, @p2
IF (@cnt > 2)
exec dbo.UpdateViewRight @r3, @g3, @viewid, @a3, @p3
IF (@cnt > 3)
exec dbo.UpdateViewRight @r4, @g4, @viewid, @a4, @p4
IF (@cnt > 4)
exec dbo.UpdateViewRight @r5, @g5, @viewid, @a5, @p5
IF (@cnt > 5)
exec dbo.UpdateViewRight @r6, @g6, @viewid, @a6, @p6
IF (@cnt > 6)
exec dbo.UpdateViewRight @r7, @g7, @viewid, @a7, @p7
IF (@cnt > 7)
exec dbo.UpdateViewRight @r8, @g8, @viewid, @a8, @p8
IF (@cnt > 8)
exec dbo.UpdateViewRight @r9, @g9, @viewid, @a9, @p9
IF (@cnt > 9)
exec dbo.UpdateViewRight @r10, @g10, @viewid, @a10, @p10
RETURN 0


GO


