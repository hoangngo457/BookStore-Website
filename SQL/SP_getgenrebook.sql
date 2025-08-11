use Book_Store
go

create PROCEDURE [dbo].[GetGenReBook]--lấy thể loại sách
@pageIndex int = 0,
@pageSize int = 25
AS
BEGIN
SET NOCOUNT ON;

	DECLARE @startRow INT = (@pageIndex - 1) * @pageSize
    DECLARE @endRow INT = @startRow + @pageSize

	declare @TotalRow int =(select count(IdCate)
							from Category)

select * from (
	SELECT @TotalRow as "TotalRow" , ROW_NUMBER() over(order by (IdCate) desc) as RowNumber, *
	from Category)result
where RowNumber > @startRow and RowNumber <= @endRow
order by RowNumber ASC

END

EXEC [dbo].[GetGenReBook]
@pageIndex=1,
@pageSize=10