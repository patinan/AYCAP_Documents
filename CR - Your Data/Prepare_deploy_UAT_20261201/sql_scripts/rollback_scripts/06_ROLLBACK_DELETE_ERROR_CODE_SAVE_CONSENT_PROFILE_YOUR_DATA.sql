-- =============================================
-- Script: ROLLBACK_DELETE_ERROR_CODE_SAVE_CONSENT_PROFILE_YOUR_DATA.sql
-- Description: Rollback script for 06_INSERT_ERROR_CODE_SAVE_CONSENT_PROFILE_YOUR_DATA.sql
--              Delete only error code 22 of API SaveConsentProfile; the other codes of the module stay.
-- Author: Patinan Piriyanont
-- Date: 2026-11-09
-- =============================================

DELETE FROM TB_ERROR_CODE
WHERE MODULE = N'SaveConsentProfile'
  AND ERROR_CODE = 22;
