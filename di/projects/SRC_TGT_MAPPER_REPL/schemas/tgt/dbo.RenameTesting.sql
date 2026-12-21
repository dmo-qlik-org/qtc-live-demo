USE [LandingZone]
GO

/****** Object:  Table [dbo].[RenameTesting]    Script Date: 12/21/2026 10:21:21 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[RenameTesting]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[RenameTesting](
	[PK_NO_PK] [int] IDENTITY(1,1) NOT NULL,
	[HasCDC] [bit] NULL,
	[NewColumnName] [varchar](255) NULL,
	[HeyIAmAColumn_Renamed] [varchar](350) NULL,
	[HeyIAmAColumn2_Renamed] [varchar](50) NULL,
	[HeyIAmAColumn3_Renamed] [varchar](100) NULL,
	[HeyIAmAColumn4_Refactored] [nvarchar](50) NULL,
	[HeyIAmAColumn6_Refactored] [nvarchar](50) NULL,
	[HeyIAmAColumn7] [varchar](100) NULL,
	[HeyIAmAColumn5] [varchar](150) NULL,
	[HeyIAmAColumn8] [varchar](50) NULL,
 CONSTRAINT [PK_RenameTesting] PRIMARY KEY NONCLUSTERED 
(
	[PK_NO_PK] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END
GO

/****** Object:  Index [ci_RenameTesting]    Script Date: 12/21/2026 10:21:21 AM ******/
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[RenameTesting]') AND name = N'ci_RenameTesting')
CREATE UNIQUE CLUSTERED INDEX [ci_RenameTesting] ON [dbo].[RenameTesting]
(
	[PK_NO_PK] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO


