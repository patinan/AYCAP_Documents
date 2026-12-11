-- =============================================
-- Script: CREATE_TABLE_CONSENT_ACTION_DATA_PROVIDER_HISTORY.sql
-- Description: Create table CONSENT_ACTION_DATA_PROVIDER_HISTORY for storing every
--              consent action of Your Data (CR-YourData). Source of LOG_DATA_PROVIDER
--              and batch EXPORT_CM_ACCOUNT_DATA_PROVIDER.
--              Structure is the same as table CONSENT_ACTION_HISTORY, except the key
--              column is named ACTION_DATA_PROVIDER_HISTORY_ID and ACTION_ID refers to
--              CONSENT_ACTION_DATA_PROVIDER.ACTION_ID.
--              The Your Data columns are the same as in CONSENT_ACTION_DATA_PROVIDER (script 01, see
--              its header for the BR source and the assumed lengths).
--              2026-11-25: the columns of the former script 11_ALTER_TABLE_CONSENT_ACTION_DATA_PROVIDER_BR_COLUMNS.sql are merged
--              into this script for the UAT deploy: DATA_CONSUMER (DATA_CONSUMER_CODE before) and
--              OBJECTIVE - TRANSACTION_ID. Column order is the same as a database where that script ran.
-- Author: Patinan Piriyanont
-- Date: 2026-11-09 (merged with the former script 11 of 2026-11-12 on 2026-11-25)
-- =============================================

CREATE TABLE dbo.CONSENT_ACTION_DATA_PROVIDER_HISTORY (
    ACTION_DATA_PROVIDER_HISTORY_ID BIGINT          NOT NULL IDENTITY(1,1),
    PROFILE_ID                      BIGINT          NOT NULL,
    CONSENT_ID                      BIGINT          NULL,
    ACTION                          NVARCHAR(1)     NOT NULL,
    CONSENT_VERSION                 NVARCHAR(20)    NULL,
    LATEST_VERSION                  NVARCHAR(20)    NULL,
    CHANNEL_CODE                    NVARCHAR(50)    NULL,
    CREATED_DATE                    DATETIME        NULL,
    CREATED_BY                      NVARCHAR(110)   NULL,
    UPDATED_DATE                    DATETIME        NULL,
    UPDATED_BY                      NVARCHAR(110)   NULL,
    OPERATED_DATE                   DATETIME        NULL,
    OPERATED_BY                     NVARCHAR(110)   NULL,
    ACTION_ID                       BIGINT          NOT NULL,
    CONSENT_RECEIPT_ID              NVARCHAR(255)   NULL,
    DATA_CONSUMER                   NVARCHAR(50)    NULL,
    CONSENT_TYPE                    NVARCHAR(1)     NULL,
    CONSENT_PERIOD_END_DATE         DATETIME        NULL,
    OBJECTIVE                       NVARCHAR(255)   NULL,
    DATA_SET                        NVARCHAR(50)    NULL,
    PERMISSION                      NVARCHAR(100)   NULL,
    SERVICE_VERSION                 NVARCHAR(50)    NULL,
    CONSENT_PERIOD_START_DATE       DATETIME        NULL,
    DATA_PROVIDER                   NVARCHAR(50)    NULL,
    IDP                             NVARCHAR(100)   NULL,
    DATA_PERIOD                     NVARCHAR(2)     NULL,
    OUTSOURCE_SERVICE               NVARCHAR(50)    NULL,
    TOKEN                           NVARCHAR(MAX)   NULL,
    TRANSACTION_ID                  NVARCHAR(255)   NULL,

    -- Primary Key Constraint
    CONSTRAINT PK_CONSENT_ACTION_DATA_PROVIDER_HISTORY PRIMARY KEY CLUSTERED (ACTION_DATA_PROVIDER_HISTORY_ID)
);
