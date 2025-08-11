use Book_Store
go

alter PROCEDURE [dbo].[GetPublisherList]
@pageIndex int = 0,
@pageSize int = 25
AS
BEGIN
SET NOCOUNT ON;

	DECLARE @startRow INT = (@pageIndex - 1) * @pageSize
    DECLARE @endRow INT = @startRow + @pageSize
	declare @strNameUnSign nvarchar(max)
	declare @TotalRow int =(select count(IdPub)
							from Publisher)

select * from (
	SELECT @TotalRow as "TotalRow" , ROW_NUMBER() over(order by (IdPub) desc) as RowNumber, *
	from Publisher)result
where RowNumber > @startRow and RowNumber <= @endRow
order by RowNumber ASC

END

EXEC [dbo].[GetPublisherList]
@pageIndex=1,
@pageSize=10