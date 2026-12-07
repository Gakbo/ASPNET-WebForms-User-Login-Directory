-- Script for the Users table in App_Data\UsersDB.mdf.
-- The .mdf already contains this table and data; run this only to rebuild the database by hand.

CREATE TABLE [dbo].[Users] (
    [UserId]       INT           IDENTITY (1001, 1000) NOT NULL,
    [UserName]     VARCHAR (100) NOT NULL,
    [UserPassword] VARCHAR (100) NOT NULL,
    [Role]         VARCHAR (100) NULL,
    PRIMARY KEY CLUSTERED ([UserId] ASC)
);
GO

SET IDENTITY_INSERT [dbo].[Users] ON;
INSERT INTO [dbo].[Users] ([UserId], [UserName], [UserPassword], [Role]) VALUES
    (1001, 'Ahmed',    'Dcc@12345',   'Staff'),
    (2001, 'Mohammed', 'Moh$3456',    'Staff'),
    (3001, 'Sameer',   'hgT#5678',    'Student'),
    (4001, 'Turki',    'Kfupm@09877', 'Instructor');
SET IDENTITY_INSERT [dbo].[Users] OFF;
GO
