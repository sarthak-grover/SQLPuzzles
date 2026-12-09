CREATE TABLE Seat
(
    SeatID INT,
    StudentName VARCHAR(50)
);

INSERT INTO Seat VALUES
(1, 'Alice'),
(2, 'Bob'),
(3, 'Charlie'),
(4, 'David'),
(5, 'Eva'),
(6, 'Frank'),
(7, 'George');


select * , isnull(case when Seatid % 2 = 0 then lag(StudentName) over (order by seatid) 
when SeatID % 2 = 1 then lead(StudentName) over (order by seatid) 
end,'') from Seat
