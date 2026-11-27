/*
Exercise: Support Team Ticket Analysis

Business requirement:
Prepare a report showing each support team's:
1. Total tickets received.
2. Number of resolved tickets.

All support teams must appear, including teams with zero tickets.

Practice setup:
The following sample tables and records are provided to make the exercise executable in SQL Server.
*/

CREATE TABLE SupportTeams
(
    TeamID INT PRIMARY KEY,
    TeamName VARCHAR(100) NOT NULL
);

CREATE TABLE SupportTickets
(
    TicketID INT PRIMARY KEY,
    TeamID INT NOT NULL,
    TicketStatus VARCHAR(30) NOT NULL,
    FOREIGN KEY (TeamID) REFERENCES SupportTeams(TeamID)
);

INSERT INTO SupportTeams (TeamID, TeamName)
VALUES
(1, 'Technical Support'),
(2, 'Billing'),
(3, 'Customer Service'),
(4, 'Account Management');

INSERT INTO SupportTickets (TicketID, TeamID, TicketStatus)
VALUES
(201, 1, 'Resolved'),
(202, 1, 'Pending'),
(203, 1, 'Resolved'),
(204, 2, 'Resolved'),
(205, 2, 'Pending'),
(206, 3, 'Resolved'),
(207, 3, 'Resolved');


/*
Reporting query:
The query below was independently written as a SQL practice exercise.
*/

WITH TeamTicketStats AS
(
    SELECT TeamID, COUNT(TicketID) AS TotalTickets
    FROM SupportTickets
    GROUP BY TeamID
),
ResolvedTicketStats AS
(
    SELECT TeamID, COUNT(TicketID) AS ResolvedTickets
    FROM SupportTickets
    WHERE TicketStatus = 'Resolved'
    GROUP BY TeamID
)
SELECT
    s.TeamName,
    ISNULL(tt.TotalTickets, 0) AS TotalTickets,
    ISNULL(rt.ResolvedTickets, 0) AS ResolvedTickets
FROM SupportTeams s
LEFT JOIN TeamTicketStats tt
    ON tt.TeamID = s.TeamID
LEFT JOIN ResolvedTicketStats rt
    ON rt.TeamID = s.TeamID;


/*
Expected result:

TeamName             TotalTickets    ResolvedTickets
Technical Support    3               2
Billing              2               1
Customer Service     2               2
Account Management   0               0
*/

