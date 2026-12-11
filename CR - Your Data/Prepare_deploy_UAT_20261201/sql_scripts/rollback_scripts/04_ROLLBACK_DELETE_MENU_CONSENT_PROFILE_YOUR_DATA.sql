-- =============================================
-- Script: ROLLBACK_DELETE_MENU_CONSENT_PROFILE_YOUR_DATA.sql
-- Description: Rollback script for 04_INSERT_MENU_CONSENT_PROFILE_YOUR_DATA.sql
--              Delete the responsibilities and the menu "Consent Profile (Your Data)"
-- Author: Patinan Piriyanont
-- Date: 2026-11-09
-- =============================================

DELETE FROM TB_RESPONSIBILITIES
WHERE MENU_ID IN (SELECT ID FROM TB_MENU WHERE LINK = N'/management/consent-profile-your-data');

DELETE FROM TB_MENU
WHERE LINK = N'/management/consent-profile-your-data';
