-- =============================================
-- Script: ROLLBACK_DELETE_ERROR_CODE_WITHDRAW_CONSENT_PROFILE_TYPE.sql
-- Description: Rollback script for 09_INSERT_ERROR_CODE_WITHDRAW_CONSENT_PROFILE_TYPE.sql
--              Delete only error code 7 of API WithdrawConsent; the other codes of the module stay.
-- Author: Patinan Piriyanont
-- Date: 2026-11-10
-- =============================================

DELETE FROM TB_ERROR_CODE
WHERE MODULE = N'WithdrawConsent'
  AND ERROR_CODE = 7;
