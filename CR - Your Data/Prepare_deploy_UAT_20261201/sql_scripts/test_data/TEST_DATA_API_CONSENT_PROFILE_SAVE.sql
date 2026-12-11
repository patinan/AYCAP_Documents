-- =============================================
-- Script: TEST_DATA_API_CONSENT_PROFILE_SAVE.sql
-- Description: LOCAL TEST DATA ONLY - do not run on SIT / UAT / PROD.
--              Test data for the E2E suite of the API SaveConsentProfile (CR-YourData, section 5.2.1),
--              e2e/tests/api-consent-profile-save.spec.ts.
--              Independent of the other TEST_DATA_*.sql scripts; any of them can be run first.
--              Remove it with TEST_DATA_CLEANUP_API_CONSENT_PROFILE_SAVE.sql.
--
--              Consent master (CREATED_BY = 'E2ESPTEST', with entity, channel group and TH/EN content):
--                404 v1.0.0, CONSENT_STATUS = D (Draft), REQUIRED = N, entity TLAB only
--                -> TC-31 (error 22 does not depend on the status of the consent master)
--
--              Entity TLAB has no other consent master and no profile, so this master changes nothing else:
--              the consent_id lookup of SaveConsentDataProvider (consent-data-provider.getLatestDataProviderConsentMaster)
--              takes status A only and keys on the entity, and VW_CONSENT_MASTER_BATCH.LATEST_VERSION keys on
--              the entity list, so master 70060 (404 v1.0.0, AYCAP) stays the latest of AYCAP.
--              LATEST_VERSION_FLAG = N because a draft is not a published version.
--              The script is guarded: running it again inserts nothing.
-- Author: Patinan Piriyanont
-- Date: 2026-11-10
-- =============================================

SET NOCOUNT ON;
SET XACT_ABORT ON;
BEGIN TRAN;

IF NOT EXISTS (SELECT 1 FROM CONSENT_MASTER WHERE CREATED_BY = N'E2ESPTEST')
BEGIN
	DECLARE @Master TABLE (CONSENT_ID BIGINT, CONSENT_TYPE_CODE NVARCHAR(100), CONSENT_VERSION NVARCHAR(10));

	INSERT INTO CONSENT_MASTER (CONSENT_TYPE_CODE, DEFAULT_LANG, DESCRIPTION, CONSENT_VERSION, MAJOR_REVISION, REVISION,
		COMMU_FLAG, CONSENT_STATUS, REQUIRED, CONSENT_OPT_TYPE, CREATED_BY, CREATED_DATE, UPDATED_BY, UPDATED_DATE,
		OPERATED_BY, OPERATED_DATE, EFFECTIVE_DATE, RECONSENT_FLAG)
	OUTPUT INSERTED.CONSENT_ID, INSERTED.CONSENT_TYPE_CODE, INSERTED.CONSENT_VERSION INTO @Master
	VALUES
		(N'404', N'TH', N'E2ESPTEST Your Data Schedule Payments (draft)', N'1.0.0', 1, 1, N'N', N'D', N'N', N'OPT_IN',
		 N'E2ESPTEST', '2026-05-20 10:20', N'E2ESPTEST', '2026-05-20 10:20', NULL, NULL, '2026-06-01', 'N');

	INSERT INTO CONSENT_ENTITY (CONSENT_ID, ENTITY_CODE, CREATED_DATE, CREATED_BY, UPDATED_DATE, UPDATED_BY, LATEST_VERSION_FLAG)
	SELECT M.CONSENT_ID, N'TLAB', GETDATE(), N'E2ESPTEST', GETDATE(), N'E2ESPTEST', 'N'
	FROM @Master M;

	DECLARE @ChannelGroup TABLE (CHANNEL_GROUP_ID BIGINT, CONSENT_ID BIGINT);

	INSERT INTO CONSENT_MASTER_CHANNEL_GROUP (CONSENT_ID, CHANNEL_CODE_LIST, SUBJECT_EN, SUBJECT_TH, CREATED_DATE, CREATED_BY, UPDATED_DATE, UPDATED_BY)
	OUTPUT INSERTED.CHANNEL_GROUP_ID, INSERTED.CONSENT_ID INTO @ChannelGroup
	SELECT M.CONSENT_ID, N'CM-WS,SIMPLE-APP,UCHOOSE,MERLIN',
		N'Consent to share Your Data ' + M.CONSENT_TYPE_CODE + N' (draft)',
		N'ความยินยอมในการเปิดเผยข้อมูล Your Data ' + M.CONSENT_TYPE_CODE + N' (ฉบับร่าง)',
		GETDATE(), N'E2ESPTEST', GETDATE(), N'E2ESPTEST'
	FROM @Master M;

	INSERT INTO CONSENT_CONTENT (CONSENT_ID, LANG_CODE, CONTENT_TEXT, CONTENT_HTML, REVISION, CREATED_DATE, CREATED_BY, UPDATED_DATE, UPDATED_BY, CHANNEL_GROUP_ID)
	SELECT G.CONSENT_ID, L.LANG_CODE, L.TEXT + N' ' + M.CONSENT_TYPE_CODE + N' v' + M.CONSENT_VERSION,
		N'<p>' + L.TEXT + N' ' + M.CONSENT_TYPE_CODE + N' v' + M.CONSENT_VERSION + N'</p>',
		CM.REVISION, GETDATE(), N'E2ESPTEST', GETDATE(), N'E2ESPTEST', G.CHANNEL_GROUP_ID
	FROM @ChannelGroup G
	INNER JOIN @Master M ON M.CONSENT_ID = G.CONSENT_ID
	-- REVISION of the master: consent-master.getConsentContentByConsentId joins on it
	INNER JOIN CONSENT_MASTER CM ON CM.CONSENT_ID = G.CONSENT_ID
	CROSS JOIN (VALUES
		(N'EN', N'I consent to share my data with the Data Consumer - Your Data'),
		(N'TH', N'ข้าพเจ้ายินยอมให้เปิดเผยข้อมูลแก่ผู้ใช้ข้อมูล - Your Data')) L (LANG_CODE, TEXT);
END;

COMMIT TRAN;
