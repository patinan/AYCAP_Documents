-- =============================================
-- Script: ROLLBACK_INSERT_CODEBOOK_YOUR_DATA_BR.sql
-- Description: Rollback script for 10_INSERT_CODEBOOK_YOUR_DATA_BR.sql
--              Deletes the Your Data codebook rows of script 10 from TB_CODEBOOK (BU_ID = 1):
--                - CONSENT_TYPE_CODE 401 - 405
--                - CONSENT_TYPE_NAME 401 - 405
--                - CHANNEL_CD BAY
--                - CONSENT_TYPE_CODE_YOUR_DATA O / R
--              2026-11-25: the former script 04_INSERT_CODEBOOK_CONSENT_TYPE_CODE_YOUR_DATA.sql (CONSENT_TYPE_CODE 401 - 404 before the BR) is merged into
--              this script's pair, so this rollback also covers rollback 04: it deletes 401 - 404 instead of giving
--              them the values of script 04 back.
--              Rows are deleted by key (CODE_TYPE, CODE_ID, BU_ID); BAY only with DESCRIPTION = 'BAY''s Channel',
--              so a BAY row that existed before with another DESCRIPTION is kept.
--              Consent masters of types 401 - 405 stay in CONSENT_MASTER and lose their codebook row: check them first.
--              The script can run again.
-- Author: Patinan Piriyanont
-- Date: 2026-11-12 (merged with the former rollback 04 on 2026-11-25; was 12_ before renumbering on 2026-11-25)
-- =============================================

SET NOCOUNT ON;
SET XACT_ABORT ON;
BEGIN TRAN;

DELETE FROM TB_CODEBOOK
WHERE BU_ID = 1 AND CREATED_BY = N'admin'
  AND (   (CODE_TYPE = N'CONSENT_TYPE_CODE' AND CODE_ID IN (N'401', N'402', N'403', N'404', N'405'))
       OR (CODE_TYPE = N'CONSENT_TYPE_NAME' AND CODE_ID IN (N'401', N'402', N'403', N'404', N'405'))
       OR (CODE_TYPE = N'CHANNEL_CD' AND CODE_ID = N'BAY' AND DESCRIPTION = N'BAY''s Channel')
       OR (CODE_TYPE = N'CONSENT_TYPE_CODE_YOUR_DATA' AND CODE_ID IN (N'O', N'R')));
PRINT CONCAT('TB_CODEBOOK rows deleted: ', @@ROWCOUNT);

COMMIT;
