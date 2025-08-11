use Book_Store
go

create PROCEDURE [dbo].[GetOrderList]
@pageIndex int = 0,
@pageSize int = 25
AS
BEGIN
SET NOCOUNT ON;

	DECLARE @startRow INT = (@pageIndex - 1) * @pageSize
    DECLARE @endRow INT = @startRow + @pageSize
	declare @strNameUnSign nvarchar(max)
	declare @TotalRow int =(select count(IdOrder)
							from Orders)

select * from (
	SELECT @TotalRow as "TotalRow" , ROW_NUMBER() over(order by (IdOrder) desc) as RowNumber, *
	from Orders)result
where RowNumber > @startRow and RowNumber <= @endRow
order by RowNumber ASC

END

EXEC [dbo].[GetOrderList]