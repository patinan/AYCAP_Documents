-- =============================================
-- Script: INSERT_ERROR_CODE_WITHDRAW_CONSENT_YOUR_DATA.sql
-- Description: Insert error code 13 of API WithdrawConsent (CR-YourData) in TB_ERROR_CODE,
--              MODULE = 'WithdrawConsent'. WithdrawConsent returns it when a consent type code of the
--              request is a Your Data consent type (TB_CODEBOOK CONSENT_TYPE_CODE, ETC3 = 'YourData').
--              Codes 1 to 6 and 9 to 12 exist in TB_ERROR_CODE; 7 and 8 are used in the API code, so 13 is the next free code.
--              {{consentTypeCode}} is replaced with the Your Data consent type codes of the request,
--              the same placeholder style as error codes 3, 4 and 6 of this module.
--              Run it before the backend starts, because the error list of the module is cached.
--              A row that already exists is skipped, so the script can run again.
-- Author: Patinan Piriyanont
-- Date: 2026-11-09
-- =============================================

INSERT INTO TB_ERROR_CODE (MODULE, ERROR_CODE, ERROR_DESCP, CREATED_BY, CREATED_DATE, UPDATED_BY, UPDATED_DATE)
SELECT N'WithdrawConsent', 13,
       N'Cannot withdraw consent type {{consentTypeCode}}, because it is a Your Data consent type',
       N'admin', GETDATE(), N'admin', GETDATE()
WHERE NOT EXISTS (
    SELECT 1 FROM TB_ERROR_CODE E
    WHERE E.MODULE = N'WithdrawConsent' AND E.ERROR_CODE = 13
);
