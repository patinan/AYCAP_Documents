-- =============================================
-- Script: INSERT_CODEBOOK_YOUR_DATA_BR.sql
-- Description: Codebook of Your Data in TB_CODEBOOK (BU_ID = 1) as in BR Your Data 20260820.xlsx
--              (Sheet Sumary TB_CODEBOOK, Sheets config_consent_type_code, config_consent_type_name,
--              config_channel, config_consent_type_your_data; CR-YourData section 3.2):
--                - CONSENT_TYPE_CODE 401 - 405: BR Revision 2026-08-03 changed the codes, 401 is now
--                  Card Accounts (Detail) and the former 401 - 404 moved up by 1.
--                  2026-11-25: the former script 04_INSERT_CODEBOOK_CONSENT_TYPE_CODE_YOUR_DATA.sql (401 - 404 before the BR) is merged into this script for
--                  the UAT deploy: on a new database the 5 rows are inserted; on a database where that script
--                  ran, its 401 - 404 rows get the BR values (CODE_NAME, ETC1 Thai name, SEQ) by the UPDATE.
--                - CONSENT_TYPE_NAME 401 - 405 (new rows)
--                - CHANNEL_CD BAY (new row)
--                - CONSENT_TYPE_CODE_YOUR_DATA O = OneTime, R = Recurring (new code type)
--              Values given by the BR: CODE_ID, CODE_NAME, ETC1 - ETC5 and DESCRIPTION of the columns each sheet lists.
--              Values assumed (the BR does not give them), waiting for AYCAP to confirm:
--                CONSENT_TYPE_CODE           ETC4 = 'NON_PDPA' (as BAYOneConsent 101 - 107), LANG = 'EN', SEQ 21 - 25
--                CONSENT_TYPE_NAME           LANG = 'EN', SEQ 21 - 25, ETC5 NULL (no row of this code type in the
--                                            local DB to copy from)
--                CHANNEL_CD BAY              LANG NULL, SEQ 7 (after the highest SEQ 6 of CHANNEL_CD)
--                CONSENT_TYPE_CODE_YOUR_DATA LANG NULL, SEQ 1 - 2
--              Rows that already exist are not inserted again, so the script can run again.
--              CHANNEL_CD BAY and the CONSENT_TYPE_NAME rows are only inserted, never changed, when they exist.
--              The backend caches the codebook (10 minutes): restart the backend after the script.
--              The file is UTF-8 and holds Thai text in N'' literals: run it with sqlcmd -f 65001
--              (or open it as UTF-8 in SSMS).
-- Author: Patinan Piriyanont
-- Date: 2026-11-12 (merged with the former script 04 of 2026-11-09 on 2026-11-25; was 12_ before renumbering on 2026-11-25)
-- =============================================

SET NOCOUNT ON;
SET XACT_ABORT ON;
BEGIN TRAN;

DECLARE @Codebook TABLE (
    CODE_ID NVARCHAR(100), CODE_TYPE NVARCHAR(100), CODE_NAME NVARCHAR(400), LANG NVARCHAR(16), SEQ INT,
    ETC1 NVARCHAR(400), ETC2 NVARCHAR(400), ETC3 NVARCHAR(400), ETC4 NVARCHAR(400), ETC5 NVARCHAR(400),
    DESCRIPTION NVARCHAR(4000), UPDATE_EXISTING CHAR(1));

INSERT INTO @Codebook (CODE_ID, CODE_TYPE, CODE_NAME, LANG, SEQ, ETC1, ETC2, ETC3, ETC4, ETC5, DESCRIPTION, UPDATE_EXISTING)
VALUES
    -- Sheet config_consent_type_code (UPDATE_EXISTING = Y: existing 401 - 404 rows of the former script 04 get the BR values)
    (N'401', N'CONSENT_TYPE_CODE', N'Your Data Card Accounts (Detail)', N'EN', 21, N'ความยินยอมในการเปิดเผยข้อมูลบัญชีบัตรเครดิต',                        NULL, N'YourData', N'NON_PDPA', N'CARD', NULL, 'Y'),
    (N'402', N'CONSENT_TYPE_CODE', N'Your Data OS balance',             N'EN', 22, N'ความยินยอมในการเปิดเผยข้อมูลยอดวงเงินที่ใช้ไปและวงเงินคงเหลือ',          NULL, N'YourData', N'NON_PDPA', N'CARD', NULL, 'Y'),
    (N'403', N'CONSENT_TYPE_CODE', N'Your Data CC Transaction',         N'EN', 23, N'ความยินยอมในการเปิดเผยข้อมูลประวัติการทำรายการ',                      NULL, N'YourData', N'NON_PDPA', N'CARD', NULL, 'Y'),
    (N'404', N'CONSENT_TYPE_CODE', N'Your Data Schedule Payments',      N'EN', 24, N'ความยินยอมในการเปิดเผยข้อมูลยอดที่ต้องชำระรอบบัญชีถัดไป',               NULL, N'YourData', N'NON_PDPA', N'CARD', NULL, 'Y'),
    (N'405', N'CONSENT_TYPE_CODE', N'Your Data Statement',              N'EN', 25, N'ความยินยอมในการเปิดเผยข้อมูลใบแจ้งยอดรายการบัตรเครดิต',                NULL, N'YourData', N'NON_PDPA', N'CARD', NULL, 'Y'),
    -- Sheet config_consent_type_name: ETC1, ETC3 = Thai name, ETC2, ETC4 = English name
    (N'401', N'CONSENT_TYPE_NAME', N'Your Data Card Accounts (Detail)', N'EN', 21, N'ความยินยอมในการเปิดเผยข้อมูลบัญชีบัตรเครดิต',                        N'Your Data Card Accounts (Detail)', N'ความยินยอมในการเปิดเผยข้อมูลบัญชีบัตรเครดิต',                        N'Your Data Card Accounts (Detail)', NULL, NULL, 'N'),
    (N'402', N'CONSENT_TYPE_NAME', N'Your Data OS balance',             N'EN', 22, N'ความยินยอมในการเปิดเผยข้อมูลยอดวงเงินที่ใช้ไปและวงเงินคงเหลือ',          N'Your Data OS balance',             N'ความยินยอมในการเปิดเผยข้อมูลยอดวงเงินที่ใช้ไปและวงเงินคงเหลือ',          N'Your Data OS balance',             NULL, NULL, 'N'),
    (N'403', N'CONSENT_TYPE_NAME', N'Your Data CC Transaction',         N'EN', 23, N'ความยินยอมในการเปิดเผยข้อมูลประวัติการทำรายการ',                      N'Your Data CC Transaction',         N'ความยินยอมในการเปิดเผยข้อมูลประวัติการทำรายการ',                      N'Your Data CC Transaction',         NULL, NULL, 'N'),
    (N'404', N'CONSENT_TYPE_NAME', N'Your Data Schedule Payments',      N'EN', 24, N'ความยินยอมในการเปิดเผยข้อมูลยอดที่ต้องชำระรอบบัญชีถัดไป',               N'Your Data Schedule Payments',      N'ความยินยอมในการเปิดเผยข้อมูลยอดที่ต้องชำระรอบบัญชีถัดไป',               N'Your Data Schedule Payments',      NULL, NULL, 'N'),
    (N'405', N'CONSENT_TYPE_NAME', N'Your Data Statement',              N'EN', 25, N'ความยินยอมในการเปิดเผยข้อมูลใบแจ้งยอดรายการบัตรเครดิต',                N'Your Data Statement',              N'ความยินยอมในการเปิดเผยข้อมูลใบแจ้งยอดรายการบัตรเครดิต',                N'Your Data Statement',              NULL, NULL, 'N'),
    -- Sheet config_channel
    (N'BAY', N'CHANNEL_CD', N'BAY', NULL, 7, NULL, N'N', N'BAY', NULL, NULL, N'BAY''s Channel', 'N'),
    -- Sheet config_consent_type_your_data (CONSENT_TYPE of CONSENT_ACTION_DATA_PROVIDER, Consent Category of the screen)
    (N'O', N'CONSENT_TYPE_CODE_YOUR_DATA', N'OneTime',   NULL, 1, N'OneTime',   NULL, NULL, NULL, NULL, NULL, 'Y'),
    (N'R', N'CONSENT_TYPE_CODE_YOUR_DATA', N'Recurring', NULL, 2, N'Recurring', NULL, NULL, NULL, NULL, NULL, 'Y');

-- Existing rows of CONSENT_TYPE_CODE 401 - 404 (former script 04) and CONSENT_TYPE_CODE_YOUR_DATA: set the BR values
UPDATE C
SET C.CODE_NAME = S.CODE_NAME, C.LANG = S.LANG, C.SEQ = S.SEQ,
    C.ETC1 = S.ETC1, C.ETC2 = S.ETC2, C.ETC3 = S.ETC3, C.ETC4 = S.ETC4, C.ETC5 = S.ETC5, C.DESCRIPTION = S.DESCRIPTION,
    C.ACTIVE_FLAG = N'Y', C.UPDATED_BY = N'admin', C.UPDATED_DATE = GETDATE()
FROM TB_CODEBOOK C
INNER JOIN @Codebook S ON S.CODE_ID = C.CODE_ID AND S.CODE_TYPE = C.CODE_TYPE AND C.BU_ID = 1
WHERE S.UPDATE_EXISTING = 'Y'
  AND NOT (C.CODE_NAME = S.CODE_NAME
       AND ISNULL(C.LANG, N'') = ISNULL(S.LANG, N'') AND ISNULL(C.SEQ, -1) = ISNULL(S.SEQ, -1)
       AND ISNULL(C.ETC1, N'') = ISNULL(S.ETC1, N'') AND ISNULL(C.ETC2, N'') = ISNULL(S.ETC2, N'')
       AND ISNULL(C.ETC3, N'') = ISNULL(S.ETC3, N'') AND ISNULL(C.ETC4, N'') = ISNULL(S.ETC4, N'')
       AND ISNULL(C.ETC5, N'') = ISNULL(S.ETC5, N'') AND ISNULL(C.DESCRIPTION, N'') = ISNULL(S.DESCRIPTION, N'')
       AND C.ACTIVE_FLAG = N'Y');
PRINT CONCAT('TB_CODEBOOK rows updated: ', @@ROWCOUNT);

-- Missing rows: insert
INSERT INTO TB_CODEBOOK (CODE_ID, CODE_TYPE, CODE_NAME, PARENT_TYPE, PARENT_ID, LANG, SEQ, ETC1, ETC2, ETC3, ETC4, ETC5, DESCRIPTION, ACTIVE_FLAG, SYNC_FLAG, BU_ID, CREATED_BY, CREATED_DATE, UPDATED_BY, UPDATED_DATE)
SELECT S.CODE_ID, S.CODE_TYPE, S.CODE_NAME, NULL, NULL, S.LANG, S.SEQ, S.ETC1, S.ETC2, S.ETC3, S.ETC4, S.ETC5, S.DESCRIPTION,
       N'Y', NULL, 1, N'admin', GETDATE(), N'admin', GETDATE()
FROM @Codebook S
WHERE NOT EXISTS (SELECT 1 FROM TB_CODEBOOK C WHERE C.CODE_ID = S.CODE_ID AND C.CODE_TYPE = S.CODE_TYPE AND C.BU_ID = 1);
PRINT CONCAT('TB_CODEBOOK rows inserted: ', @@ROWCOUNT);

COMMIT;
