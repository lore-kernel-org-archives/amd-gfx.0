Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D56606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 06:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eFgeZ+Ou
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2F10310E3D2;
	Mon, 21 Dec 2026 06:49:07 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011058.outbound.protection.outlook.com [52.101.52.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41EE310E307
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:48:58 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fAcU0RhdmT71BJ1+jMaaxPnfIDKBDcINDNP7MZxnvfwtuksL45d0l5A3fu+RORQ0ifJXDBVokFpfPUOvynFQ2R38kdGYZBqR5L5kdL8ecx2iWVEg8PbtnKZIrCDmfsJzPR4rGJ6QCYAriZZbduLzBtHAwKkaVruDYcdtWenMfA3EzViOurNz0TtPDIeJAV1ozzWFJRAQ5AJJwHEmm+37sAONgkZbr/l24pjmfC8Xa8NABQ9cyh8tgGgKXgvvBFd5bV+QANJYdFThzmCwh0FyDwAPcQkuyhXuIg5lOKxIWZwzUvr4pWUUL2VS/RQN6bdNiD/LALgqdFOEnOtkfL2fFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DMYLNHM2e0P1mOnvqr8i31yMQaXYTlQDK+BJAbqGzQ4=;
 b=v7KfGT4kcyyrGL46FNYHskvoHRAnUlfENb1ECtiirM8oXMmpuCPyBDHaxzfQxKrlUUZRlNZxJ/1apHvmwM3Hbpkww9/MsH007lWlWSVjeSMrAhy2l/HAaYDWv4RBydRJ0i1YUPiTB/zu2580EzZHEKZs5OZXGO/pmgct1iLe0sYr8utOtbwRGok5krzn+p8ZncBVTaqqKdUnQVYhLDS00uX1vvQRLs05a82A1fd+Pebg+PK+BE2NL3H1FVgIp5uBWxQcQBg+txNE9b99MiqcxCwjyrqqvZqhZbQQzqOpGdcm7LOA+iSH0M2OCc8KL+LuM2fvtsuz5KTnCE9YaoSZtg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DMYLNHM2e0P1mOnvqr8i31yMQaXYTlQDK+BJAbqGzQ4=;
 b=eFgeZ+OuDByY4pNv1vXlFtgu9vAbxoGnWC+Cuyce5ekelsVhgNLRuSYaqkAytXzEqBLg3DqJiVOs/KuIN7Aj4TN75dQBWaKdto+u8jSmi3e7IlzAe5vNQEa7mrRcxKz1me1K1f2BPcqqpYy+C0a8OdyDjpuVm+OkVHlXWYeHvIk=
Received: from DS7PR05CA0102.namprd05.prod.outlook.com (2603:10b6:8:56::22) by
 IA1PR12MB6137.namprd12.prod.outlook.com (2603:10b6:208:3eb::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 06:48:54 +0000
Received: from DS2PEPF00007106.namprd05.prod.outlook.com
 (2603:10b6:8:56:cafe::81) by DS7PR05CA0102.outlook.office365.com
 (2603:10b6:8:56::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Mon, 21
 Dec 2026 06:48:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF00007106.mail.protection.outlook.com (10.167.23.69) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:48:54 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 00:48:51 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, <Jinzhou.Su@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>, Tao Zhou <tao.zhou1@amd.com>
Subject: [PATCH 04/30] drm/amdgpu/ras: Standardize bad channel bitmap update
 flow
Date: Mon, 21 Dec 2026 14:47:36 +0800
Message-ID: <20261221064803.1501415-4-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221064803.1501415-1-YiPeng.Chai@amd.com>
References: <20261221064803.1501415-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00007106:EE_|IA1PR12MB6137:EE_
X-MS-Office365-Filtering-Correlation-Id: c1e895e4-a4be-4609-7d82-08df5f2e7adf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|36860700016|82310400026|376014|10067099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261026140227099003|261102123227099003|56012099006|11063799006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: KS6/tfEcwMcGJ2SldLiFphzuZgsHROTrcCeocX6phAafLmZmB0R7fnHR3PsxQJLa8zBzYkII3lxmGksy5/yDtcHP02eV8BPYmipDIrNVs+z0imMtbrg3gomVBPm5pbLHUuSmroIzCKkzkrDOKB6KXYQvrTS+xR4Z0yPQfOFJqxTPFubdVAwIFs4HZJJKJml/Fhjmdu2NeVr+s3m8jc2eJAyMLc5uZW3dideNolZvkP3zoJHnOTRZyrTey4xxxkKJJJMQ4DtR2TOtnrGIDOWPEkiay13gmfPXpKp7Sf8gxO6O5d3jvvPBKWXGNHsTqQmOJWkDjEJGSO0EHfYYzrCc924LAwuSjj4zGttvAdQrDy3BUSJcafRJFL+Cydt45zMEu0ZZD6DZGbArQ5XBD2pYdIdYL+C+5MqPVt/8DW6BOvg7JtfYspwrJJiTikbZJo8GTASlLNcoM3GEaykTmHwTwfVReDYbYnpAo2TPsXX6coPqcPALJ48WbkjZenh2tTLPD48tYBdMcdloJ6UzJPqleKpTKjqQN7Fqh56zwWRQ0pwnA1LoebI9/hSS54YJi8N1O8iLJ8qtdC/YrdFGRENsbKgeaOL99TsO3BeV8yb92Ymz7wrD/tksnwyoELVefmKsT75gnPS2+CUovPZC17zFCDq3t6iurETcdK6Nhbus5ESbqtOfgLAsdLwc1ZginIjlEuzCAm6IJbcfj57/gn8ryg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(36860700016)(82310400026)(376014)(10067099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261026140227099003)(261102123227099003)(56012099006)(11063799006)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ImhJ3GVl/TMxt5SD9bGXXY4DNSczCzqH3h987Osesr20vtWWkkYBmNhYvqPCMmRrhXO7rD+XsffsWUZCXGNOA9y5ULg5B3Rw0x+D97TOAYjpc6XKIalBddVAmZopsbhscVoT0OKb52sHlDrvJQQVQ0t1Df5Bmm5ZmbQb65j4zzTWanIh4S5X2DBJonht1emd2P529oyisrTVd0n8llFWhfoGyvk/FrSC/R9iTVzvh2cyc/TW+bzW066kgBvFLfj/kE6T7BpDJJYturBZ3x3gKlCyhxH4TMk0a5LLLoJYon5i8iwqycOg5BosukUjSFadTj5q8wfd4E0+/ZcOy+TPOLBY5PittyBYeyq/PmFgKj43GKhMjbSlwXIxev5DIU000STmeHjw56/xzTLniGiYcSiOCDOtStd5mRd9eXVsDXJ8/BtNbzhJ0JGglUYX/cMV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:48:54.3654 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c1e895e4-a4be-4609-7d82-08df5f2e7adf
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00007106.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6137
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Standardize bad channel bitmap update flow.

Signed-off-by: YiPeng Chai <YiPeng.Chai@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/eeprom.c    | 36 ++++++++++++++++++++++++
 drivers/gpu/drm/amd/ras/core/eeprom_v3.c | 22 ---------------
 drivers/gpu/drm/amd/ras/core/eeprom_v5.c |  8 ------
 3 files changed, 36 insertions(+), 30 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/eeprom.c b/drivers/gpu/drm/amd/ras/core/eeprom.c
index cb8bd68094b7..8e4d6b053410 100644
--- a/drivers/gpu/drm/amd/ras/core/eeprom.c
+++ b/drivers/gpu/drm/amd/ras/core/eeprom.c
@@ -62,6 +62,22 @@ static bool check_eeprom_i2c_config(struct ras_core_context *ras_core,
 	return true;
 }
 
+static void update_record_channel_bitmap(struct ras_core_context *ras_core,
+	struct eeprom_umc_record *records, u32 nr_records)
+{
+	struct ras_eeprom_control *control = ras_core->eeprom_mgr.ras_eeprom;
+	int i;
+
+	for (i = 0; i < nr_records; i++) {
+		/* update bad channel bitmap */
+		if ((records[i].mem_channel < BITS_PER_TYPE(control->bad_channel_bitmap)) &&
+			!(control->bad_channel_bitmap & (1 << records[i].mem_channel))) {
+			control->bad_channel_bitmap |= 1 << records[i].mem_channel;
+			control->update_channel_flag = true;
+		}
+	}
+}
+
 static int __ras_eeprom_xfer(struct ras_core_context *ras_core, u32 eeprom_addr,
 				u8 *eeprom_buf, u32 buf_size, bool read)
 {
@@ -240,10 +256,21 @@ static int ras_eeprom_reset_table(struct ras_core_context *ras_core)
 {
 	struct ras_eeprom_control *control = ras_core->eeprom_mgr.ras_eeprom;
 	int ret = -EOPNOTSUPP;
+	u32 count = 0;
 
 	if (control->ip_func && control->ip_func->reset_table)
 		ret = control->ip_func->reset_table(ras_core);
 
+	if (!ret) {
+		ras_core_event_notify(ras_core,
+			RAS_EVENT_ID__UPDATE_BAD_PAGE_NUM, &count);
+
+		control->bad_channel_bitmap = 0;
+		control->update_channel_flag = false;
+		ras_core_event_notify(ras_core, RAS_EVENT_ID__UPDATE_BAD_CHANNEL_BITMAP,
+			&control->bad_channel_bitmap);
+	}
+
 	return ret;
 }
 
@@ -267,6 +294,9 @@ static int ras_eeprom_get_records(struct ras_core_context *ras_core, u32 start,
 	if (control->ip_func && control->ip_func->get_records)
 		ret = control->ip_func->get_records(ras_core, start, record, num);
 
+	if (!ret)
+		update_record_channel_bitmap(ras_core, record, num);
+
 	return ret;
 }
 
@@ -279,6 +309,9 @@ static int ras_eeprom_append(struct ras_core_context *ras_core,
 	if (control->ip_func && control->ip_func->append_records)
 		ret = control->ip_func->append_records(ras_core, record, num);
 
+	if (!ret)
+		update_record_channel_bitmap(ras_core, record, num);
+
 	return ret;
 }
 
@@ -291,6 +324,9 @@ static int ras_eeprom_get_eeprom_info(struct ras_core_context *ras_core,
 	if (control->ip_func && control->ip_func->get_eeprom_info)
 		ret = control->ip_func->get_eeprom_info(ras_core, eeprom_info, fast_mode);
 
+	if (!ret)
+		eeprom_info->bad_channel_bitmap = control->bad_channel_bitmap;
+
 	return ret;
 }
 
diff --git a/drivers/gpu/drm/amd/ras/core/eeprom_v3.c b/drivers/gpu/drm/amd/ras/core/eeprom_v3.c
index ba8e1f8c28fb..2cc940ea8611 100644
--- a/drivers/gpu/drm/amd/ras/core/eeprom_v3.c
+++ b/drivers/gpu/drm/amd/ras/core/eeprom_v3.c
@@ -338,13 +338,6 @@ static int ras_eeprom_v3_reset_table(struct ras_core_context *ras_core)
 	ctx->ras_num_recs = 0;
 	ctx->ras_fri = 0;
 
-	control->bad_channel_bitmap = 0;
-	ras_core_event_notify(ras_core, RAS_EVENT_ID__UPDATE_BAD_PAGE_NUM,
-		&ctx->ras_num_recs);
-	ras_core_event_notify(ras_core, RAS_EVENT_ID__UPDATE_BAD_CHANNEL_BITMAP,
-		&control->bad_channel_bitmap);
-	control->update_channel_flag = false;
-
 	mutex_unlock(&ctx->ras_tbl_mutex);
 
 	return res;
@@ -463,13 +456,6 @@ static int ras_eeprom_v3_append_table(struct ras_eeprom_control *control,
 	pp = buf;
 	for (i = 0; i < num; i++, pp += RAS_TABLE_RECORD_SIZE) {
 		__encode_table_record_to_buf(control, &record[i], pp);
-
-		/* update bad channel bitmap */
-		if ((record[i].mem_channel < BITS_PER_TYPE(control->bad_channel_bitmap)) &&
-		    !(control->bad_channel_bitmap & (1 << record[i].mem_channel))) {
-			control->bad_channel_bitmap |= 1 << record[i].mem_channel;
-			control->update_channel_flag = true;
-		}
 	}
 
 	/* a, first record index to write into.
@@ -806,13 +792,6 @@ static int ras_eeprom_v3_read(struct ras_core_context *ras_core,
 	pp = buf;
 	for (i = 0; i < num; i++, pp += RAS_TABLE_RECORD_SIZE) {
 		__decode_table_record_from_buf(control, &record[i], pp);
-
-		/* update bad channel bitmap */
-		if ((record[i].mem_channel < BITS_PER_TYPE(control->bad_channel_bitmap)) &&
-		    !(control->bad_channel_bitmap & (1 << record[i].mem_channel))) {
-			control->bad_channel_bitmap |= 1 << record[i].mem_channel;
-			control->update_channel_flag = true;
-		}
 	}
 Out:
 	kfree(buf);
@@ -1105,7 +1084,6 @@ static int ras_eeprom_v3_get_eeprom_info(struct ras_core_context *ras_core,
 	eeprom_info->record_format_version = hdr->version;
 	eeprom_info->record_count = ctx->ras_num_recs;
 	eeprom_info->max_record_count = ctx->ras_max_record_count;
-	eeprom_info->bad_channel_bitmap = ctl->bad_channel_bitmap;
 
 	return 0;
 }
diff --git a/drivers/gpu/drm/amd/ras/core/eeprom_v5.c b/drivers/gpu/drm/amd/ras/core/eeprom_v5.c
index 9b1795b61cff..ec965cd772b6 100644
--- a/drivers/gpu/drm/amd/ras/core/eeprom_v5.c
+++ b/drivers/gpu/drm/amd/ras/core/eeprom_v5.c
@@ -528,13 +528,6 @@ static int ras_eeprom_v5_reset_ras_table(struct ras_core_context *ras_core)
 	ctx->record_tbl.max_record_count = RAS_TABLE_V5_MAX_RECORD_NUM;
 	ctx->record_tbl.threshold_record_count = control->record_threshold_count;
 
-	control->bad_channel_bitmap = 0;
-	control->update_channel_flag = false;
-	ras_core_event_notify(ras_core, RAS_EVENT_ID__UPDATE_BAD_PAGE_NUM,
-			&ctx->record_tbl.record_count);
-	ras_core_event_notify(ras_core, RAS_EVENT_ID__UPDATE_BAD_CHANNEL_BITMAP,
-			&control->bad_channel_bitmap);
-
 out:
 	mutex_unlock(&ctx->ras_tbl_mutex);
 	return ret;
@@ -713,7 +706,6 @@ static int ras_eeprom_v5_get_eeprom_info(struct ras_core_context *ras_core,
 	eeprom_info->rma_status = ctx->tbl_sts.bank.rma_status;
 	eeprom_info->record_count = ctx->record_tbl.record_count;
 	eeprom_info->max_record_count = ctx->record_tbl.max_record_count;
-	eeprom_info->bad_channel_bitmap = control->bad_channel_bitmap;
 	mutex_unlock(&ctx->ras_tbl_mutex);
 
 	return 0;
-- 
2.43.0

