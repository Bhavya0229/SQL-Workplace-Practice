/*
==========================================================
Exercise 04: Equipment Maintenance Performance Report
Topic: CTEs, Conditional Aggregation and Calculated Percentages
Tool: Microsoft SQL Server
==========================================================

BUSINESS SCENARIO:
A company manages maintenance requests across multiple
facilities. The operations management team wants to monitor
maintenance workload and understand how effectively
maintenance requests are being completed.

BUSINESS REQUIREMENTS:
Prepare a facility-wise maintenance performance report
showing:

1. Total number of maintenance requests.
2. Number of completed requests.
3. Number of open requests.
4. Number of requests currently on hold.
5. Completion percentage.

COMPLETION PERCENTAGE:
(Number of Completed Requests / Total Requests) * 100

ADDITIONAL REQUIREMENTS:
- Include all facilities, even if they have no maintenance requests.
- Use a CTE to calculate facility-wise maintenance statistics.
- Use conditional aggregation to count requests by status.
- Use LEFT JOIN to retain all facilities.
- Use ISNULL() to display 0 instead of NULL for missing counts.
- Use CAST() to calculate the percentage with decimal precision.
- Use NULLIF() to prevent division-by-zero errors.
- Display 0 for the completion percentage when a facility has no requests.

==========================================================
SQL QUERY
==========================================================
*/

WITH MaintenanceStats AS 
(
select FacilityID,COUNT(RequestID) as TotalRequests,
SUM(CASE when RequestStatus = 'Completed' then 1 else 0 end) as CompletedRequests,
SUM(CASE when RequestStatus = 'Open' then 1 else 0 end) as OpenRequests,
SUM(CASE when RequestStatus = 'On Hold' then 1 else 0 end) as OnHoldRequests 
from MaintenanceRequests
group by FacilityID
)
select f.FacilityName,ISNULL(ms.TotalRequests,0) as TotalRequests,ISNULL(ms.CompletedRequests,0) as CompletedRequests,
ISNULL(ms.OpenRequests,0) as OpenRequests,ISNULL(ms.OnHoldRequests,0) as OnHoldRequests,
ISNULL(CAST(ms.CompletedRequests AS DECIMAL(10,2))/NULLIF(ms.TotalRequests,0)* 100,0) as CompletionPercentage
from Facilities f
left join MaintenanceStats ms
on ms.FacilityID = f.FacilityID;
