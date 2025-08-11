use Book_Store
go

alter PROCEDURE [dbo].[GetBookList]
@strbook nvarchar(max) ='',
@pageIndex int = 0,
@pageSize int = 25
AS
BEGIN
SET NOCOUNT ON;
 
	DECLARE @startRow INT = (@pageIndex - 1) * @pageSize
    DECLARE @endRow INT = @startRow + @pageSize
	declare @strBookUnSign nvarchar(max)

	declare @TotalRow int =(select count(b.IdBook)
							from Book b 
							left join Category c on c.IdCate = b.IdCate 
							where (
					       		nameBook like N'%' + @strbook + '%'
					       		or nameBook like '%' + @strBookUnSign + '%' 
					       		or @strbook is null or @strBookUnSign = ''))

select * from (
	SELECT @TotalRow as "TotalRow" , ROW_NUMBER() over(order by (b.IdBook) desc) as RowNumber, b.*, c.name
	from Book b
	left join Category c on c.IdCate = b.IdCate 
	where (
		nameBook like N'%' + @strbook + '%'
		or nameBook like '%' + @strBookUnSign + '%' 
		or @strbook is null or @strBookUnSign = ''))result
where RowNumber > @startRow and RowNumber <= @endRow
order by RowNumber ASC

END




create PROCEDURE [dbo].[GetNewBookList]
@pageIndex int = 0,
@pageSize int = 25
AS
BEGIN
SET NOCOUNT ON;

	DECLARE @startRow INT = (@pageIndex - 1) * @pageSize
    DECLARE @endRow INT = @startRow + @pageSize

	declare @TotalRow int =(select count(IdBook)
							from Book)

select * from (
	SELECT @TotalRow as "TotalRow" , ROW_NUMBER() over(order by (IdBook) desc) as RowNumber, *
	from Book)result
where RowNumber > @startRow and RowNumber <= @endRow
order by RowNumber asc

END


create PROCEDURE [dbo].[GetFilterBookList]
@pricefrom float ='',
@priceto float ='',
@genre int ='',
@publisher int ='',
@pageIndex int = 0,
@pageSize int = 25
AS
BEGIN
SET NOCOUNT ON;

	DECLARE @startRow INT = (@pageIndex - 1) * @pageSize
    DECLARE @endRow INT = @startRow + @pageSize

	declare @TotalRow int =(select count(IdBook)
							from Book b
							where (b.IdCate = @genre or @genre ='')
							and (b.IdPub = @publisher or @publisher ='')
							and ( b.price >= @pricefrom or @pricefrom is null or @pricefrom='')
							and( b.price <=@priceto or @priceto is null or @priceto =''))

select * from (
	SELECT @TotalRow as "TotalRow" , ROW_NUMBER() over(order by (IdBook) desc) as RowNumber, b.*
	from Book b
	where ( b.IdCate = @genre or @genre ='')
	and ( b.IdPub = @publisher or @publisher ='')
	and ( b.price >= @pricefrom or @pricefrom is null or @pricefrom='')
	and( b.price <=@priceto or @priceto is null or @priceto ='')
	)result
where RowNumber > @startRow and RowNumber <= @endRow
order by RowNumber ASC

END

EXEC [dbo].[GetFilterBookList]
@genre =1,
@publisher =2

EXEC [dbo].[GetNewBookList]

EXEC [dbo].[GetBookList]
@pageIndex=1,
@pageSize=10

