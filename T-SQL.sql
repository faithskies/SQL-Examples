/***** Small collection of useful sanitized references for Microsoft T-SQL  **/


/**** Example of SUBSTRING, takes a 16 character, displays it in a more readable fashion with dashes every 4 characters*****/
use [DATABASE_NAME_db]
SELECT TOP (1000) [UserId]
      ,[UserName]
      ,SUBSTRING([Code], 1, 4) + '-' + SUBSTRING([Code], 5, 4) + '-' + SUBSTRING([Code], 9, 4) + '-' + SUBSTRING([Code], 13, 4)
      ,[FirstName]
      ,[LastName]
    FROM [User]
    ORDER BY [UserName];


 /****** Example of simple Inner Join ******/ 
use [DATABASE_NAME]
 SELECT TOP (1000) 
    u.[UserName]
	,[OS]
	,d.[UserId]
	,[DeviceId]
  FROM [Device] d
  Inner Join [User] u on u.[UserId] = d.[UserId] 
  ORDER BY [UserName];


/****** Example of an InnerJoin on 3 tables******/
use [DATABASE_NAME_db]
SELECT TOP (1000) 
    gm.[GroupId]
	,g.[Name]
	,[UserName]
    ,gm.[UserId]
  FROM [GroupMember] gm
  Inner Join [User] u on u.[UserId] = gm.[UserId]
  Inner Join [Group] g on gm.[GroupId] = g.[GroupId]
  -- WHERE u.[UserName] like '%faith%' and g.[Name] IS NULL 
  ORDER BY g.[Name];


/**** Example of an InnerJoin on 4 tables *****/
use [DATABASE_NAME]
SELECT TOP (1000) 
    gm.[GroupId]
    ,g.[Name]
    ,[UserName]
    ,gm.[UserId]
    ,d.[DeviceId]
    FROM [GroupMember] gm

  Inner Join [User] u on u.[UserId] = gm.[UserId]
  Inner Join [Group] g on gm.[GroupId] = g.[GroupId]
  Inner Join  [Device] d on u.[UserId] = d.[UserId]
  --WHERE g.[Name] like '%Group%'=20
  ORDER BY g.[Name];

/**** The MIN() function returns the smallest value of the selected column. *****/
SELECT 
    MIN([Price])
FROM Products;

/**** The MAX() function returns the largest value of the selected column. *****/
SELECT 
    MAX([Price])
FROM Products;



