-- =============================================
-- Script: INSERT_ERROR_CODE_SAVE_CONSENT_PROFILE_YOUR_DATA.sql
-- Description: Insert error code 22 of API SaveConsentProfile (CR-YourData) in TB_ERROR_CODE,
--              MODULE = 'SaveConsentProfile'. SaveConsentProfile returns it when a consent id of the
--              request belongs to a Your Data consent type (TB_CODEBOOK CONSENT_TYPE_CODE, ETC3 = 'YourData').
--              Codes 1 to 19 exist in TB_ERROR_CODE; 20 and 21 are hard-coded in the API, so 22 is the next free code.
--              Run it before the backend starts, because the error list of the module is cached.
--              A row that already exists is skipped, so the script can run again.
-- Author: Patinan Piriyanont
-- Date: 2026-11-09
-- =============================================

INSERT INTO TB_ERROR_CODE (MODULE, ERROR_CODE, ERROR_DESCP, CREATED_BY, CREATED_DATE, UPDATED_BY, UPDATED_DATE)
SELECT N'SaveConsentProfile', 22,
       N'Cannot save consent id: {consentId}, because consent type code {consentTypeCode} is a Your Data consent type. Please call API save consent data provider instead.',
       N'admin', GETDATE(), N'admin', GETDATE()
WHERE NOT EXISTS (
    SELECT 1 FROM TB_ERROR_CODE E
    WHERE E.MODULE = N'SaveConsentProfile' AND E.ERROR_CODE = 22
);
