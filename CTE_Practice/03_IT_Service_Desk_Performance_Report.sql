/*
==========================================================
Exercise 03: IT Service Desk Performance Report
Topic: CTEs and Conditional Aggregation
Tool: Microsoft SQL Server
==========================================================

BUSINESS SCENARIO:
An IT service desk handles service requests from multiple
office locations. The management team wants to understand
the workload and resolution status of requests at each
location.

BUSINESS REQUIREMENTS:
Prepare a location-wise performance report showing:

1. Total number of service requests.
2. Number of resolved requests.
3. Number of open requests.
4. Number of escalated requests.

ADDITIONAL REQUIREMENTS:
- Include all locations, even if they have no service requests.
- Use a CTE to calculate location-wise request statistics.
- Use conditional aggregation to count requests by status.
- Use LEFT JOIN to retain all locations.
- Display 0 instead of NULL for locations without requests.

==========================================================
SQL QUERY
==========================================================
*/

WITH LocationStats AS
(
select LocationID,COUNT(RequestID) as TotalRequests,
SUM(CASE when RequestStatus = 'Resolved' then 1 else 0 end) as ResolvedRequests,
SUM(CASE when RequestStatus = 'Open' then 1 else 0 end) as OpenRequests,
SUM(CASE when RequestStatus = 'Escalated' then 1 else 0 end) as EscalatedRequests
from ServiceRequests
group by LocationID
)
select sl.LocationName,ISNULL(loc.TotalRequests,0) as TotalRequests,
ISNULL(loc.ResolvedRequests,0) as ResolvedRequests,ISNULL(loc.OpenRequests,0) as OpenRequests,
ISNULL(loc.EscalatedRequests,0) as EscalatedRequests
from SupportLocations sl
left join LocationStats loc
on loc.LocationID = sl.LocationID;
