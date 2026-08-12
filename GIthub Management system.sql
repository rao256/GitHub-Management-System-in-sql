--
-- ===================================================================
--                   GITHUB REPOSITORY MANAGEMENT SYSTEM
--===================================================================
create database github_management_system_4
use github_management_system_4
-- table 1
create table usersx(
    userID INT identity PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    bio VARCHAR(255),
    profilePicture VARCHAR(255),
    joinDate DATETIME DEFAULT GETDATE()
);
-- table 2
create table  repositories (
    repoID INT identity(101,1) PRIMARY KEY,
    ownerID INT,
    repoName VARCHAR(100),
    description VARCHAR(255),
    visibility VARCHAR(20),
   like_count  int default 0,
    createdDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (ownerID) REFERENCES Users(userID)
);
ALTER TABLE repositories
ADD CONSTRAINT chk_visibility
CHECK (visibility IN ('Public','Private'));


-- view kis kis ny view kia ha 
-- table 3
CREATE TABLE starred (   
    starID INT identity PRIMARY KEY,  
    repoID INT,
    userID INT,    
    starredAt DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (repoID)   REFERENCES repositories(repoID),
    FOREIGN KEY (userID)   REFERENCES users(userID)
);
-- table 4
create table  followers (
    FollowerID INT,
    FollowingID INT,
    FollowDate DATETIME DEFAULT GETDATE(),
    PRIMARY KEY (FollowerID, FollowingID),
    FOREIGN KEY (FollowerID) REFERENCES Users(userID),
    FOREIGN KEY (FollowingID) REFERENCES Users(userID)
);
-- table 5
create table like_table(
repo_of INT,
repo_id int,
liked_by INT,
likeDate DATETIME DEFAULT GETDATE(),
PRIMARY KEY (repo_of, liked_by),
FOREIGN KEY (liked_by) REFERENCES users(userID),
FOREIGN KEY (repo_of) REFERENCES users(userID)
);
-- table 6
CREATE TABLE repositorytopics (
    topicID INT IDENTITY PRIMARY KEY,
    repoID INT,
    topicName VARCHAR(50),
    FOREIGN KEY (repoID) REFERENCES repositories(repoID)
);
-- table 7
CREATE TABLE role (
    roleID INT identity PRIMARY KEY,
    roleName VARCHAR(20)
);
ALTER TABLE role
ADD CONSTRAINT chk_role
CHECK (roleName IN ('Owner','Editor','Viewer'));
-- table 8
CREATE TABLE collaborators
(
    repoID INT not null,
    ruserID INT not null,
    roleID INT not null,
    PRIMARY KEY (repoID, ruserID),
    FOREIGN KEY (repoID)REFERENCES repositories(repoID),
    FOREIGN KEY (ruserID)REFERENCES users(userID),
    FOREIGN KEY (roleID)REFERENCES role(roleID)
);
drop table collaborator   -- drop kia pehly primary key  set ni ki thi ab lagai haa bana kr 
ALTER TABLE collaborator
ADD PRIMARY KEY(repoID,ruserID);
select  * from collaborator
-- table 9
CREATE TABLE Branches (
    BranchID INT identity PRIMARY KEY,
    RepoID INT,
    BranchName VARCHAR(50),
    CreatedBy INT,
    CreatedDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (RepoID) REFERENCES repositories(repoID),
    FOREIGN KEY (CreatedBy) REFERENCES users(userID)
);


-- table 10
CREATE TABLE Commits (
    CommitID INT identity  PRIMARY KEY,
    BranchID INT,
    UserID INT,
    CommitMessage VARCHAR(255),
    CommitDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID),
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);
-- table 11
CREATE TABLE PullRequests (
    PRID INT identity PRIMARY KEY,
    RepoID INT,
    SourceBranchID INT,
    TargetBranchID INT,
    CreatedBy INT,
    Status VARCHAR(20),
    CreatedDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (RepoID) REFERENCES repositories(repoID),
    FOREIGN KEY (SourceBranchID) REFERENCES Branches(BranchID),
    FOREIGN KEY (TargetBranchID) REFERENCES Branches(BranchID),
    FOREIGN KEY (CreatedBy) REFERENCES Users(UserID)
);
-- table 12
CREATE TABLE PullRequestReview (
    ReviewID INT identity  PRIMARY KEY,
    PRID INT,
    ReviewerID INT,
    Comment VARCHAR(255),
    Status VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (PRID) REFERENCES PullRequests(PRID),
    FOREIGN KEY (ReviewerID) REFERENCES users(userID)
);
drop table PullRequestReview
exec showpullrequestreview
-- table 13
CREATE TABLE ActivityLogs (
    LogID INT   ,
    UserID INT,
    ActionType VARCHAR(50),
    Description VARCHAR(255),
    ActionDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (UserID) REFERENCES users(userID)
);
drop table ActivityLogs
-- table 14
CREATE TABLE Forks
(
    ForkID INT IDENTITY PRIMARY KEY,
    OriginalRepoID INT,
    ForkedBy INT,
    ForkDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (OriginalRepoID) REFERENCES repositories(repoID),
    FOREIGN KEY (ForkedBy) REFERENCES users(userID)
);
--------------------------- TAABLE COMPPLETED   
-- USERS
INSERT INTO users 
( username, email, password, bio, profilePicture)
VALUES
('hassan','hassan@gmail.com','pass123','C++ Developer','hassan.jpg'),
('ali','ali@gmail.com','ali123','Web Developer','ali.jpg'),
('ahmed','ahmed@gmail.com','ahmed123','Python Expert','ahmed.jpg'),
('zain','zain@gmail.com','zain123','Java Programmer','zain.jpg'),
('usman','usman@gmail.com','usman123','AI Enthusiast','usman.jpg');
INSERT INTO users
(username, email, password, bio, profilePicture)
VALUES
('ayesha','ayesha@gmail.com','ayesha123','Frontend Developer','ayesha.jpg'),
('fatima','fatima@gmail.com','fatima123','UI Designer','fatima.jpg'),
('hamza','hamza@gmail.com','hamza123','Backend Developer','hamza.jpg'),
('sara','sara@gmail.com','sara123','Mobile Developer','sara.jpg'),
('bilal','bilal@gmail.com','bilal123','Database Expert','bilal.jpg'),
('maryam','maryam@gmail.com','maryam123','Software Engineer','maryam.jpg'),
('taha','taha@gmail.com','taha123','Cloud Engineer','taha.jpg'),
('hina','hina@gmail.com','hina123','QA Engineer','hina.jpg'),
('abdullah','abdullah@gmail.com','abdullah123','DevOps Engineer','abdullah.jpg'),
('daniyal','daniyal@gmail.com','daniyal123','Full Stack Developer','daniyal.jpg');

-- FOLLOWERS
INSERT INTO followers
(FollowerID, FollowingID)
VALUES
(1,2),
(2,3),
(3,1),
(4,5),
(5,1);

exec showusers
select * from followers

INSERT INTO followers (FollowerID, FollowingID)
VALUES
(6,7), (7,8), (8,9), (9,10), (10,11),
(11,12), (12,13), (13,14), (14,15), (15,1);

-- REPOSITORIES
INSERT INTO repositories
(ownerID, repoName, description, visibility)
VALUES
(1,'WeatherApp','Weather Forecast System','Public'),
(2,'ChatSystem','Realtime Chat App','Private'),
(3,'AIProject','Machine Learning Project','Public'),
(4,'BankMS','Bank Management System','Private'),
(5,'PortfolioSite','Personal Portfolio Website','Public');
INSERT INTO repositories
(ownerID, repoName, description, visibility)
VALUES
(6,'FoodDelivery','Food Ordering System','Public'),
(7,'ExpenseTracker','Track Daily Expenses','Private'),
(8,'HospitalMS','Hospital Management System','Public'),
(9,'InventorySystem','Inventory Tracking','Private'),
(10,'OnlineExam','Online Examination Portal','Public'),
(11,'TaskManager','Task Tracking Application','Public'),
(12,'MovieRecommendation','AI Movie Recommendation','Private'),
(13,'StudentPortal','University Student Portal','Public'),
(14,'ECommerceStore','Online Shopping Website','Public'),
(15,'ChatApplication','Real Time Chat System','Private');



-- REPOSITORY TOPICS
INSERT INTO repositorytopics
(repoID,topicName)
VALUES
(101,'C++'),
(102,'NodeJS'),
(103,'Machine Learning'),
(104,'Java'),
(105,'HTML CSS');
exec showrepositorytopics


-- ROLES
INSERT INTO role
(roleName)
VALUES
('Owner'),
('Editor'),
('Viewer')


-- COLLABORATORS
INSERT INTO collaborators
(repoID, ruserID, roleID)
VALUES
(101,2,2),
(101,3,3),
(102,1,2),
(103,5,3),
(104,2,1);
exec showcollaborators
exec showcollaborators
exec showrepositories
INSERT INTO collaborators
(repoID, ruserID, roleID)
VALUES
(105,6,1),
(106,7,3),
(107,8,2),
(108,9,3),
(109,10,1),
(110,11,2),
(111,12,3),
(112,13,2),
(113,14,2),
(114,15,2);
INSERT INTO Branches (RepoID, BranchName, CreatedBy)
VALUES
(101, 'main', 1),
(101, 'feature-login', 2),
(102, 'develop', 1);

INSERT INTO starred (repoID, userID) VALUES
(101,2), (101,3), (102,1), (103,4), (104,5),
(105,6), (106,7), (107,8), (108,9), (109,10),
(110,11), (111,12), (112,13), (113,14), (114,15);

    INSERT INTO like_table (repo_of, repo_id, liked_by) VALUES
    (1, 101, 2), (2, 102, 3), (3, 103, 4), (4, 104, 5), (5, 105, 6),
    (6, 106, 7), (7, 107, 8), (8, 108, 9), (9, 109, 10), (10, 110, 11),
    (11, 111, 12), (12, 112, 13), (13, 113, 14), (14, 114, 15), (15, 115, 1);

    INSERT INTO repositorytopics (repoID, languageUSe) VALUES
(106,'JavaScript'), (107,'Django'), (108,'Flutter'), (109,'React Native'), (110,'T-SQL'),
(111,'Spring Boot'), (112,'Python Data Science'), (113,'Core PHP'), (114,'TailwindCSS'), (115,'Docker Infra');
-- is mie iissue ha
INSERT INTO Branches (RepoID, BranchName, CreatedBy) VALUES
(103, 'patch-security', 3), (104, 'release-v1', 4), (105, 'main-trunk', 5), 
(106, 'hotfix-api', 6), (107, 'ui-refactor', 7), (108, 'db-migration', 8), 
(109, 'analytics-dev', 9), (110, 'auth-service', 10), (111, 'cron-jobs', 11), 
(112, 'model-training', 12), (113, 'payment-gateway', 13), (114, 'docker-build', 14);
exec showbranches
-- COMMITS
INSERT INTO Commits
(BranchID, UserID, CommitMessage)
VALUES
(1,1,'Initial Commit'),
(1,2,'Added Login Feature'),
(2,2,'Fixed Chat Bug'),
(2,3,'Added AI Model'),
(3,4,'Database Connection Added');
INSERT INTO Commits (BranchID, UserID, CommitMessage) VALUES
(1,3,'Wrote custom verification routines'), 
(2,4,'Integrated database testing scripts'), 
(3,5,'Merged layout design modules'),
(4,6,'Patched analytical security layer'), 
(5,7,'Configured interface controllers'), 
(6,8,'Optimized operational pipeline logic'),
(7,9,'Refactored execution parameters'), 
(8,10,'Updated base storage components'), 
(9,11,'Fixed system rendering errors'),
(10,12,'Formatted structural schema logs');
select * from Commits
select * from Branches
select * from users

-- PULL REQUESTS
INSERT INTO PullRequests
( RepoID, SourceBranchID, TargetBranchID, CreatedBy, Status)
VALUES
(101,1,2,2,'Open'),
(102,3,3,2,'Merged'),
(103,2,1,3,'Approved'),
(104,3,2,4,'Closed'),
(101,3,1,3,'Open');
INSERT INTO PullRequests (RepoID, SourceBranchID, TargetBranchID, CreatedBy, Status) VALUES
(105, 4, 1, 5, 'Open'), 
(106, 5, 2, 6, 'Merged'), 
(107, 6, 3, 7, 'Approved'),
(108, 7, 1, 8, 'Closed'), 
(109, 8, 2, 9, 'Open'), 
(110, 9, 3, 10, 'Merged'),
(111, 10, 1, 11, 'Approved'), 
(112, 11, 2, 12, 'Closed'), 
(113, 12, 3, 13, 'Open'),
(114, 13, 1, 14, 'Merged');

select * from PullRequests
exec showPullRequestReview
-- PULL REQUEST REVIEW
INSERT INTO PullRequestReview
( PRID, ReviewerID, Comment, Status)
VALUES
(4,1,'Code looks good','Approved'),
(5,3,'Need some fixes','Changes Requested'),
(6,2,'Excellent work','Approved'),
(7,5,'Close this PR','Rejected'),
(8,1,'Add validation','Pending')

INSERT INTO Forks (OriginalRepoID, ForkedBy) VALUES
(101,2), (101,3), (102,4), (103,5), (104,6),
(105,7), (106,8), (107,9), (108,10), (109,11),
(110,12), (111,13), (112,14), (113,15), (114,1);
select * from users
select * from PullRequests

CREATE PROCEDURE showusers
AS
BEGIN

   SELECT * FROM Users

END
go
CREATE PROCEDURE showForks
AS
BEGIN

   SELECT * FROM Forks

END
go

CREATE PROCEDURE showrepositories
AS
BEGIN

   SELECT * FROM repositories

END

CREATE PROCEDURE showstarred
AS
BEGIN

   SELECT * FROM starred
END
go
CREATE PROCEDURE showlikes
AS
BEGIN

   SELECT * FROM like_table
END
go

CREATE PROCEDURE showrepositorytopics
AS
BEGIN

   SELECT * FROM repositorytopics

END
go

CREATE PROCEDURE showfollowers
AS
BEGIN

   SELECT * FROM followers

END
go

CREATE PROCEDURE showroles
AS
BEGIN

    SELECT * FROM role

END
go


CREATE PROCEDURE showcollaborators
AS
BEGIN

    SELECT * FROM collaborators

END

drop procedure showcollaborators

CREATE PROCEDURE showbranches
AS
BEGIN

    SELECT * FROM branches

END
go

CREATE PROCEDURE showcommits
AS
BEGIN

    SELECT * FROM commits

END
go

CREATE PROCEDURE showpullrequests
AS
BEGIN

    SELECT * FROM PullRequests

END
go


CREATE PROCEDURE showpullrequestreview
AS
BEGIN

    SELECT * FROM PullRequestReview

END
go

CREATE PROCEDURE showactivitylogs
AS
BEGIN

    SELECT * FROM ActivityLogs

END
go
CREATE PROCEDURE showstarred
AS
BEGIN

    SELECT * FROM starred

END

-------------------------------------------------------------
--                     TRIGGERS
-------------------------------------------------------------


-- for repository issy automatically activity log mei chly jaye ga action
exec showrepositories
exec showactivitylogs
exec showrepositorytopics
-- trigger 1
CREATE TRIGGER trigger_for_repositories
ON repositories
AFTER INSERT
AS
BEGIN
    INSERT INTO ActivityLogs
    (LogID, UserID, ActionType, Description)
SELECT
        i.repoID,
        i.ownerID,
        'repository is created',
        'Created Repository: ' + i.repoName

    FROM inserted i
END
go
-- for commit issy automatically activity log mei chly jaye ga action k kya commit kia ha 
exec showcommits
exec showactivitylogs
CREATE TRIGGER trg_commit_insert
ON commits
AFTER INSERT
AS
BEGIN
    INSERT INTO ActivityLogs
    (LogID, UserID, ActionType, Description)

    SELECT
        CommitID + 100,
        UserID,
        'COMMIT',
        'Commit Added: ' + CommitMessage
    FROM inserted
END
go

-- new profile user ki bany gy history mie ajay  ga activity log table mei 
-- for user trigger
CREATE TRIGGER trigger_user_insert
ON users
after  INSERT
AS
BEGIN
    INSERT INTO ActivityLogs
    (LogID, UserID, ActionType, Description)
    SELECT
        userID+200,
        UserID,
        'new profile created',
        'new user added on Github: '
    FROM inserted
END


drop trigger trigger_user_insert
INSERT INTO users 
( username, email, password, bio, profilePicture)
VALUES
('karam','karam@gmail.com','pass223','C++ Developer','z.jpg')

exec showusers
exec showactivitylogs

drop  trigger trigger_user_insert
-- follow kis ny kb kia kis ko 
CREATE TRIGGER trg_follow_insert
ON followers
AFTER INSERT
AS
BEGIN
    INSERT INTO ActivityLogs
    (LogID, UserID, ActionType, Description)
    SELECT
        FollowerID + 2000,
        FollowerID,
        'new follower added',
        'Started Following User ID: ' + cast(FollowingID as varchar)

    FROM inserted
END
exec showactivitylogs
-- column ka name change kia ha topicName sy--> Language use ye zayda suitable tha
alter table repositorytopics
ADD languageUSe VARCHAR(50) NULL;

UPDATE repositorytopics 
SET languageUSe = topicName;

alter table repositorytopics
drop column topicName

-- repository ka new topic add krna ho k liya use 
exec showrepositorytopics
exec showactivitylogs
CREATE TRIGGER trg_topic_insert
ON repositorytopics
AFTER INSERT
AS
BEGIN
    INSERT INTO ActivityLogs
    (LogID, UserID, ActionType, Description)
    SELECT
        topicID + 300,
        r.ownerID,
        'added a new topic for repository',
        'topic added is : ' + i.languageUSe
    FROM inserted i
    JOIN repositories r
    ON i.repoID = r.repoID
END
-- koi new role add krna ho to sth hi activity mei save hojayga 

CREATE TRIGGER trg_role_insert
ON role
AFTER INSERT
AS
BEGIN   
    INSERT INTO ActivityLogs
    (LogID, UserID, ActionType, Description)

    SELECT
        roleID + 400,
          null,
        'new role created',
        'role is : ' + roleName

    FROM inserted

END
exec showroles
exec showactivitylogs

CREATE TRIGGER trg_branch_delete
ON Branches
AFTER DELETE
AS
BEGIN
    INSERT INTO ActivityLogs
    (
        LogID,
        UserID,
        ActionType,
        Description
    )
    SELECT
        BranchID + 5000,
        CreatedBy,
        'Branch Deleted',
        'Deleted Branch : ' + BranchName

    FROM deleted;

END
GO
-- collaborator agr add kia sth uski history aye gy 
drop TRIGGER trg_collaborator_insert
CREATE TRIGGER trg_collaborator_insert
ON collaborators
AFTER INSERT
AS
BEGIN

    INSERT INTO ActivityLogs
    (LogID, UserID, ActionType, Description)

    SELECT
        repoID + 500,
        ruserID,
        'collaborator added with role:'+ CAST(roleID AS VARCHAR),
        'Added As Collaborator To Repo ID: ' + CAST(repoID AS VARCHAR)

    FROM inserted
END

CREATE TRIGGER trg_pr_insert
ON PullRequests
AFTER INSERT
AS
BEGIN

    INSERT INTO ActivityLogs
    (LogID, UserID, ActionType, Description)

    SELECT
        PRID + 700,
        CreatedBy,
        'pull request is sent ',
        'sent  Pull Request ID: ' + CAST(PRID AS VARCHAR)

    FROM inserted

END
exec showpullrequests
exec showpullrequestreview
exec showactivitylogs



CREATE TRIGGER trg_pr_review_insert
ON PullRequestReview
AFTER INSERT
AS
BEGIN

    INSERT INTO ActivityLogs
    (LogID, UserID, ActionType, Description)

    SELECT
        ReviewID + 1900,
        ReviewerID,
        'pull request is reviewed',
        'Reviewed Pull Request ID: ' + CAST(PRID AS VARCHAR)

    FROM inserted

END
drop trigger trg_pr_review_insert
exec showactivitylogs








CREATE TRIGGER trg_starred_insert
ON starred
AFTER INSERT
AS
BEGIN
    INSERT INTO ActivityLogs
    (LogID, UserID, ActionType, Description)

    SELECT
        starID + 1000,
        userID,
        'starred a repository',
        'User ID ' + CAST(userID AS VARCHAR) +
        ' starred Repo ID ' + CAST(repoID AS VARCHAR) 

    FROM inserted;
    PRINT ('somone starred  repository successfully'); 

END
-----------------------------PROCEDURES---------------------------------
------------------------------------------------------------------------
------------------------------------------------------------------------
-- aaik user ki profile mie total kitni repositoires uploaded ha 
CREATE PROCEDURE GetUserRepositoryCount
    @UserID INT
AS
BEGIN
    SELECT ownerID,COUNT(*) AS TotalRepositories
    FROM repositories
    WHERE ownerID = @UserID
    GROUP BY ownerID;

END



CREATE PROCEDURE LikeRepository
    @RepoID INT,
    @UserID INT
AS
BEGIN

    -- Check if repository is PUBLIC
    IF EXISTS (
        SELECT *
        FROM repositories
        WHERE repoID = @RepoID
        AND visibility = 'public'
    )
    BEGIN


        INSERT INTO like_table (repo_of, repo_id, liked_by, likeDate)
        VALUES (@RepoID, @RepoID, @UserID, GETDATE())
         UPDATE repositories
            SET like_count = like_count + 1
            WHERE repoID = @RepoID
            PRINT 'Liked Successfully'

    insert into ActivityLogs(LogID, UserID, ActionType, Description)
    values
    (@RepoID+800,
    @UserID,
    'someone liked your repository having id:'+ cast(@RepoID as varchar),
    'hey!you got a good impression')
    END
    ELSE
    BEGIN
        PRINT 'Error: Only PUBLIC repositories can be liked'
        end;

END

CREATE TRIGGER trg_update_repo
ON repositories
AFTER UPDATE
AS
BEGIN

    INSERT INTO ActivityLogs
    (
        LogID,
        UserID,
        ActionType,
        Description
    )

    SELECT
        repoID + 9000,
        ownerID,
        'Repository Updated',
        'Repository Updated Successfully'

    FROM inserted;

END
GO
UPDATE repositories
SET description = 'New Description'
WHERE repoID = 101;
exec showactivitylogs
CREATE TRIGGER trg_BranchCreated
ON Branches
AFTER INSERT
AS
BEGIN
    INSERT INTO ActivityLogs (LogID,UserID, ActionType, Description)
    SELECT 
    i.CreatedBy+500,
        i.CreatedBy,
        'Branch Created of repository:'+cast(i.RepoID as varchar),
         ' branch name is : '+ i.BranchName

    FROM inserted i;

END;

exec showbranches

exec showactivitylogs



exec showpullrequests
exec showpullrequestreview
exec showcommits
 
 exec showactivitylogs

 exec showrepositories
 -- REPOSITORIES
INSERT INTO repositories
( ownerID, repoName, description, visibility)
VALUES
(1,'currency_convertor','exchange money System','Public')
exec showusers
 -- password ka feature 
CREATE PROCEDURE GetUserDashboard
    @password VARCHAR(100),
    @userID INT
AS
BEGIN
    IF EXISTS (
        SELECT *
        FROM users
        WHERE userID = @userID
        AND password = @password
    )
    BEGIN
        SELECT
            u.userID,
            u.username,
            u.email,
            r.repoID,
            r.repoName,
            r.visibility,
            r.like_count
        FROM users u
        JOIN repositories r
        ON u.userID = r.ownerID
        LEFT JOIN starred s
        ON r.repoID = s.repoID
        WHERE u.userID = @userID
        AND u.password = @password
    END
    ELSE
    BEGIN
        PRINT 'User with this USERID and PASSWORD does not exist'
    END
END

exec showusers
select * from like_table
exec showactivitylogs
insert into like_table(repo_of,repo_id,liked_by )values(
2,106,2)

exec showactivitylogs
exec showusers
exec showrepositories
exec GetUserDashboard  @password='pass121',@userID=1
exec GetUserDashboard  @password='ali123',@userID=2


exec LikeRepository  @RepoID =101,@UserID =1
    CREATE TRIGGER trg_repository_update
ON repositories
AFTER UPDATE
AS
BEGIN
    INSERT INTO ActivityLogs
    (
        LogID,
        UserID,
        ActionType,
        Description
    )
    SELECT
        repoID + 7000,
        ownerID,
        'Repository Updated',
        'Repository "' + repoName + '" information updated'
    FROM inserted;

END
GO
UPDATE repositories
SET description = 'Updated Weather Forecast System'
WHERE repoID = 101;
exec showrepositories
CREATE TRIGGER trg_Like
ON like_table
AFTER INSERT
AS
BEGIN

    UPDATE repositories
    SET like_count = like_count + 1
    FROM repositories r
    INNER JOIN inserted i
    ON r.repoID = i.repo_id;
END


exec showrepositories
insert into repositories (repoID,ownerID,repoName,description,visibility)values(
107,2,'shopping store','to shop clothes','public')

exec showroles
exec showcollaborators
exec showpullrequests
exec showpullrequestreview
exec showbranches
exec showcommits
exec showactivitylogs
-- jesy hi koi new repository bny gy  uski main branch by default bn jaye  gy branches waly table mei or activity log mei data bhi ajay ga uska 
create trigger newbranch 
on repositories
after insert 
as begin
 INSERT INTO Branches (RepoID, BranchName, CreatedBy)
    SELECT
        i.repoID,
        'main',
        i.ownerID
    FROM inserted i;
    
    end

    exec showpullrequests
    exec showpullrequestreview
    
  


   exec showstarred
   exec showrepositories
   -- agr koi apki profile ko stare krta to apko msg aye ga phr 
   insert into starred(repoID,userID) values(101,1)

   exec showactivitylogs
   drop PROCEDURE CreatePullRequest
   CREATE PROCEDURE CreatePullRequest
(
    @RepoID INT,
    @SourceBranchID INT,
    @TargetBranchID INT,
    @UserID INT
)
AS
BEGIN

    IF EXISTS
    (
        SELECT *
        FROM collaborators c
        JOIN role r ON c.roleID = r.roleID
        WHERE c.repoID = @RepoID
        AND c.ruserID = @UserID
        AND r.roleName ='Editor'
    )
    BEGIN

        INSERT INTO PullRequests
        (
            RepoID,
            SourceBranchID,
            TargetBranchID,
            CreatedBy,
            Status
        )
        VALUES
        (
            @RepoID,
            @SourceBranchID,
            @TargetBranchID,
            @UserID,
            'Open'
        );

        PRINT 'Pull Request Created';

    END
    ELSE
    BEGIN
        PRINT 'Permission Denied';
    END

END
GO

-- review srf us repo ka owner hi kr skta
drop PROCEDURE ReviewPullRequest
CREATE PROCEDURE ReviewPullRequest
(
    @PRID INT,
    @ReviewerID INT,
    @Comment VARCHAR(255),
    @Status VARCHAR(30)
)
AS
BEGIN
    DECLARE @RepoID INT;

    SELECT @RepoID = RepoID
    FROM PullRequests
    WHERE PRID = @PRID;

    IF EXISTS
    (
        SELECT *
        FROM collaborators c
        JOIN role r ON c.roleID = r.roleID
        WHERE c.repoID = @RepoID
        AND c.ruserID = @ReviewerID
        AND r.roleName = 'Owner'
    )
    BEGIN

        INSERT INTO PullRequestReview
        (PRID, ReviewerID, Comment, Status)
        VALUES
        (@PRID, @ReviewerID,@Comment,@Status);

        UPDATE PullRequests
        SET Status = @Status
        WHERE PRID = @PRID;

        PRINT 'PR Reviewed';

    END
    ELSE
    BEGIN
        PRINT 'Only Owner Can Review';
    END

END
GO



   CREATE PROCEDURE MergePullRequest
(
    @PRID INT
)
AS
BEGIN

    IF EXISTS
    (
        SELECT *
        FROM PullRequests
        WHERE PRID = @PRID
        AND Status = 'Approved'
    )
    BEGIN

        UPDATE PullRequests
        SET Status = 'Merged'
        WHERE PRID = @PRID;

        PRINT 'Pull Request Merged Successfully';

    END

    ELSE
    BEGIN

        PRINT 'PR must be Approved before Merge or already merged';

    END

END
GO

EXEC MergePullRequest @PRID = 4;

exec showpullrequests

CREATE TRIGGER trg_PR_Merged
ON PullRequests
AFTER UPDATE
AS
BEGIN

    INSERT INTO ActivityLogs
    (
        LogID,
        UserID,
        ActionType,
        Description
    )

    SELECT
        PRID + 1500,
        CreatedBy,
        'Pull Request Merged',
        'Merged PR ID: ' + CAST(PRID AS VARCHAR)

    FROM inserted

    WHERE Status = 'Merged';

END
GO
select * from Forks;
exec showForks

-- ye procduere fork ka function perform kry ga 
CREATE PROCEDURE ForkRepository1
(
    @OriginalRepoID INT,
    @ForkedBy INT
)
AS
BEGIN

    INSERT INTO repositories ( ownerID, repoName, description, visibility)
    SELECT 
        @ForkedBy,
        repoName + '_Fork',
        description,
        visibility
    FROM repositories
    WHERE repoID = @OriginalRepoID;

    INSERT INTO Forks (OriginalRepoID, ForkedBy)
    VALUES (@OriginalRepoID, @ForkedBy);

    PRINT 'Repository forked successfully';
END
GO
select * from Forks
exec showrepositories
drop procedure ForkRepository1


-- ye activity log mei data dal dei ga as a history 
CREATE TRIGGER trg_ForkRepository
ON Forks
AFTER INSERT
AS
BEGIN

    INSERT INTO ActivityLogs
    (
        LogID,
        UserID,
        ActionType,
        Description
    )

    SELECT
        ForkID + 2000,
        ForkedBy,
        'Repository Forked',
        'Forked Repository ID: '
        + CAST(OriginalRepoID AS VARCHAR)

    FROM inserted;

END
GO






  drop procedure CreateBranch
  -- branch create krny k liye sth check bhi kry ga k editor ya owner hi ho agr viewer hoga to access denied kr dy ga 
CREATE PROCEDURE CreateBranch
(
    @RepoID INT,
    @BranchName VARCHAR(50),
    @UserID INT
)
AS
BEGIN

    IF EXISTS
    (
        SELECT *
        FROM collaborators c
        JOIN role r ON c.roleID = r.roleID
        WHERE c.repoID = @RepoID
        AND c.ruserID = @UserID
        AND r.roleName IN ('Owner','Editor')
    )
    BEGIN

        INSERT INTO Branches
        (RepoID, BranchName, CreatedBy)
        VALUES
        (@RepoID, @BranchName, @UserID);

        PRINT 'Branch Created';

    END
    ELSE
    BEGIN
        PRINT 'Permission Denied';
    END

END
GO
exec showpullrequestreview
exec showpullrequests
-- same wohi k commit bhi srf editor ya owner hi kr ksta ha 
drop PROCEDURE AddCommit
CREATE PROCEDURE AddCommit
(
    @BranchID INT,
    @UserID INT,
    @Message VARCHAR(255)
)
AS
BEGIN
    DECLARE @RepoID INT;
    SELECT @RepoID = RepoID
    FROM Branches
    WHERE BranchID = @BranchID;
    IF EXISTS
    (
        SELECT *
        FROM collaborators c
        JOIN role r ON c.roleID = r.roleID
        WHERE c.repoID = @RepoID
        AND c.ruserID = @UserID
        AND r.roleName IN ('Owner','Editor')
    )
    BEGIN
        INSERT INTO Commits
        (BranchID, UserID, CommitMessage)
        VALUES
        (@BranchID, @UserID, @Message);
        PRINT 'Commit Successful';
    END
    ELSE
    BEGIN
        PRINT 'Permission Denied';
    END
END
GO


-- request  editor  hi beijh skta ha jis k sth collaboraate kro gy ap 
exec showbranches
drop PROCEDURE DeleteBranch
CREATE PROCEDURE DeleteBranch
(
    @BranchID INT,
    @UserID INT
)
AS
BEGIN

    DECLARE @RepoID INT;

    SELECT @RepoID = RepoID
    FROM Branches
    WHERE BranchID=@BranchID;

    IF EXISTS
    (
        SELECT *
        FROM collaborators c
        JOIN role r
        ON c.roleID=r.roleID
        WHERE c.repoID=@RepoID
        AND c.ruserID=@UserID
        AND r.roleName IN ('Owner')
    )
    BEGIN

        DELETE FROM Branches
        WHERE BranchID=@BranchID;

        PRINT 'Branch Deleted';

    END
    ELSE
    BEGIN
        PRINT 'Access Denied';
    END

END
drop procedure DeleteBranch


-- yahah pr ab procedures ki requirements k according put kr k check kr lena exec kr k ...



-- public sy private krna huwa to is lie 
CREATE PROCEDURE ChangeRepositoryVisibility
(
    @RepoID INT,
    @OwnerID INT,
    @Visibility VARCHAR(20)
)
AS
BEGIN

    UPDATE repositories
    SET visibility=@Visibility
    WHERE repoID=@RepoID
    AND ownerID=@OwnerID;

END

exec showrepositories
exec ChangeRepositoryVisibility  @RepoID=102,
    @OwnerID =2,
    @Visibility ='Public'
 ----------------------------------------------------------



 ----------------------------------------------------------------------------
-- exec show k sth..... kisi bhi table ka name likho uska data ajay ga 
----------------------------------------------------------------------------
-- will show all columns of each table

exec showusers
exec showrepositories;
exec showrepositorytopics
exec showstarred
exec showfollowers
exec showlikes
exec showroles
exec showcollaborators
exec showpullrequests
exec showpullrequestreview
exec showpullrequests
exec showbranches
exec showcommits
exec showForks
exec showactivitylogs
--------------------------------------------------------------

---- aaik user ki profile mie total kitni repositoires uploaded ha k
-- liye ye bs yahan user id do or ajaya ga 
exec GetUserRepositoryCount @UserID=7
--------------------------------------------------
-- kis ny kis kis ko follow kia huwa 
SELECT
    u1.username AS Follower,
    u2.username AS Following,
    f.FollowDate as follow_date
FROM followers f
JOIN users u1
ON f.FollowerID = u1.userID
JOIN users u2
ON f.FollowingID = u2.userID


-- like krny k liye user id or kis repository ko like krna or public private ko wo khud check kr ly ga 
exec LikeRepository  @RepoID =105,
@UserID =3
------------------------------------------------------------------
  -- har repository ki kon kon c branch create ki ki gye h 
  SELECT 
    r.repoID,
    r.repoName,
    b.BranchName,
    b.createdBY
FROM Repositories r
JOIN Branches b 
    ON r.repoID = b.RepoID
ORDER BY r.repoID;
---------------------------------------------------------------
-- kon c branch kis repository ki ha 
SELECT
    r.repoName AS RepositoryName,
    b.BranchName

FROM repositories r

JOIN Branches b
ON r.repoID = b.RepoID

 -- password ka feature  is k liye bhi  procedure hi lagaya huwa ha 
exec GetUserDashboard
    @password='pass123',
    @userID =1
--------------------------------------------------------
--ye fork krny k liye means orignial ko copy krny k liye k apni repository  mei
exec ForkRepository1
    @OriginalRepoID=102,
    @ForkedBy=1
----------------------------------------------------------------
insert into collaborators(repoID,ruserID,roleID)values
(104,6,2)
insert into collaborators(repoID,ruserID,roleID)values
(108,7,2)
insert into collaborators(repoID,ruserID,roleID)values
(108,1,1)

exec showcollaborators
exec showbranches
exec showroles
exec showrepositories
exec showusers
-- branch create krny k liye sth check bhi kry ga k editor ya owner hi ho agr viewer hoga to access denied kr dy ga 
exec showactivitylogs
exec  CreateBranch
    @RepoID=108,
    @BranchName='chat_systemm',
    @UserID=7

    exec showrepositories
---------------------------------------------------------

exec showpullrequests
exec showpullrequestreview
-- review srf us repo ka owner hi kr 
exec ReviewPullRequest
    @PRID =19,
    @ReviewerID =1,
    @Comment ='working',
    @Status='Approved'


------------------------------------------------------------------
-- same wohi k commit bhi srf editor ya owner hi kr ksta ha 

--exec AddCommit
--    @BranchID =,
--    @UserID =,
--    @Message=''
------------------------------------------------------------------
-- request  editor  hi beijh skta ha jis k sth collaboraate kro gy ap 
exec showbranches
exec showrepositories
exec CreatePullRequest
    @RepoID=108,
    @SourceBranchID=5,
    @TargetBranchID=31,
    @UserID=7
-------------------------------------------------------------------
-- agr koi branch del krni ho kisi ki repository ki 
--exec DeleteBranch
--    @BranchID=,
--    @UserID=
-------------------------------------------------------------------
-- public sy private krna huwa to is lie 
--exec ChangeRepositoryVisibility
--    @RepoID =,
--    @OwnerID= ,
--    @Visibility =''

----------------------------------------------------------------------
--pull request ko merge knuy k liye
exec MergePullRequest
    @PRID=19
----------------------------------------------------------------------

delete from  repositorytopics
where topicID=1
---------------------------------------------------
----------JOINS-----------------
--Repository aur Owner ka naam k kon uska owner ha
SELECT
    r.repoID,
    r.repoName,
    u.username AS OwnerName,
    r.visibility
FROM repositories r
inner join users u
ON r.ownerID = u.userID;
----------------------------------------
--Pull Request kis ne bheji aur kis repository mein bheji
SELECT
    pr.PRID,
    u.username,
    r.repoName,
    pr.Status
FROM PullRequests pr
inner join users u
ON pr.CreatedBy = u.userID
inner join repositories r
ON pr.RepoID = r.repoID;
----------------------------------------------------
--Sab users aur unki repositories
SELECT
    u.userID,
    u.username,
    r.repoName
FROM users u
left join repositories r
ON u.userID = r.ownerID;
----------------------------------------------
--Sab repositories aur owners
SELECT
    u.username,
    r.repoName,
    r.visibility
FROM users u
right join repositories r
ON u.userID = r.ownerID;
--most active user on github now a days
SELECT username
FROM users
WHERE userID =
(
    SELECT TOP 1 UserID
    FROM ActivityLogs
    GROUP BY UserID
    ORDER BY COUNT(*) DESC
);
------------------------------------------------
--Repository + Owner + Collaborator + Role
SELECT
    r.repoName,
    owner.username AS RepositoryOwner,
    collaboratorUser.username AS Collaborator,
    ro.roleName
FROM repositories r
inner join users owner
ON r.ownerID = owner.userID
inner join collaborators c
ON r.repoID = c.repoID
inner join users collaboratorUser
ON c.ruserID = collaboratorUser.userID
INNER JOIN role ro
ON c.roleID = ro.roleID;
---------------------------------------------
--Repositories Having More Than 1 Collaborator
SELECT
    r.repoName,
    COUNT(c.ruserID) AS TotalCollaborators
FROM repositories r
JOIN collaborators c
ON r.repoID = c.repoID
GROUP BY r.repoName
HAVING COUNT(c.ruserID) > 1;
--Repository With No Collaborators
SELECT
    repoName
FROM repositories
WHERE repoID NOT IN
(
    SELECT repoID
    FROM collaborators
);
--2. Commit History with Repository, Branch and User

SELECT
    r.repoName,
    b.BranchName,
    u.username,
    c.CommitMessage,
    c.CommitDate
FROM Commits c
inner join Branches b
ON c.BranchID = b.BranchID
inner join repositories r
ON b.RepoID = r.repoID
inner join users u
ON c.UserID = u.UserID
ORDER BY c.CommitDate DESC;

--Repository + Owner + Total Collaborators + Total Branches
SELECT
    r.repoName,
    u.username AS OwnerName,
    COUNT(DISTINCT c.ruserID) AS TotalCollaborators,
    COUNT(DISTINCT b.BranchID) AS TotalBranches
FROM repositories r
inner join users u
ON r.ownerID = u.userID
inner join collaborators c
ON r.repoID = c.repoID
inner join Branches b
ON r.repoID = b.RepoID
GROUP BY r.repoName, u.username;

--Repository Stars + Owner + Starring Users
SELECT
    r.repoName,
    owner.username AS RepositoryOwner,
    starrer.username AS StarredBy,
    s.starredAt
FROM starred s
inner join repositories r
ON s.repoID = r.repoID
inner join users owner
ON r.ownerID = owner.userID
inner join users starrer
ON s.userID = starrer.userID;
---------------------------------------------------------------------------
----------------Aggregate Functions & Nested Queries----------------------
--Sab se zyada likes wali repository.
select
    repoName,
    like_count
FROM repositories
WHERE like_count =
(
    SELECT MAX(like_count)
    FROM repositories
);
--Har User Ki Total Repositories
select
    u.username,
    COUNT(r.repoID) AS total
FROM users u
left join repositories r
ON u.userID = r.ownerID
GROUP BY u.username;

--Har Repository Ke Total Collaborators
select
    r.repoName,
    COUNT(c.ruserID) AS total_collaborators
FROM repositories r
left join collaborators c
ON r.repoID = c.repoID
GROUP BY r.repoName;

--Repository Wise Total Commits
select
    r.repoName,
    COUNT(c.CommitID) AS TotalCommits
FROM repositories r

JOIN Branches b
ON r.repoID = b.RepoID

JOIN Commits c
ON b.BranchID = c.BranchID

GROUP BY r.repoName;
--Average Likes Per Repository
select
    AVG(like_count) AS AverageLikes
FROM repositories;
-- max and min likes
SELECT
    MAX(like_count) AS HighestLikes,
    MIN(like_count) AS LowestLikes
FROM repositories;

--Average Likes Se Zyada Likes Wali Repositories
select
    repoID,
    repoName,
    like_count
from repositories
where like_count >
(
    select AVG(like_count)
    from repositories
);
--Sab Se Zyada Repositories Wala User
SELECT
    username
FROM users
WHERE userID =
(
    SELECT TOP 1 ownerID
    FROM repositories
    GROUP BY ownerID
    ORDER BY COUNT(*) DESC
);

--Most Followed User
SELECT
    username
FROM users
WHERE userID =
(
    SELECT TOP 1 FollowingID
    FROM followers
    GROUP BY FollowingID
    ORDER BY COUNT(*) DESC
);

--Users Who Own At Least One Public Repository
SELECT
    username
FROM users
WHERE userID IN
(
    SELECT ownerID
    FROM repositories
    WHERE visibility='Public'
);
--user with no repo
SELECT
    username
FROM users
WHERE userID NOT IN
(
    SELECT ownerID
    FROM repositories
);
--Repository Having Highest Number of Commits
SELECT
    repoName
FROM repositories
WHERE repoID =
(
    SELECT TOP 1 b.repoID
    FROM Branches b
    JOIN Commits c
    ON b.BranchID = c.BranchID
    GROUP BY b.repoID
    ORDER BY COUNT(c.CommitID) DESC
);
----------------------------------------------------------------------
--===========================views
create view repodetails
AS
SELECT
    r.repoID,
    r.repoName,
    u.username AS OwnerName,
    r.visibility,
    r.like_count,
    r.createdDate
FROM repositories r
JOIN users u
ON r.ownerID = u.userID;

drop view repodetails

select * from repodetails

--Har repository mein kon collaborator hai aur uska role kya hai.
create view collaboratorinfo
AS
SELECT
    r.repoName,
    u.username AS Collaborator,
    ro.roleName
FROM collaborators c
inner join repositories r
ON c.repoID = r.repoID
inner join users u
ON c.ruserID = u.userID
inner join role ro
ON c.roleID = ro.roleID;
drop view collaboratorinfo
select * from collaboratorinfo

---Open, Approved, Merged PRs ko monitor karna.
create view pullrequeststatus
AS
SELECT
    pr.PRID,
    r.repoName,
    u.username AS CreatedBy,
    pr.Status,
    pr.CreatedDate
FROM PullRequests pr
inner join repositories r
ON pr.RepoID = r.repoID
inner join users u
ON pr.CreatedBy = u.userID;

select * from pullrequeststatus


--GitHub ki activity feed.
create view ActivityView
AS
SELECT
    u.username,
    a.ActionType,
    a.Description,
    a.ActionDate
FROM ActivityLogs a

left join users u
ON a.UserID = u.userID;

select * from ActivityView

--using of view
create procedure getrepo_by_name
    @OwnerName VARCHAR(100)
AS
BEGIN
    SELECT *
    FROM repodetails
    WHERE OwnerName = @OwnerName;
END;
exec getrepo_by_name @OwnerName='hassan'
select * from users
drop procedure getrepo_by_name
select * from repodetails
select * from repositories