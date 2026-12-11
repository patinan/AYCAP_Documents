-- =============================================
-- Script: INSERT_MENU_CONSENT_PROFILE_YOUR_DATA.sql
-- Description: Insert the new menu "Consent Profile (Your Data)" (CR-YourData) under the
--              Management menu, next to Consent Profile, and give every role the same
--              responsibility as it has on the Consent Profile menu
--              (LINK = '/management/consent-profile').
--              API_PATH '/api/consent-data-provider' must not start with the API_PATH of
--              another menu, because the permission check matches the request URL by prefix.
--              2026-11-25: the menu and each responsibility (MENU_ID, ROLE_CODE, RESP_CODE) are inserted only
--              when they do not exist, so the script can run again (a second run inserted a second menu
--              and the responsibilities again before).
-- Author: Patinan Piriyanont
-- Date: 2026-11-09 (made safe to run again on 2026-11-25)
-- =============================================

INSERT INTO TB_MENU (NAME, TYPE, ICON, LINK, LANG, ACTIVE_FLAG, PARENT_MENU_ID, API_PATH, SEQ, CREATED_BY, CREATED_DATE, UPDATED_BY, UPDATED_DATE)
SELECT N'Consent Profile (Your Data)', N'02', NULL, N'/management/consent-profile-your-data', NULL, N'Y',
       M.PARENT_MENU_ID, N'/api/consent-data-provider', M.SEQ, N'admin', GETDATE(), N'admin', GETDATE()
FROM TB_MENU M
WHERE M.LINK = N'/management/consent-profile'
  AND NOT EXISTS (SELECT 1 FROM TB_MENU X WHERE X.LINK = N'/management/consent-profile-your-data');

INSERT INTO TB_RESPONSIBILITIES (MENU_ID, ROLE_CODE, RESP_CODE, RESP_FLAG, CREATED_BY, CREATED_DATE, UPDATED_BY, UPDATED_DATE)
SELECT NEW_MENU.ID, R.ROLE_CODE, R.RESP_CODE, R.RESP_FLAG, N'admin', GETDATE(), N'admin', GETDATE()
FROM TB_RESPONSIBILITIES R
INNER JOIN TB_MENU OLD_MENU ON OLD_MENU.ID = R.MENU_ID AND OLD_MENU.LINK = N'/management/consent-profile'
CROSS JOIN TB_MENU NEW_MENU
WHERE NEW_MENU.LINK = N'/management/consent-profile-your-data'
  AND NOT EXISTS (
    SELECT 1 FROM TB_RESPONSIBILITIES X
    WHERE X.MENU_ID = NEW_MENU.ID AND X.ROLE_CODE = R.ROLE_CODE AND X.RESP_CODE = R.RESP_CODE
);
