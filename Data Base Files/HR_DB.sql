

CREATE DATABASE HR_DB;


USE HR_DB;



CREATE TABLE EducationLevel (
    EducationLevelID INT NOT NULL,
    EducationLevel   NVARCHAR(100) NOT NULL,
    CONSTRAINT EducationLevel_PK PRIMARY KEY (EducationLevelID)
);




CREATE TABLE RatingLevel (
    RatingID    INT NOT NULL,
    RatingLevel NVARCHAR(100) NOT NULL,
    CONSTRAINT RatingLevel_PK PRIMARY KEY (RatingID)
);




CREATE TABLE SatisfiedLevel (
    SatisfactionID INT NOT NULL,
    SatisfiedLevel NVARCHAR(100) NOT NULL,
    CONSTRAINT SatisfiedLevel_PK PRIMARY KEY (SatisfactionID)
);




CREATE TABLE Employee (
    EmployeeID               NVARCHAR(50)  NOT NULL,
    FirstName                NVARCHAR(100) NOT NULL,
    LastName                 NVARCHAR(100) NOT NULL,
    Gender                   NVARCHAR(50)  NOT NULL,
    Age                      INT           NOT NULL,
    BusinessTravel           NVARCHAR(100) NOT NULL,
    Department               NVARCHAR(100) NOT NULL,
    DistanceFromHome_KM      INT           NOT NULL,
    State                    NVARCHAR(100) NOT NULL,
    Ethnicity                NVARCHAR(100) NOT NULL,
    Education                INT           NOT NULL,
    EducationField           NVARCHAR(100) NOT NULL,
    JobRole                  NVARCHAR(100) NOT NULL,
    MaritalStatus            NVARCHAR(50)  NOT NULL,
    Salary                   INT           NOT NULL,
    StockOptionLevel         INT           NOT NULL,
    OverTime                 NVARCHAR(20)  NOT NULL,
    HireDate                 DATE          NOT NULL,
    Attrition                NVARCHAR(20)  NOT NULL,
    YearsAtCompany           INT           NOT NULL,
    YearsInMostRecentRole    INT           NOT NULL,
    YearsSinceLastPromotion  INT           NOT NULL,
    YearsWithCurrManager     INT           NOT NULL,
    CONSTRAINT Employee_PK PRIMARY KEY (EmployeeID),
    CONSTRAINT Employee_EducationLevel_FK FOREIGN KEY (Education) REFERENCES EducationLevel (EducationLevelID)
);




CREATE TABLE PerformanceRating (
    PerformanceID            NVARCHAR(50) NOT NULL,
    EmployeeID               NVARCHAR(50) NOT NULL,
    ReviewDate               DATE         NOT NULL,
    EnvironmentSatisfaction  INT          NOT NULL,
    JobSatisfaction          INT          NOT NULL,
    RelationshipSatisfaction INT          NOT NULL,
    WorkLifeBalance          INT          NOT NULL,
    SelfRating               INT          NOT NULL,
    ManagerRating            INT          NOT NULL,
    TrainingOpportunitiesWithinYear INT NULL,
    TrainingOpportunitiesTaken     INT NULL,
    CONSTRAINT PerformanceRating_PK PRIMARY KEY (PerformanceID),
    CONSTRAINT PerformanceRating_Employee_FK FOREIGN KEY (EmployeeID) REFERENCES Employee (EmployeeID),
    CONSTRAINT PerformanceRating_EnvironmentSatisfaction_FK FOREIGN KEY (EnvironmentSatisfaction) REFERENCES SatisfiedLevel (SatisfactionID),
    CONSTRAINT PerformanceRating_JobSatisfaction_FK FOREIGN KEY (JobSatisfaction) REFERENCES SatisfiedLevel (SatisfactionID),
    CONSTRAINT PerformanceRating_RelationshipSatisfaction_FK FOREIGN KEY (RelationshipSatisfaction) REFERENCES SatisfiedLevel (SatisfactionID),
    CONSTRAINT PerformanceRating_WorkLifeBalance_FK FOREIGN KEY (WorkLifeBalance) REFERENCES SatisfiedLevel (SatisfactionID),
    CONSTRAINT PerformanceRating_SelfRating_FK FOREIGN KEY (SelfRating) REFERENCES RatingLevel (RatingID),
    CONSTRAINT PerformanceRating_ManagerRating_FK FOREIGN KEY (ManagerRating) REFERENCES RatingLevel (RatingID)
);




INSERT INTO EducationLevel (EducationLevelID, EducationLevel)
SELECT DISTINCT EducationLevelID, EducationLevel
FROM RawEducationLevel;


INSERT INTO RatingLevel (RatingID, RatingLevel)
SELECT DISTINCT RatingID, RatingLevel
FROM RawRatingLevel;



INSERT INTO SatisfiedLevel (SatisfactionID, SatisfiedLevel)
SELECT DISTINCT SatisfactionID, SatisfactionLevel
FROM RawSatisfiedLevel;




INSERT INTO Employee (
    EmployeeID,
    FirstName,
    LastName,
    Gender,
    Age,
    BusinessTravel,
    Department,
    DistanceFromHome_KM,
    State,
    Ethnicity,
    Education,
    EducationField,
    JobRole,
    MaritalStatus,
    Salary,
    StockOptionLevel,
    OverTime,
    HireDate,
    Attrition,
    YearsAtCompany,
    YearsInMostRecentRole,
    YearsSinceLastPromotion,
    YearsWithCurrManager
)
SELECT
    EmployeeID,
    FirstName,
    LastName,
    Gender,
    Age,
    BusinessTravel,
    Department,
    DistanceFromHome_KM,
    State,
    Ethnicity,
    Education,
    EducationField,
    JobRole,
    MaritalStatus,
    Salary,
    StockOptionLevel,
    OverTime,
    HireDate,
    Attrition,
    YearsAtCompany,
    YearsInMostRecentRole,
    YearsSinceLastPromotion,
    YearsWithCurrManager
FROM RawEmployee;



INSERT INTO PerformanceRating (
    PerformanceID, EmployeeID, ReviewDate,
    EnvironmentSatisfaction, JobSatisfaction, RelationshipSatisfaction,
    TrainingOpportunitiesWithinYear, TrainingOpportunitiesTaken,
    WorkLifeBalance, SelfRating, ManagerRating
)
SELECT
    PerformanceID, EmployeeID, ReviewDate,
    EnvironmentSatisfaction, JobSatisfaction, RelationshipSatisfaction,
    TrainingOpportunitiesWithinYear, TrainingOpportunitiesTaken,
    WorkLifeBalance, SelfRating, ManagerRating
FROM RawPerformanceRating;






SELECT COUNT(*) AS TotalRows FROM PerformanceRating;

SELECT COUNT(*) AS TotalRows FROM EducationLevel;

SELECT COUNT(*) AS TotalRows FROM Employee;

SELECT COUNT(*) AS TotalRows FROM SatisfiedLevel;

SELECT COUNT(*) AS TotalRows FROM RatingLevel;

SELECT COUNT(*) AS TotalRows FROM RawEmployee;
SELECT COUNT(*) AS TotalRows FROM RawPerformanceRating;




SELECT
    COUNT(DISTINCT EmployeeID) AS EmployeesWithRatings,
    COUNT(*) AS TotalValidRatings
FROM PerformanceRating;




