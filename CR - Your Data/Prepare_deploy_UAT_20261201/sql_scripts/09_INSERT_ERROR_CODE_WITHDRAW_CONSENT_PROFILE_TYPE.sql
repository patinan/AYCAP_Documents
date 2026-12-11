-- =============================================
-- Script: INSERT_ERROR_CODE_WITHDRAW_CONSENT_PROFILE_TYPE.sql
-- Description: Insert error code 7 of API WithdrawConsent in TB_ERROR_CODE, MODULE = 'WithdrawConsent'.
--              WithdrawConsent returns error 7 when profileTypeCode of the request is not in
--              TB_CODEBOOK CODE_TYPE = 'PROFILE_TYPE' (both paths: with and without consentVersion),
--              but the module had no row for it, so the caller received message = null.
--              The text is the one SaveConsentProfile (16) and QueryConsentMaster (3) already return
--              for the same check.
--              Run it before the backend starts, because the error list of the module is cached.
--              A row that already exists is skipped, so the script can run again.
-- Author: Patinan Piriyanont
-- Date: 2026-11-10
-- =============================================

INSERT INTO TB_ERROR_CODE (MODULE, ERROR_CODE, ERROR_DESCP, CREATED_BY, CREATED_DATE, UPDATED_BY, UPDATED_DATE)
SELECT N'WithdrawConsent', 7,
       N'Profile type code is invalid or not existing in a CODEBOOK',
       N'admin', GETDATE(), N'admin', GETDATE()
WHERE NOT EXISTS (
    SELECT 1 FROM TB_ERROR_CODE E
    WHERE E.MODULE = N'WithdrawConsent' AND E.ERROR_CODE = 7
);
