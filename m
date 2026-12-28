Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56BE8606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vswKPu5B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C404710ECC5;
	Mon, 28 Dec 2026 02:54:42 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012040.outbound.protection.outlook.com
 [40.93.195.40])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 277B110EB22
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:54:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=McJQdXZckFAf1Jn3gvMHTGggZ0IBBuKQffs+/pYUssPHstg+/wR15WHVj1KBjiZipDRPhbNvEk0NOCe5SFx8IOeLAdcg2IQsUmW4JoHoJw4Fm8OVvpWBuZVCMbJJykStKcHB70EKCLWv2dDh9uM7NMFW1GA4a6bRmNLEbMoHfdua5kdDMeoLGdFuAac5litZBLJJsWVq2wM95tagarkmaW22hdj75glegAIt7C1y6HHj0J2B8z9ukXwS3w8fvaE55fOSuDKopvLjJEqaJZOAYCN0rFM3Rw1SdQix53EksTDL/Zl9L4cOa2uMyqtHlGd0en4QMSOjAuDzsRm7LZ0UKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GopG+DGYZAjVHMEq+2+42Uimdyx+r0yiQQbqC6BKIFc=;
 b=l0QbJMWkOuh2JGh3BJf7BD0CT3mAl90Q6jhgaIJrK3UaCoW04HCBzU/bq94+4U6w1u6YkQxJgdMDk+Gk+62eIpUddUU727QoKPuSLF8cm3xRBpQpO/XCqB95jb9y4d6nZU6cO3pT2tQpkiJuI4nDeCcoZXnpM5GFS3BifJ3atFfSQtFsUGTh+MWoU/qqNaw1iE/LrRVMuouyBGUq8Jf9PqndddC0KM5qaq3JUMKfm9Xfczt7icz5tkw+iHoMEy2YQl3ROO8DqC5iKpZlt3cJH997vDJepBPM8F/R8QWVgjoQF/kN5DYyGHS1/h4PbW5prFuY9Xlru2rUxk1AXzy19A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GopG+DGYZAjVHMEq+2+42Uimdyx+r0yiQQbqC6BKIFc=;
 b=vswKPu5B1oiAMukyK+ivKrPPjzE4kPc9KO9aRf4wIxSlmUbLYzi/25qO9geotBHo3xMpHuxtP4dyIspIvxKbCjFs82UxIkqKf3WDEwhhxV32s1+yMc+2uDSG6ASls4ZyNAbRLihEJgZnnEDyJfvnH9MFF0YVyzFMMn7UD5SAiNI=
Received: from BY1P220CA0012.NAMP220.PROD.OUTLOOK.COM (2603:10b6:a03:59d::8)
 by MW6PR12MB8708.namprd12.prod.outlook.com (2603:10b6:303:242::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:54:27 +0000
Received: from MW3PEPF00001655.namprd21.prod.outlook.com
 (2603:10b6:a03:59d:cafe::85) by BY1P220CA0012.outlook.office365.com
 (2603:10b6:a03:59d::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:54:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW3PEPF00001655.mail.protection.outlook.com (10.167.249.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:54:27 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:54:25 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>
Subject: [PATCH 32/38] drm/amd/ras: report RMA when PMFW flags the device as
 RMA
Date: Mon, 28 Dec 2026 10:51:30 +0800
Message-ID: <20261228025136.2488454-32-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228025136.2488454-1-YiPeng.Chai@amd.com>
References: <20261228025136.2488454-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001655:EE_|MW6PR12MB8708:EE_
X-MS-Office365-Filtering-Correlation-Id: 607f61f2-a544-4d94-8fbd-08df648de339
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|36860700016|376014|82310400026|261223233116899003|22082099003|18002099003|10067099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|260925021911599003|6133799003|11063799006|260925021311599003|56012099006|260925022911599003;
X-Microsoft-Antispam-Message-Info: fNcRgTA5Vm8reVKba5EVw1bIm+dmAc1Zhn2ZfHvcjBD6xI87ngWbrjO4nmyItJEkONBzi/O+dsiCxGM6KVVfOA7ddg2ldZdC8g8gBTPqDPFMJ3PgCBTYnuhW/bgFJgRN+7mkJOl+bwSmFvBWHwzgwrxClqFl7buPMV1aKEKwVAVG26vTKu51DeNISTrI/RsRYuSKW3cZegT1QGFLkc37Lvvo1DxMG9E8DVkf6GaQfEawiTX1BFmsOcYnGns2/mL8TJby1LYDT1ix61F+0FLLTpLrkmP5vTN3cRNwkw61T75aY5NG8/+B1wHGrVq38DQBiYKy+C2dQHKrtk3pYJ0JICtbygPdqg9gi5okfhYuyO2gIMU52vNzAIeOCh1scOE+yY9qdPHfUijUC/ZGeKzrS+JK7PzYlEVHNf/vgiiE/pRePbI4iyZTDNOhavyERkc6CuSGhhLP9oHu/JCe4ubPMARJmEfg5dCFiICzz6N6CSKanap2mmvjGyG+trlB8YIWHL/saHbYGoCfEYOnJCcAj/XNWbv/g5II4QAQUN70npdw0W1fHB0ukLE6+lfreDBahtzIx+B49HOE7C1J2If+SNb6BsPFEC+vmzPZMgHN1XqBqDGj8rl8to20SoOVazTUm/ZuUwFDdgOqL5NSDwsc17tDwAmFTnOCeaP4ay9Ctc4soqF1bVb/5BkNgGq67ElEVb5J1zKlJ6g14F0rt97k4Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(36860700016)(376014)(82310400026)(261223233116899003)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(260925021911599003)(6133799003)(11063799006)(260925021311599003)(56012099006)(260925022911599003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: GFWWs23kxjv0wkiLllaDqj6ORLdt7XwZjcrLheCocbttIv1zNTf3pBTTlZCh+1Vdwm1hSyiU9D336XD2Cxe5otiYfuBkBH2tU2AJ6wQmdCDinbKMoM6G8ilh+scyzc7TT4jB0UYSMS5ds/f390jHAV5BK9GVy2ukSg2xeAtF1Ub29p729O56Vosw6ZMnvmXxQLhJ0hedvMmjzM4hWEDeueZYROzgzoz2Et/lJ43f8c4Tg/lvzd3wQPuEg6QLGc11KkafIl+NXfCCXzeaxAbq9diMW+RY3lPPMjV//ahpjnjkEbPs++aHTDCIkHW9YSkLO+QPw3KoNA2zJSaoD9Hxft1ryfkFUcfcu9HwV2+6iwe/+mIQA7edMYMiy46qJkN9F8QrVOqBt7IczbHn4Apso6CmrB9BXFrXejFKY5pHJq40uocGY7DuS7FUmZ6dW0jp
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:54:27.3889 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 607f61f2-a544-4d94-8fbd-08df648de339
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001655.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB8708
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xiang Liu <xiang.liu@amd.com>

When PMFW reports RMA while no new bad page was added in this pass, the
device is marked RMA and reset without emitting the RMA event, so no RMA
CPER is generated.

Emit the RMA event from the RMA handling in the RAS process thread,
which runs once for every way the device becomes RMA. Bad page updates
only emit it while the device is over the threshold but not RMA.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_process.c | 2 ++
 drivers/gpu/drm/amd/ras/core/ras_umc.c     | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_process.c b/drivers/gpu/drm/amd/ras/core/ras_process.c
index 8044588826b9..ad9fa1649058 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_process.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_process.c
@@ -196,6 +196,8 @@ int ras_process_handle_ras_event(struct ras_core_context *ras_core)
 			.flags = RAS_GPU_RESET_RMA_RESET,
 		};
 
+		ras_core_event_notify(ras_core, RAS_EVENT_ID__DEVICE_RMA, NULL);
+
 		/* Other RMA checks only look at is_rma, keep them consistent. */
 		ras_core->is_rma = true;
 
diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.c b/drivers/gpu/drm/amd/ras/core/ras_umc.c
index c79c981a001f..568995fdab1e 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.c
@@ -705,7 +705,7 @@ void ras_umc_report_badpage_info(struct ras_core_context *ras_core)
 			&ras_umc->last_channel_bitmap);
 	}
 
-	if (ras_core->is_rma || ras_core->bad_page_over_threshold)
+	if (ras_core->bad_page_over_threshold && !ras_core->is_rma)
 		ras_core_event_notify(ras_core, RAS_EVENT_ID__DEVICE_RMA, NULL);
 }
 
-- 
2.43.0

