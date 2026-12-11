--USE [AYCAP_CONSENT]
--GO

/****** Object:  Table [dbo].[batch_table_cmaccount_dataprovider_export]    Script Date: 11/13/2026 2:23:30 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[batch_table_cmaccount_dataprovider_export](
	[CUSTOMER_KEY] [nvarchar](50) NOT NULL,
	[ACCOUNT_NO] [nvarchar](50) NOT NULL,
	[CONSENT_ACTION] [nvarchar](1) NULL,
	[CONSENT_LATEST_VERSION] [nvarchar](20) NULL,
	[CONSENT_TYPE_CODE] [nvarchar](100) NULL,
	[CONSENT_ACTION_DATE] [datetime] NULL,
	[CHANNEL_CODE] [nvarchar](50) NULL,
	[DATA_CONSUMER] [nvarchar](50) NULL,
	[OBJECTIVE] [nvarchar](255) NULL,
	[DATA_SET] [nvarchar](50) NULL,
	[PERMISSION] [nvarchar](100) NULL,
	[SERVICE_VERSION] [nvarchar](50) NULL,
	[CONSENT_PERIOD_START_DATE] [datetime] NULL,
	[CONSENT_PERIOD_END_DATE] [datetime] NULL,
	[DATA_PROVIDER] [nvarchar](50) NULL,
	[IDP] [nvarchar](100) NULL,
	[DATA_PERIOD] [nvarchar](2) NULL,
	[CONSENT_TYPE] [nvarchar](1) NULL,
	[OUTSOURCE_SERVICE] [nvarchar](50) NULL,
	[TOKEN] [nvarchar](max) NULL,
	[OPERATED_DATE] [datetime] NULL,
	[OPERATED_BY] [nvarchar](110) NULL,
	[TRANSACTION_ID] [nvarchar](255) NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO


