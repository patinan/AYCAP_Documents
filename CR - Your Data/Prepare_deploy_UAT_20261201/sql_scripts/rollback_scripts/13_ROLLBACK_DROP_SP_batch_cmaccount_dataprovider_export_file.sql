-- =============================================
-- Script: ROLLBACK_DROP_SP_batch_cmaccount_dataprovider_export_file.sql
-- Description: Rollback script for 13_CREATE_SP_batch_cmaccount_dataprovider_export_file.sql
--              Drop stored procedure batch_cmaccount_dataprovider_export_file (main procedure of batch
--              EXPORT_CM_ACCOUNT_DATA_PROVIDER, CR-YourData section 7.1).
--              Stop the job that runs the batch first.
--              The rows of BatchName = 'batch_cmaccount_dataprovider_export_file' in batch_Log_ProcessLoad_card and
--              batch_Log_ProcessLoad_Detail_card are kept (log of runs that already happened), and procedure
--              batch_export_file_card is not touched (it exists before CR-YourData and other batches use it).
--              The script can run again.
-- Author: Patinan Piriyanont
-- Date: 2026-11-25
-- =============================================

DROP PROCEDURE IF EXISTS dbo.batch_cmaccount_dataprovider_export_file;
