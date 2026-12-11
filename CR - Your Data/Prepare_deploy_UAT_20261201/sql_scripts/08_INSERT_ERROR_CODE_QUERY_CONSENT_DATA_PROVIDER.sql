-- =============================================
-- Script: INSERT_ERROR_CODE_QUERY_CONSENT_DATA_PROVIDER.sql
-- Description: Insert the business error messages of API QueryConsentDataProvider (CR-YourData)
--              in TB_ERROR_CODE, MODULE = 'QueryConsentDataProvider'.
--              Error code 0 (field validation) has hard-coded messages and is not stored here.
--              Code 1 uses the same message as code 1 of SearchConsentProfile (API queryConsentProfile).
--              Run it before the backend starts, because the error list of the module is cached.
--              A row that already exists is skipped, so the script can run again.
-- Author: Patinan Piriyanont
-- Date: 2026-11-09
-- =============================================

INSERT INTO TB_ERROR_CODE (MODULE, ERROR_CODE, ERROR_DESCP, CREATED_BY, CREATED_DATE, UPDATED_BY, UPDATED_DATE)
SELECT N'QueryConsentDataProvider', V.ERROR_CODE, V.ERROR_DESCP, N'admin', GETDATE(), N'admin', GETDATE()
FROM (VALUES
    (1, N'Not found consent profile'),
    (2, N'Invalid consent type code {consentTypeCode}, only a Your Data consent type can be queried'),
    (3, N'Invalid logging parameter, it should be Y or N'),
    (4, N'Request by channel parameter is required field when logging is Y'),
    (5, N'Invalid request by channel {requestByChannel}')
) AS V (ERROR_CODE, ERROR_DESCP)
WHERE NOT EXISTS (
    SELECT 1 FROM TB_ERROR_CODE E
    WHERE E.MODULE = N'QueryConsentDataProvider' AND E.ERROR_CODE = V.ERROR_CODE
);
