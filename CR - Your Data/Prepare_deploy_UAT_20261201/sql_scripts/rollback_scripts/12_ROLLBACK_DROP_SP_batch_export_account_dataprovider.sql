-- =============================================
-- Script: ROLLBACK_DROP_SP_batch_export_account_dataprovider.sql
-- Description: Rollback script for 12_CREATE_SP_batch_export_account_dataprovider.sql
--              Drop stored procedure batch_export_account_dataprovider (step 1 of batch
--              EXPORT_CM_ACCOUNT_DATA_PROVIDER, CR-YourData section 7.1).
--              Run rollback 13 first: procedure batch_cmaccount_dataprovider_export_file (script 13) calls this one.
--              The rows of the batch in batch_Log_ProcessLoad_Detail_card are kept (log of runs that already happened).
--              The script can run again.
-- Author: Patinan Piriyanont
-- Date: 2026-11-25
-- =============================================

DROP PROCEDURE IF EXISTS dbo.batch_export_account_dataprovider;
