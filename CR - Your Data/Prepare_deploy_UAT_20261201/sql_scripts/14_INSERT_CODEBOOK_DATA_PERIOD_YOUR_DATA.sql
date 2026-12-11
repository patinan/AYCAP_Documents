-- =============================================
-- Script: 14_INSERT_CODEBOOK_DATA_PERIOD_YOUR_DATA.sql
-- Description: Data period (DATA_PERIOD of CONSENT_ACTION_DATA_PROVIDER, request field dataPeriod of
--              SaveConsentDataProvider, Recurring only) as codebook instead of values written in the code
--              (CR-YourData section 3.2):
--                - TB_CODEBOOK CODE_TYPE = 'DATA_PERIOD_YOUR_DATA' (new code type, BU_ID = 1):
--                    06 = ย้อนหลัง 6 เดือน, 12 = ย้อนหลัง 12 เดือน (values of the BR, Sheet SaveConsentDataProvider)
--                - TB_ERROR_CODE MODULE = 'SaveConsentDataProvider', ERROR_CODE = 18: dataPeriod is not an
--                  active code of DATA_PERIOD_YOUR_DATA. {dataPeriodList} is replaced with the active codes.
--              SaveConsentDataProvider accepts only the active codes of DATA_PERIOD_YOUR_DATA (ACTIVE_FLAG = 'Y'),
--              and the Consent Profile (Your Data) screen shows CODE_NAME for the Period column.
--              Another period is added with a new row of this code type (CODE_ID at most 2 characters,
--              the length of DATA_PERIOD), no code change needed.
--              Values assumed (the BR gives only the codes and their meaning), waiting for AYCAP to confirm:
--                code type name DATA_PERIOD_YOUR_DATA (as CONSENT_TYPE_CODE_YOUR_DATA of script 10),
--                CODE_NAME = Thai text shown on the screen, ETC1 = number of months, ETC2 = English text,
--                LANG NULL, SEQ 1 - 2, error code 18 (the BR lists only error code 0).
--              Run this script BEFORE starting the backend that validates dataPeriod with the codebook:
--              without the rows every Recurring request is rejected with error 18 (and without error 18
--              the response is 500). The backend caches the codebook and the error codes: restart it after the script.
--              Rows that already exist are not inserted again, so the script can run again.
--              The file is UTF-8 and holds Thai text in N'' literals: run it with sqlcmd -f 65001
--              (or open it as UTF-8 in SSMS).
--              Rollback: rollback_scripts/14_ROLLBACK_INSERT_CODEBOOK_DATA_PERIOD_YOUR_DATA.sql
-- Author: Patinan Piriyanont
-- Date: 2026-11-24
-- =============================================

SET NOCOUNT ON;
SET XACT_ABORT ON;
BEGIN TRAN;

INSERT INTO TB_CODEBOOK (CODE_ID, CODE_TYPE, CODE_NAME, PARENT_TYPE, PARENT_ID, LANG, SEQ, ETC1, ETC2, ETC3, ETC4, ETC5, DESCRIPTION, ACTIVE_FLAG, SYNC_FLAG, BU_ID, CREATED_BY, CREATED_DATE, UPDATED_BY, UPDATED_DATE)
SELECT S.CODE_ID, N'DATA_PERIOD_YOUR_DATA', S.CODE_NAME, NULL, NULL, NULL, S.SEQ, S.ETC1, S.ETC2, NULL, NULL, NULL, S.DESCRIPTION,
       N'Y', NULL, 1, N'admin', GETDATE(), N'admin', GETDATE()
FROM (VALUES
    (N'06', N'ย้อนหลัง 6 เดือน',  1, N'6',  N'Last 6 months',  N'Data of the last 6 months (Recurring)'),
    (N'12', N'ย้อนหลัง 12 เดือน', 2, N'12', N'Last 12 months', N'Data of the last 12 months (Recurring)')
) AS S (CODE_ID, CODE_NAME, SEQ, ETC1, ETC2, DESCRIPTION)
WHERE NOT EXISTS (
    SELECT 1 FROM TB_CODEBOOK C
    WHERE C.CODE_TYPE = N'DATA_PERIOD_YOUR_DATA' AND C.CODE_ID = S.CODE_ID AND C.BU_ID = 1
);
PRINT CONCAT('TB_CODEBOOK DATA_PERIOD_YOUR_DATA rows inserted: ', @@ROWCOUNT);

INSERT INTO TB_ERROR_CODE (MODULE, ERROR_CODE, ERROR_DESCP, CREATED_BY, CREATED_DATE, UPDATED_BY, UPDATED_DATE)
SELECT N'SaveConsentDataProvider', 18, N'Data period parameter must be {dataPeriodList}', N'admin', GETDATE(), N'admin', GETDATE()
WHERE NOT EXISTS (
    SELECT 1 FROM TB_ERROR_CODE E
    WHERE E.MODULE = N'SaveConsentDataProvider' AND E.ERROR_CODE = 18
);
PRINT CONCAT('TB_ERROR_CODE SaveConsentDataProvider 18 inserted: ', @@ROWCOUNT);

COMMIT;
