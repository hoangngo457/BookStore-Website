use Book_Store
go

create PROCEDURE [dbo].[GetAllUser]
    @pageIndex INT = 1,  
    @pageSize INT = 25
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @startRow INT = (@pageIndex - 1) * @pageSize
    DECLARE @endRow INT = @startRow + @pageSize

    DECLARE @TotalRow INT = (SELECT COUNT(IdUser) FROM Users)

    SELECT * FROM (
        SELECT 
            @TotalRow AS TotalRow,
            ROW_NUMBER() OVER (ORDER BY IdUser desc) AS RowNumber,
            *
        FROM Users
    ) result
    WHERE RowNumber > @startRow AND RowNumber <= @endRow
    ORDER BY RowNumber ASC
END


EXEC [dbo].[GetAllUser]
@pageIndex =1,
@pageSize=10