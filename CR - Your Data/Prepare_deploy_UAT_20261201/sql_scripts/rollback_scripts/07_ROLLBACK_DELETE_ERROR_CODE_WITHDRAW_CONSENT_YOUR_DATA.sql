-- =============================================
-- Script: ROLLBACK_DELETE_ERROR_CODE_WITHDRAW_CONSENT_YOUR_DATA.sql
-- Description: Rollback script for 07_INSERT_ERROR_CODE_WITHDRAW_CONSENT_YOUR_DATA.sql
--              Delete only error code 13 of API WithdrawConsent; the other codes of the module stay.
-- Author: Patinan Piriyanont
-- Date: 2026-11-09
-- =============================================

DELETE FROM TB_ERROR_CODE
WHERE MODULE = N'WithdrawConsent'
  AND ERROR_CODE = 13;
