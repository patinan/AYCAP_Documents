-- =============================================
-- Script: INSERT_ERROR_CODE_SAVE_CONSENT_DATA_PROVIDER.sql
-- Description: Insert the business error messages of API SaveConsentDataProvider (CR-YourData)
--              in TB_ERROR_CODE, MODULE = 'SaveConsentDataProvider'.
--              Error code 0 (field validation) has hard-coded messages and is not stored here.
--              2026-11-25: the former script 13_UPDATE_ERROR_CODE_SAVE_CONSENT_DATA_PROVIDER_BR.sql (BR Your Data 20260820, CR-YourData section 5.1,
--              section 13 G-04) is merged into this script for the UAT deploy:
--              - 9  : the Data Consumer is one field of the whole request, so a duplicate is a consent type
--                     code that repeats in serviceList (message without {dataConsumerCode}).
--                     A database that has the message of 2026-11-09 gets the new message by the UPDATE below.
--              - 15 : format of consentPeriodStartDate (new field of the BR).
--              - 16 : consentPeriodStartDate is required when consentType = R (BR).
--              - 17 : dataPeriod is required when consentType = R (BR).
--              Assumption: the BR lists only error code 0 (CR-YourData section 11 item 22), so codes 15 - 17
--              follow codes 7 and 8.
--              Run it before the backend starts, because the error list of the module is cached.
--              A row that already exists is skipped, so the script can run again.
-- Author: Patinan Piriyanont
-- Date: 2026-11-09 (merged with the former script 13 of 2026-11-16 on 2026-11-25; was 06_ before renumbering on 2026-11-25)
-- =============================================

INSERT INTO TB_ERROR_CODE (MODULE, ERROR_CODE, ERROR_DESCP, CREATED_BY, CREATED_DATE, UPDATED_BY, UPDATED_DATE)
SELECT N'SaveConsentDataProvider', V.ERROR_CODE, V.ERROR_DESCP, N'admin', GETDATE(), N'admin', GETDATE()
FROM (VALUES
    (1,  N'Invalid consent type code {consentTypeCode}, only a Your Data consent type can be saved'),
    (2,  N'Invalid action code'),
    (3,  N'Invalid channel code'),
    (4,  N'Invalid entity code'),
    (5,  N'API save consent data provider does not support action ''W'' (withdraw)'),
    (6,  N'Consent Datetime : format should be yyyy-mm-dd HH:mm:ss (ex : 2001-01-01 00:00:00)'),
    (7,  N'Consent Period End Date : format should be yyyy-mm-dd HH:mm:ss (ex : 2001-01-01 00:00:00)'),
    (8,  N'Consent period end date parameter is required when consent type is R (Recurring)'),
    (9,  N'Duplicate consent type code {consentTypeCode} in the service list'),
    (10, N'Not found published consent master of consent type code {consentTypeCode} for entity code {entityCode}'),
    (11, N'Cannot reject the consent type code {consentTypeCode}, because the consent master is required accept'),
    (12, N'Cannot save consent data provider because more than one consent profile is found.'),
    (13, N'Consent Datetime : less than Last Update Datetime from Consent Action Data Provider'),
    (14, N'Cannot get consent receipt ID'),
    (15, N'Consent Period Start Date : format should be yyyy-mm-dd HH:mm:ss (ex : 2001-01-01 00:00:00)'),
    (16, N'Consent period start date parameter is required when consent type is R (Recurring)'),
    (17, N'Data period parameter is required when consent type is R (Recurring)')
) AS V (ERROR_CODE, ERROR_DESCP)
WHERE NOT EXISTS (
    SELECT 1 FROM TB_ERROR_CODE E
    WHERE E.MODULE = N'SaveConsentDataProvider' AND E.ERROR_CODE = V.ERROR_CODE
);

UPDATE TB_ERROR_CODE
SET ERROR_DESCP = N'Duplicate consent type code {consentTypeCode} in the service list'
    , UPDATED_BY = N'admin'
    , UPDATED_DATE = GETDATE()
WHERE MODULE = N'SaveConsentDataProvider'
    AND ERROR_CODE = 9
    AND ERROR_DESCP <> N'Duplicate consent type code {consentTypeCode} in the service list';
