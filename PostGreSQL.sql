/***** Small collection of useful sanitized references for PostgreSQL  **/

/**** Example of SUBSTRING, takes a 16 charcter, displays it in a more readable fashion with dashes every 4 characters*****/
use [DATABASE_NAME]
SELECT
    "UserId"
    ,"UserName"
    ,SUBSTRING("Code", 1, 4) || '-' || SUBSTRING("Code", 5, 4) || '-' || SUBSTRING("Code", 9, 4) || '-' || SUBSTRING("Code", 13, 4)
    ,"FirstName"
    ,"LastName"
    ,"Email"
FROM public."User"
ORDER BY "UserName"


/****** Simple Case example , substitite repeated values for more easily understood values  ******/
SELECT 
      "CallId"
      ,"UserId" 
      ,"Status"
      ,CASE
			WHEN "Status" = 1 THEN '1-NOT_JOINED'
			WHEN "Status" = 2 THEN '2-JOINED'
  			WHEN "Status" = 3 THEN '3-TIMED_OUT'
			WHEN "Status" = 4 THEN '4-MISSED_NOT_ACK'
  			WHEN "Status"= 5 THEN '5-MISSED_ACK'
			END as StatusAsText
      ,"Joined"
FROM public."Call"
WHERE "UserId" :: text like '%d99eb77%'
--AND "Status" like '%3%'



/****** When one of the columns has json, extract the data for viewing  ******/
Select
detailjson ->'Callid' as call_id,
detailjson ->'Name' as name,
detailjson ->'CountParticipants' as countparticipants,
* from (
SELECT 
	   "AlertId"
	  ,u."UserName"
	  ,a."CreatedOnUtc"
	  ,"AcknowledgedDateUtc"
	  --,"Details"
	  ,Cast("Details" AS JSONb) as detailjson
	  ,d."DeviceId"
  FROM public."Alert" a
  Inner Join public."Device" d on d."DeviceId" = a."RecipientDeviceId" 
  Inner Join public."User" u on u."UserId" = d."UserId"
    --WHERE d."DeviceId" :: text like '%19f%'
    --WHERE u."UserName" :: text like '%007%'
  ORDER BY a."CreatedOnUtc" DESC LIMIT 1000);



