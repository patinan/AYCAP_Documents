-- =============================================
-- Script: CREATE_TABLE_CONSENT_ACTION_DATA_PROVIDER.sql
-- Description: Create table CONSENT_ACTION_DATA_PROVIDER for storing the current
--              consent action of Your Data (CR-YourData).
--              Structure is the same as table CONSENT_ACTION, plus the Your Data columns of
--              BR Your Data 20260820.xlsx (Sheet CM_ACCOUNT_DATA_PROVIDER, CR-YourData section 3.1).
--              2026-11-25: the columns of the former script 11_ALTER_TABLE_CONSENT_ACTION_DATA_PROVIDER_BR_COLUMNS.sql are merged
--              into this script for the UAT deploy: DATA_CONSUMER (DATA_CONSUMER_CODE before) and
--              OBJECTIVE - TRANSACTION_ID. Column order is the same as a database where that script ran.
--              Your Data columns:
--                DATA_CONSUMER           - Data Consumer (e.g. kbank, scb)
--                CONSENT_TYPE            - O = One Time, R = Recurring
--                CONSENT_PERIOD_END_DATE - End date of the consent period (used by
--                                          PURGE_DATA_PROVIDER when CONSENT_TYPE = R)
--                OBJECTIVE ... TRANSACTION_ID - BR columns, all NULL (the required checks belong to
--                                          API SaveConsentDataProvider)
--              Lengths given by the BR: DATA_CONSUMER (50), DATA_PROVIDER (50), DATA_PERIOD (2),
--              OUTSOURCE_SERVICE (50), TRANSACTION_ID (255).
--              Lengths assumed (the BR gives nvarchar without a length), waiting for AYCAP to confirm:
--                OBJECTIVE       NVARCHAR(255) - Thai text; the BR states String (50) in the Save
--                                                response and String (100) in the Query response
--                DATA_SET        NVARCHAR(50)  - deposit / emoney / creditcard
--                PERMISSION      NVARCHAR(100) - accounts_detail, outstanding_balances, ...
--                SERVICE_VERSION NVARCHAR(50)  - version of NDID, e.g. v1
--                IDP             NVARCHAR(100) - text or code (not confirmed by the BR)
--                TOKEN           NVARCHAR(MAX) - JWT, no fixed length
-- Author: Patinan Piriyanont
-- Date: 2026-11-09 (merged with the former script 11 of 2026-11-12 on 2026-11-25)
-- =============================================

CREATE TABLE dbo.CONSENT_ACTION_DATA_PROVIDER (
    ACTION_ID                       BIGINT          NOT NULL IDENTITY(1,1),
    PROFILE_ID                      BIGINT          NOT NULL,
    CONSENT_ID                      BIGINT          NOT NULL,
    ACTION                          NVARCHAR(1)     NOT NULL,
    CONSENT_VERSION                 NVARCHAR(20)    NOT NULL,
    LATEST_VERSION                  NVARCHAR(20)    NULL,
    LATEST_VERSION_SYNC_DATE        DATETIME        NULL,
    CHANNEL_CODE                    NVARCHAR(50)    NULL,
    LAST_COMMU_DATE                 DATETIME        NULL,
    LAST_COMMU_VERSION              NVARCHAR(20)    NULL,
    LAST_COMMU_COMPARE_VER_BEFORE   NVARCHAR(20)    NULL,
    LAST_COMMU_COMPARE_VER_LASTEST  NVARCHAR(20)    NULL,
    CREATED_DATE                    DATETIME        NOT NULL,
    CREATED_BY                      NVARCHAR(110)   NOT NULL,
    UPDATED_DATE                    DATETIME        NOT NULL,
    UPDATED_BY                      NVARCHAR(110)   NOT NULL,
    OPERATED_DATE                   DATETIME        NULL,
    OPERATED_BY                     NVARCHAR(110)   NULL,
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
    CONSTRAINT PK_CONSENT_ACTION_DATA_PROVIDER PRIMARY KEY CLUSTERED (ACTION_ID)
);
