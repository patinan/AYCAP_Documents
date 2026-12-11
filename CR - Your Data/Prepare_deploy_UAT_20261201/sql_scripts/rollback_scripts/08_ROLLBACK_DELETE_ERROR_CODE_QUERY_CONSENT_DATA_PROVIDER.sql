-- =============================================
-- Script: ROLLBACK_DELETE_ERROR_CODE_QUERY_CONSENT_DATA_PROVIDER.sql
-- Description: Rollback script for 08_INSERT_ERROR_CODE_QUERY_CONSENT_DATA_PROVIDER.sql
--              Delete the error messages of API QueryConsentDataProvider
-- Author: Patinan Piriyanont
-- Date: 2026-11-09
-- =============================================

DELETE FROM TB_ERROR_CODE
WHERE MODULE = N'QueryConsentDataProvider';
