USE [HEALTHCARE_DATA]
GO

/****** Object:  Table [dbo].[healthcare_clean]    Script Date: 07/04/2026 19:51:48 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[healthcare_clean](
	[name] [nvarchar](50) NULL,
	[age] [int] NULL,
	[gender] [nvarchar](50) NULL,
	[blood_type] [nvarchar](50) NULL,
	[medical_condition] [nvarchar](50) NULL,
	[admission_date] [date] NULL,
	[doctor] [nvarchar](50) NULL,
	[hospital] [nvarchar](50) NULL,
	[insurance_provider] [nvarchar](50) NULL,
	[billing_amount] [decimal](12, 2) NULL,
	[room_number] [int] NULL,
	[admission_type] [nvarchar](50) NULL,
	[discharge_date] [date] NULL,
	[medication] [nvarchar](50) NULL,
	[test_results] [nvarchar](50) NULL
) ON [PRIMARY]
GO

