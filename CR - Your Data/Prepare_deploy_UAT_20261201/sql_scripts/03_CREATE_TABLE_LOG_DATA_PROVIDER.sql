-- =============================================
-- Script: CREATE_TABLE_LOG_DATA_PROVIDER.sql
-- Description: Create table LOG_DATA_PROVIDER for logging Your Data (CR-YourData)
--              save (SOURCE = SAVE, from SaveConsentDataProvider) and
--              query (SOURCE = SEARCH, from QueryConsentDataProvider when logging = Y).
--              ACTION_DATA_PROVIDER_HISTORY_ID refers to
--              CONSENT_ACTION_DATA_PROVIDER_HISTORY and is NULL for SOURCE = SEARCH.
-- Author: Patinan Piriyanont
-- Date: 2026-11-09
-- =============================================

CREATE TABLE dbo.LOG_DATA_PROVIDER (
    LOG_ID                          BIGINT          NOT NULL IDENTITY(1,1),
    PROFILE_ID                      BIGINT          NOT NULL,
    ACTION_DATA_PROVIDER_HISTORY_ID BIGINT          NULL,
    CONSENT_DATE_TIME               DATETIME        NOT NULL,
    CHANNEL                         NVARCHAR(50)    NULL,
    SOURCE                          NVARCHAR(10)    NOT NULL,

    -- Primary Key Constraint
    CONSTRAINT PK_LOG_DATA_PROVIDER PRIMARY KEY CLUSTERED (LOG_ID)
);
