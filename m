Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C2F8606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 08:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gWSpaLuW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D9FDB1124F8;
	Wed, 16 Dec 2026 08:14:30 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011045.outbound.protection.outlook.com [52.101.52.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED2C61124F8
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 08:14:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WGoD+oO/SM4X0XizFsPswp5if7mKUhN4tAA2pF3idMlXjb+IYyWoCycarErMk586SmKueKgZKhUtP2CbfL/ax6JCmbEY5JaQIZDbybNgWTHU4YjdEBClTH1J3bHVVdRXi8+5Bc25xInZTIVlcIuorkOiS7MP+nOl0rK+/EHzUnFdopph77vpn7i/FBiafCOWGY1acm4x/ORpL1yASeJJUcY5VTwygfQEupyo6W7jdqL1nWPgnHy+2uR8TjYtC1egDVhnQPJUZ4k72Uvbvv8KPGyOrguV7iu7ed/VO5W677lUuhfJ9Lay3ZsQij1kbKBvy/KI54VuOwZo2+8sg9DVPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oux+Qpm3hiP36vPXAjwQe5PvIP6w5HulgVgV1GfxPm0=;
 b=TFoZ2nlWXQkafQcdSzKq1QoWa77KqWTZD7wqOStwPKnyttPdgRDESMLcY81zXCg2+hv/E8hG9xYPnq/u0aRxTb5iu68B3I/J8N7SxLBoqOVQRm7gQc35AnEIJTFo0gtEpba0k0Dvsj6GbAXAiXYzcczYirN8/buhDlGklNI8WyV6f63ldLfo6CWFYJekCaOmT+qieTAm37qpnofS6HKC4G3LDNLzk0aBVE+tLhWeAgzNub6i2fd5GW+FWCdEwyfkk/ARueKkCiFm7P8oM+9tNK1M4/0KQC7NQiztID+gzn/xHZSRj7pn0/c9bJvhJDvI+d4Jf2/fG0+vU/OeaBEh7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oux+Qpm3hiP36vPXAjwQe5PvIP6w5HulgVgV1GfxPm0=;
 b=gWSpaLuW3n62izO5GL2nac37rrVKmydx/8WLLTximM8z6IiH3srpxOSL1s7HLiGHKjNB38e4pb2E8+HPFNTH4OBkUhUi/oZzGtVcpWQOX2MlNNO/TN0LC5EvzgHX94I+TA72oJkIGjQeWbZWgSXF1Mv0MpPi0sLeDmxFreDsjTs=
Received: from DM2PR05CA0008.namprd05.prod.outlook.com (2603:10b6:5:386::10)
 by IA0PPF73BED5E32.namprd12.prod.outlook.com (2603:10b6:20f:fc04::bd2) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Wed, 16 Dec
 2026 08:14:20 +0000
Received: from DSM2EPF0000000E.namprd02.prod.outlook.com
 (2603:10b6:5:386:cafe::52) by DM2PR05CA0008.outlook.office365.com
 (2603:10b6:5:386::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Wed, 16
 Dec 2026 08:14:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DSM2EPF0000000E.mail.protection.outlook.com (10.167.23.8) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 08:14:20 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 02:14:19 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Wed, 16 Dec
 2026 00:14:19 -0800
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 02:14:17 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 <timur.kristof@gmail.com>, <lijo.lazar@amd.com>, <mnovales@amd.com>, "Jesse
 Zhang" <Jesse.Zhang@amd.com>
Subject: rom 982b7193ddd003feaceaf4c368d569da0a27785d Mon Sep 17 00:00:00 2001
Date: Wed, 16 Dec 2026 16:13:16 +0800
Message-ID: <20261216081405.1981029-4-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261216081405.1981029-1-Jesse.Zhang@amd.com>
References: <20261216081405.1981029-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000E:EE_|IA0PPF73BED5E32:EE_
X-MS-Office365-Filtering-Correlation-Id: 2bd6b699-5b11-4e3a-1c68-08df5b4c9618
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|82310400026|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261102123227099003|261026121527099003|261021121427099003|6133799003|261009223027099003|261022105027099003|11063799006;
X-Microsoft-Antispam-Message-Info: 9uGiGQ0MLXaHJX30QCVn9qIytO55iHkYELnwRgl/AUcRoEdih9KCsOLwQwVLQLCQUNRiXyJyS/GzonPntbZ6sCsjwUEJZQq54vO7zZAb9Xh++aLwwfxAybcoT4PoZVLIT3H+n8cFCjWgFBUcsaOONTSxSE8590lU8iTjWIZnsHOp8JNdPl4/u2JRU4cGvq2CpTt+MwwMuxqScQsMEmHYY8qYGsbvPhCgJVTAZW5OnGIl+/fea6QMJCArRAS3tSqXaTTa6uiwvzeotH7AMApWpBk3DHF/0Qjz1uaDPuNghXWGFToA8r7hmLOQVdJlcgFguZk57VYcUnjHvWXKbH6FzbWiIy2gcUZWHhpo+GVzULXh+6ora328Mu6QmNcn/JlvSHqQqEocX4ya49FUUlawye6Dnt3H1OUPnGi7dkR40SbWpkTfrnttqI+wSGejWPcDu5caqWmymIRp/SIPG1vNc3OQ3+NCiySkzsdVvdS++PUNu2xIv/auuPEicAZPu2KWXm3ADR4qatdvtVDadUqdIqRtmksBi4sZYnnCqFsyternW4eDLuOUNOiWOsfEFQb5+3PFDKSRss5fM9G7/1QwSzsQY/BjtaqojE8D4OPYPMfD5R365JrOE03UkiqP3SszGMWo4p9G3yzOs8R570vJecJdDLoMQZdt6UndmoGbf9OKK7I2kfqwxq240mYiMBH/Z8hFGnOBzr5J3GKe9oiwVw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(82310400026)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(261026121527099003)(261021121427099003)(6133799003)(261009223027099003)(261022105027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: HGooZaRNG1xYJ0rET4gxaQP5sdt0Vycd+xC/Q2J+W83oVGZMM91EdkspjjqEZCZ+1dXoeec/sqzWH9e+LuIsQawe+n8yvA4VY5GCmnGSecO7xMBnOx8SM/k5SVqCT7yysKo2i+PM7+ggz5j61Rhs4aF/8tJBLjr5RBfDmn15SASqZaRHz9YeLJ/YRiT/hxD6k3ByLbM+czWb9Lj2AKuBiz17H1AgJoVDjlJcrNGypZz/VIoELp3fP1bv+jsEV4a0caQsB1rVocmdJVXh4Sm3leYVPNBVzu6jruqP9gaNkBEZl+dyzRVtrL7IRUtXfU3VDjLFnm33LzEBdLyDtdsPnCrOV5KqmFE5b98JO0RvLS60q95ZIhPCHamCoZM40VRbA5kCGVPIZ22JCtFZA5pB1Cc7YMwYtOXreXWxNos4BR1O7mo3MEIuy5i7KcS3bCGW
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 08:14:20.2915 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2bd6b699-5b11-4e3a-1c68-08df5b4c9618
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DSM2EPF0000000E.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPF73BED5E32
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PP_MIME_FAKE_ASCII_TEXT,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A gfx engine reset clears the HQD registers of the gfx queues, including
the only copy of the ring position of the queues MES didn't preempt.
MES doesn't save them in the MQD either when the engine hangs.

Add struct amdgpu_gfx_saved_hqd for that state, and gfx callbacks for
the gfx IP, which knows its registers and the layout of its MQD:
- save_hqd() saves the state of the gfx HQD of a doorbell;
- restore_hqd() writes it into the MQD after the reset, for MES to load
  it into the HQD when it maps the queue again.

v4: Rename to save_hqd()/restore_hqd() and struct amdgpu_gfx_saved_hqd
    (Timur).

Reviewed-by: Timur Kristóf <timur.kristof@gmail.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
index 99739b00c35f..ec77f24db0e2 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
@@ -340,6 +340,17 @@ struct amdgpu_gfx_shadow_info {
 	u32 eop_alignment;
 };
 
+/* State of a gfx HQD that a gfx engine reset clears. */
+struct amdgpu_gfx_saved_hqd {
+	u32	doorbell_index;
+	u64	mqd_addr;	/* the MQD loaded in the HQD */
+	bool	on_hqd;
+	u64	wptr;
+	u32	offset;
+	u32	csmd_rptr;
+	bool	connected;	/* the queue the pipe executes */
+};
+
 struct amdgpu_gfx_funcs {
 	/* get the gpu clock counter */
 	uint64_t (*get_gpu_clock_counter)(struct amdgpu_device *adev);
@@ -374,6 +385,17 @@ struct amdgpu_gfx_funcs {
 	/* find the gfx HQD slot (me/pipe/queue) for a doorbell */
 	bool (*detect_hung_queue)(struct amdgpu_device *adev, u32 doorbell_index,
 				  u32 *me, u32 *pipe, u32 *queue);
+	/* save the state of the gfx HQD of a doorbell, if it has one */
+	bool (*save_hqd)(struct amdgpu_device *adev, u32 doorbell_index,
+			 struct amdgpu_gfx_saved_hqd *hqd);
+	/*
+	 * write the HQD state saved by save_hqd() into a gfx MQD, for MES to
+	 * load it into the HQD when it maps the queue again;
+	 * true if the work up to hqd->wptr was dropped
+	 */
+	bool (*restore_hqd)(struct amdgpu_device *adev, void *mqd,
+			    u32 ring_size,
+			    const struct amdgpu_gfx_saved_hqd *hqd);
 };
 
 struct sq_work {
-- 
2.50.1

