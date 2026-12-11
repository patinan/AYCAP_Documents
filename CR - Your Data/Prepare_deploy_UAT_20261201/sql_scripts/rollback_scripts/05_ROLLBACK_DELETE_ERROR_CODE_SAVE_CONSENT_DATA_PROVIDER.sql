-- =============================================
-- Script: ROLLBACK_DELETE_ERROR_CODE_SAVE_CONSENT_DATA_PROVIDER.sql
-- Description: Rollback script for 05_INSERT_ERROR_CODE_SAVE_CONSENT_DATA_PROVIDER.sql
--              Delete the error messages of API SaveConsentDataProvider (codes 1 - 17; since 2026-11-25 this
--              also covers the former rollback 13, as the former script 13 is merged into script 05).
--              Deletes every row of the module, so error code 18 of script 14 goes too: run rollback 14 first.
-- Author: Patinan Piriyanont
-- Date: 2026-11-09
-- =============================================

DELETE FROM TB_ERROR_CODE
WHERE MODULE = N'SaveConsentDataProvider';
