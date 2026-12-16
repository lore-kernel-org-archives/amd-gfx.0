Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A5E606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 08:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sv+IffIr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0746111250D;
	Wed, 16 Dec 2026 08:17:52 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012069.outbound.protection.outlook.com [52.101.53.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6274C11250D
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 08:17:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mxFRcrlYX0aecL9l9ROPjlU5GEhWAbwkDMglzb9JO7Fsjqbb7rgdRRroCtlupYz4+qpHBeQNih8HN98iQlJ+LGtonGp/tMxT6pmBPqoEP2NmoNpIArGIlVL13+KiuGZUbzyLLdo+1q4Na3J+KZyPpnnlNxO//9JGHee8uPZ/uvQ/41C5eJHLImYl8GCNAWMQAbPrTKJHCasUg/JHAdIlHr/vkQcf0ZuiGrMNNEVHGqUt0YRrQ0zEdaWZh8Jeysiprf5M4MIFxI20TunixcO/uXxPGYT1RzGXf1YTgSODP6c/S4mg7UpQZuSUi8oA5eZLoLmbzP2g+lPpPXE/ZSlsDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oux+Qpm3hiP36vPXAjwQe5PvIP6w5HulgVgV1GfxPm0=;
 b=t5oa1pjyEBUM3fr36+O7w7My4YnM0P9ulBV6gme+5Fazd9RNYU44VHKBM5+hIcH03n6e03GDt8cB4l5piHDmH0Tl6igSwaa08bCzsmfxCGZ71KWUMJGSaSBFABkEgHDC5VdbSZhc+/zB3Vh8ySIC0DNifJ8ZVI3FcqtOOfUGCJc6LAjbIxrH9Eho8OlX3GgdQNya6//qQUqpZZHT8zMvCmyideBtsreYFOchNc40ldK/mKu1i2TXDT4We7qk6obvfN66zooQmNxfUrhY+tr/FWPFWePwpUH00HLiMcG6oVfRqMBta0InujpZ9IM/pgW52a1h9IvxBMvK/bQmTdPw6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oux+Qpm3hiP36vPXAjwQe5PvIP6w5HulgVgV1GfxPm0=;
 b=sv+IffIrtAvoLTDwegk+Kl/QMO4GxyIYE6kVLBJg2kHw+/obZnDBLlcFYlnw6k1d0E3SskUA/xQ5nwvM4n+6GIq86dP2K83HJWq7ZsuShvtnSK2/bR4QLdmr1RaoRWrnRJ/0mVkq3EnUzF9szX0sc8z6DqrI8m1B/ps8+4C8CE4=
Received: from CH0P221CA0015.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:11c::25)
 by CHBPR12MB475823.namprd12.prod.outlook.com (2603:10b6:610:404::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 16 Dec
 2026 08:17:41 +0000
Received: from CH3PEPF0002457F.namprd04.prod.outlook.com
 (2603:10b6:610:11c:cafe::2d) by CH0P221CA0015.outlook.office365.com
 (2603:10b6:610:11c::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 08:17:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH3PEPF0002457F.mail.protection.outlook.com (10.167.252.25) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 08:17:41 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 02:17:40 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 02:17:39 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 <timur.kristof@gmail.com>, <lijo.lazar@amd.com>, <mnovales@amd.com>, "Jesse
 Zhang" <Jesse.Zhang@amd.com>
Subject: [PATCH 04/14] drm/amdgpu/gfx: add callbacks to save and restore a gfx
 HQD
Date: Wed, 16 Dec 2026 16:17:02 +0800
Message-ID: <20261216081733.1981946-1-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PEPF0002457F:EE_|CHBPR12MB475823:EE_
X-MS-Office365-Filtering-Correlation-Id: 9f19bee3-2fd1-47d6-5ea3-08df5b4d0df4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|23010399003|1800799024|36860700016|18002099003|261102123227099003|10067099003|261021121427099003|261026140227099003|261022105027099003|261026121527099003|261028144727099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: xHmbuKQK4UDrFa5Hipqwj6O2ggu3peVddTnFX8M/oYokQ6JXhvydql3hvdPL8vVCdQAPjdtwx66TLr8jRTgp198zz7TbU6ghGdtatw+OgLBCrjknXRuai+XFLbSrnbM4zWcm4hzMFHpKsUfGu5bxaC6lOQ9k6krgQKfOJzjs6EsmeUkQ3ijIuZRlgjsoranwEcY6ZULFmF+nebZjtBHmdtEbqhVMBKilsjk/ApKshMfTa6dV7UpvdYaMLhoNeO+4cDUNz2ZV4NUU9QMUjnIBZgxwbIXOLgJFyzfvtXWkOEK9ZpIKmDWjm63+l7HK0pRulYrzaYzccj0Qce6toMnk/HTj857kcjE/uqnWDMCioxCzPFHdhND4G85eKhlvOxEXSHPLCWVn/Gbq+cu9hBVxyv9Y0oehSQ3ut3ctV0ygkiCqXYKMUUL+PLjNTJ3iRu6lYy9kbkDUE8AWvU9TuP/h7RhWYAIx9WE4z/uXzm8rPu/1IjW3NxMmIK3d2AtwwfVPW5EodK0lBU4nlcawcKF3DOwMvDBOHQ4hWRCX5amS3/uCLOTh8yL0VaoBP5vFOEC6eceHeBYLmQrpo4xAcZPW4RtHL3+QDcqK3JwGoGgzbOacNHBrA9g3o8VmqNEqvNE2qOwYwqlM1XKYQ21x5/2DL7NU29U2c8Xan/Ao27u72OwrEhH4VFzSkCkwhblPW2Tf7YCImodnUPf5NrOWUTmFvA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(23010399003)(1800799024)(36860700016)(18002099003)(261102123227099003)(10067099003)(261021121427099003)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261009223027099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Y3WkZwgiUKBn4ITO9//hD8JIpAENUSYVv2AK34FqD34W75r+L1DW++VbVHb1+ejfGq0ukhTkOdNZoVu03Mu5JHnGwPrA7jH4pOZSExUwBDAdf2IyzZF3Jazj1b32x5X1BJa90IpIN6Ok4Wb6aYmhjSa8Ygtsys0N/tcb1ztJmcmfIoFHYCGLXc9WgEX+3TCa6A4kHw1XZe4uJOaOIP0hw+YJkwDCQIsX081TiuAPVAypCNdsLUrIoQGxscbs9I3XeDaTUEk2s3/Lx8COLqHHHW88xGKiKGcJsnYxu2O6MOMXVCXE4rvq1nM9hov5oFan+45+VQAPsUNdpGYzIrjAlzT0mGVR36l6l1wBysE+PgPduvy3CESbM5sf61RrMOMp+QSUgKp38z8g3v1dUlsGzYZBgL8gABs6Ow77pqNWMbHd8NDt6wHWp0vzvszAYite
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 08:17:41.4064 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f19bee3-2fd1-47d6-5ea3-08df5b4d0df4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH3PEPF0002457F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR12MB475823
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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

