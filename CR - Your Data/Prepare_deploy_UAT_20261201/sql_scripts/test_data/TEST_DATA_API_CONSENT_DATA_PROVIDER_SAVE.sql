-- =============================================
-- Script: TEST_DATA_API_CONSENT_DATA_PROVIDER_SAVE.sql
-- Description: LOCAL TEST DATA ONLY - do not run on SIT / UAT / PROD.
--              Test data for the E2E suite of the API SaveConsentDataProvider (CR-YourData, section 5.1),
--              e2e/tests/api-consent-data-provider-save.spec.ts.
--              Independent of TEST_DATA_CONSENT_PROFILE_YOUR_DATA.sql (masters 401 - 404 of entity AYCAP / TCS),
--              which the other cases of the suite need; either can be run first.
--              Remove it with TEST_DATA_CLEANUP_API_CONSENT_DATA_PROVIDER_SAVE.sql.
--
--              Consent master (CREATED_BY = 'E2EDPTEST', status A, with entity, channel group and TH/EN content):
--                404 v1.0.0, REQUIRED = Y, entity KGS only -> TC-25 (error 11: action other than Y is rejected)
--
--              Entity KGS has no other consent master and no profile, so this master changes nothing else:
--              the consent_id lookup (consent-data-provider.getLatestDataProviderConsentMaster) and
--              VW_CONSENT_MASTER_BATCH.LATEST_VERSION both key on the entity, and master 70060
--              (404 v1.0.0, AYCAP) stays the latest of AYCAP.
--              The script is guarded: running it again inserts nothing.
-- Author: Patinan Piriyanont
-- Date: 2026-11-10
-- =============================================

SET NOCOUNT ON;
SET XACT_ABORT ON;
BEGIN TRAN;

IF NOT EXISTS (SELECT 1 FROM CONSENT_MASTER WHERE CREATED_BY = N'E2EDPTEST')
BEGIN
	DECLARE @Master TABLE (CONSENT_ID BIGINT, CONSENT_TYPE_CODE NVARCHAR(100), CONSENT_VERSION NVARCHAR(10));

	INSERT INTO CONSENT_MASTER (CONSENT_TYPE_CODE, DEFAULT_LANG, DESCRIPTION, CONSENT_VERSION, MAJOR_REVISION, REVISION,
		COMMU_FLAG, CONSENT_STATUS, REQUIRED, CONSENT_OPT_TYPE, CREATED_BY, CREATED_DATE, UPDATED_BY, UPDATED_DATE,
		OPERATED_BY, OPERATED_DATE, EFFECTIVE_DATE, RECONSENT_FLAG)
	OUTPUT INSERTED.CONSENT_ID, INSERTED.CONSENT_TYPE_CODE, INSERTED.CONSENT_VERSION INTO @Master
	VALUES
		(N'404', N'TH', N'E2EDPTEST Your Data Schedule Payments (required accept)', N'1.0.0', 1, 1, N'N', N'A', N'Y', N'OPT_IN',
		 N'E2EDPTEST', '2026-05-20 10:20', N'E2EDPTEST', '2026-05-20 10:20', NULL, NULL, '2026-06-01', 'N');

	INSERT INTO CONSENT_ENTITY (CONSENT_ID, ENTITY_CODE, CREATED_DATE, CREATED_BY, UPDATED_DATE, UPDATED_BY, LATEST_VERSION_FLAG)
	SELECT M.CONSENT_ID, N'KGS', GETDATE(), N'E2EDPTEST', GETDATE(), N'E2EDPTEST', 'Y'
	FROM @Master M;

	DECLARE @ChannelGroup TABLE (CHANNEL_GROUP_ID BIGINT, CONSENT_ID BIGINT);

	INSERT INTO CONSENT_MASTER_CHANNEL_GROUP (CONSENT_ID, CHANNEL_CODE_LIST, SUBJECT_EN, SUBJECT_TH, CREATED_DATE, CREATED_BY, UPDATED_DATE, UPDATED_BY)
	OUTPUT INSERTED.CHANNEL_GROUP_ID, INSERTED.CONSENT_ID INTO @ChannelGroup
	SELECT M.CONSENT_ID, N'CM-WS,SIMPLE-APP,UCHOOSE,MERLIN',
		N'Consent to share Your Data ' + M.CONSENT_TYPE_CODE + N' (required)',
		N'ความยินยอมในการเปิดเผยข้อมูล Your Data ' + M.CONSENT_TYPE_CODE + N' (บังคับ)',
		GETDATE(), N'E2EDPTEST', GETDATE(), N'E2EDPTEST'
	FROM @Master M;

	INSERT INTO CONSENT_CONTENT (CONSENT_ID, LANG_CODE, CONTENT_TEXT, CONTENT_HTML, REVISION, CREATED_DATE, CREATED_BY, UPDATED_DATE, UPDATED_BY, CHANNEL_GROUP_ID)
	SELECT G.CONSENT_ID, L.LANG_CODE, L.TEXT + N' ' + M.CONSENT_TYPE_CODE + N' v' + M.CONSENT_VERSION,
		N'<p>' + L.TEXT + N' ' + M.CONSENT_TYPE_CODE + N' v' + M.CONSENT_VERSION + N'</p>',
		CM.REVISION, GETDATE(), N'E2EDPTEST', GETDATE(), N'E2EDPTEST', G.CHANNEL_GROUP_ID
	FROM @ChannelGroup G
	INNER JOIN @Master M ON M.CONSENT_ID = G.CONSENT_ID
	-- REVISION of the master: consent-master.getConsentContentByConsentId joins on it
	INNER JOIN CONSENT_MASTER CM ON CM.CONSENT_ID = G.CONSENT_ID
	CROSS JOIN (VALUES
		(N'EN', N'I consent to share my data with the Data Consumer - Your Data'),
		(N'TH', N'ข้าพเจ้ายินยอมให้เปิดเผยข้อมูลแก่ผู้ใช้ข้อมูล - Your Data')) L (LANG_CODE, TEXT);
END;

COMMIT TRAN;
