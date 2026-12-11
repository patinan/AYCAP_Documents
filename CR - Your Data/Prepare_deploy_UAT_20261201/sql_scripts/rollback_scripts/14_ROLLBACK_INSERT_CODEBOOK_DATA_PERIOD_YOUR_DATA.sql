-- =============================================
-- Script: 14_ROLLBACK_INSERT_CODEBOOK_DATA_PERIOD_YOUR_DATA.sql
-- Description: Rollback of 14_INSERT_CODEBOOK_DATA_PERIOD_YOUR_DATA.sql: delete the codebook rows of
--              CODE_TYPE = 'DATA_PERIOD_YOUR_DATA' (BU_ID = 1) and error code 18 of
--              MODULE = 'SaveConsentDataProvider'.
--              Deletes every row of the code type, also rows added after script 14.
--              Roll the backend back to the version with the @Pattern ^(06|12)$ check of dataPeriod first:
--              the backend of script 14 rejects every Recurring request when the code type has no row.
--              Restart the backend after the script (codebook and error code cache).
--              Deletes by key only, so the script can run again.
-- Author: Patinan Piriyanont
-- Date: 2026-11-24
-- =============================================

SET NOCOUNT ON;
SET XACT_ABORT ON;
BEGIN TRAN;

DELETE FROM TB_CODEBOOK
WHERE CODE_TYPE = N'DATA_PERIOD_YOUR_DATA' AND BU_ID = 1;
PRINT CONCAT('TB_CODEBOOK DATA_PERIOD_YOUR_DATA rows deleted: ', @@ROWCOUNT);

DELETE FROM TB_ERROR_CODE
WHERE MODULE = N'SaveConsentDataProvider' AND ERROR_CODE = 18;
PRINT CONCAT('TB_ERROR_CODE SaveConsentDataProvider 18 deleted: ', @@ROWCOUNT);

COMMIT;
