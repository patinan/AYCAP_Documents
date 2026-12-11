-- =============================================
-- Script: ROLLBACK_DROP_TABLE_batch_cmaccount_dataprovider_export.sql
-- Description: Rollback script for 11_CREATE_TABLE_batch_cmaccount_dataprovider_export.sql
--              Drop table batch_table_cmaccount_dataprovider_export (work table of batch
--              EXPORT_CM_ACCOUNT_DATA_PROVIDER, CR-YourData section 7.1).
--              Run rollback 13 and 12 first: procedure batch_export_account_dataprovider (script 12) fills this table.
--              The table only holds the rows of the last export, so no data is lost.
--              The script can run again.
-- Author: Patinan Piriyanont
-- Date: 2026-11-25
-- =============================================

DROP TABLE IF EXISTS dbo.batch_table_cmaccount_dataprovider_export;
