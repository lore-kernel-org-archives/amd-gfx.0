Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C3C606A32A
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2sraKsHG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 27FA810F016;
	Mon, 30 Nov 2026 13:32:05 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010009.outbound.protection.outlook.com [52.101.56.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A22F510EDA4
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 13:31:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DE3LghkBCuBis6BN/KuEfUAKQCqgGBqQhkwWxrR36wXCE/LkjMfUTfuh4UwF3Y51cu10jT16A7sGPUxH7od3flBUvofGPdKUy77Xp0c19DCSZlZlSbiZT1OKeY5i1cdtnILeiJ1htcwlAQuxTSErUEDyak8o8xWs9m6rjR0lslk0iC7DGEHQ+5Sq1iJ4c/EIgxY5N7ZtSpe70G656EwzABGqUODjfH1qnTUMRisRfXv4YT4gJhJOerG9l7yXV4W+oPKT8L7ONW+4/2I7OZjx2TIXgYzWXN52SKsNvuCkuUkAkR5hkY2fN0N1ZACCiInuDFgbUQrKXEw8/l/3HSia6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tMCMTRoQkcEok+ZAMTXV9Eb2RrwuwV6Meckg22L1IDw=;
 b=wcxoXLtlfyWmJXBQlXP6wpAYxJ/bMUUEtIncdLudJ3akO0+ls1CHqSMJgFzmVZK81iW4p09Etjp36We3/gTVAOJgWXGTEA9+HACf0f33SHGPmsKFjY6lI0yxcg0dRk8oatrRIfiEW5WqG5NifXz3488UAZtWNIVAdlEf9RX8z7OL66QpjZY/8gxzfLzPm0EIzxbIp5E5oF+BH4hRABUxqAC2w8vOpkomadGcd6gY1Kvh/e6Fa7dA5kxWrfkOllkyIxsIExFMW9TSrkSUauWwGQo9KkHUZr6sXvV+V93eTdf8TaLrHy/xTPIdsexWFo1W9numUEW0ixoOxX2VZOufyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tMCMTRoQkcEok+ZAMTXV9Eb2RrwuwV6Meckg22L1IDw=;
 b=2sraKsHGP6NeU0AeIoD4x2CDDV45kcTAyS94APBZP3viVnzN5oiICn0fUna+i0LNQI7s+Rq9u9FPPD5B4hCfTPIvMxFP7N7/+ZVV5lgu+zQhb4/2bqwj8D9gsSlWLub+jRXuyTotBBNmAk8oB7OxwYUenZrIQT6RDxsIOo+Ih8c=
Received: from BY5PR16CA0009.namprd16.prod.outlook.com (2603:10b6:a03:1a0::22)
 by SN7PR12MB7177.namprd12.prod.outlook.com (2603:10b6:806:2a5::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:31:43 +0000
Received: from SJ5PEPF00000205.namprd05.prod.outlook.com
 (2603:10b6:a03:1a0:cafe::53) by BY5PR16CA0009.outlook.office365.com
 (2603:10b6:a03:1a0::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:31:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF00000205.mail.protection.outlook.com (10.167.244.38) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:31:41 +0000
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 07:31:41 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH 19/28] drm/amdgpu/gfx12: implement the PC sampling host trap
 callback
Date: Mon, 30 Nov 2026 08:31:08 -0500
Message-ID: <20261130133117.3281156-20-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130133117.3281156-1-James.Zhu@amd.com>
References: <20261130133117.3281156-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF00000205:EE_|SN7PR12MB7177:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b5962be-49cd-4580-68a3-08df4ee64502
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|376014|23010399003|1800799024|6133799003|22082099003|18002099003|11063799006|5023799004|56012099006|261026121527099003|261009223027099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: nb0uktFSiuhZQTssYY90gfxRMKnYxvkBv7aYLaOtlIENCJcObCpyBl+8Q6s9DhaQJjU2k9nI105Wxu/EKv5iPdfwdBx4++ZRHX5CjmKqCdOynBlZfIntcslKQjI9JmMkZBlCj9eYwOOEmSmIr9Alle35xlBCSt74opFoNYEfNxBLBRgX5ViLHUlKTukw9e1NxUgWNAP9LX4BsqEcT+v+PoH8cZvjzh4bhvcv6H4VdpzKkw17tuUQq5ZiqGRhkgkl25iHymu1Wy/93d1F+yFdmZj7LgNrx+qzLmbfqZxhDIGjXL+04NVLFbR+O6cTKQ1gApMUrZlkrxDeXVDzjhxdfBSAmGclSld0CO5ncboFfzXejsNaJyhUaOnsHA36e2ZZ0Sr4UZVT0K9XURgs3SfzFC/sjzMOw10bnMJ0qCc2TMTR/pbx6/B4VQQLiLk0nKUqL1FPVc1pD5s3e3XpFf5RKfuYqZEUuAyCqIpdvMw+BP4wiGCjchr7zdHJXEOLe1Dm/Yo3D4MWukiBW6OJUb6mZcW3zspewW0BMn/uZJwWvAMWDUKFrkmX8MiZooe8S14z75SCAvyVPY9TNfLyNX20EeRsWU2egZONNYrQNMvRTo6sKS01jblXryJ/tgw9rLJ3LJnA+yjOdEJjZcnUB+E13QmCPKORg3JbsEXxJsFAfY79/5tzSxQkhwRnEuUjtjC6SoHse4xRdzcUdwO8SxtZug==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(376014)(23010399003)(1800799024)(6133799003)(22082099003)(18002099003)(11063799006)(5023799004)(56012099006)(261026121527099003)(261009223027099003)(261102123227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: d8jlIvFPPBBS5fuuFhepbky36HM3GruDkvYJwuzbf+kQ7qS4a/GTwUxFEqzIp0uGaMI4pPoL0TLxg+O2ZrNGkMn6vzNEi1bsCMqE5C7tB1aUPrQHHtaggkxC2I5oOtK9zPZ54JyfB7XE7DILH2Y3FzfqY0t5cBUyyPvn1kZ6yaLa1b2p8UX4Rjnf9kIb5XSw6NHokfCp00NiMnpzwzXVbAZURC6fgrW0yeFRqQxmrMxtD96VC/cxVmh7BbVwS5ypbWZzJbCNpfET8nBAd+pcHgPjl08MDKv30Ht3CHJPIPaZKQvPLQXmPm0OcR8j9tHR2QR/irpFXU+d7pCvIbqPaecYxqNLMfu3FZLfAwg85xIh0mI3PMRj6LhxuAeiFBLN9IidgtK8eypMgEWUsx1fE2Rmx27m4hsQOw9o08LPMazC3dx9r0d/nOxahrgXCpN2
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:31:41.6138 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b5962be-49cd-4580-68a3-08df4ee64502
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF00000205.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7177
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Provide trigger_host_trap for GC 12.0.0 and 12.0.1. The host trap is
sent through MES with amdgpu_mes_set_host_trap(), as an SQ trap command
with trap ID 4, which is what the trap handler expects for a PC sampling
host trap.

gfx12 cannot trap all the waves of a WGP at once, only one wave slot of
each of its SIMDs, so each call traps one wave slot and advances the
caller's slot to the next of the 16 slots.

Nothing calls the callback yet.

Signed-off-by: James Zhu <James.Zhu@amd.com>
Assisted-by: Claude:claude-fable-5-2 checkpatch
---
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c | 33 ++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
index cf7e4eb5d5f3..4b1c11c4eb31 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
@@ -3900,6 +3900,38 @@ static uint64_t gfx_v12_0_get_gpu_clock_counter(struct amdgpu_device *adev)
 	return clock;
 }
 
+/* the trap ID the trap handler of a wave gets for a PC sampling host trap */
+#define GFX12_PCS_HOST_TRAP_ID		0x4
+/* the number of wave slots a PC sampling host trap cycles through */
+#define GFX12_PCS_WAVE_SLOTS		16
+
+/*
+ * gfx12 cannot trap all the waves of a WGP at once, only one wave slot of
+ * each of its SIMDs. So trap one wave slot per call and move on to the next.
+ * The trap is sent through MES, which is given the logical instance; MES
+ * 12.0 has a single instance and does not use it.
+ */
+static int gfx_v12_0_trigger_host_trap(struct amdgpu_device *adev,
+				       u64 proc_ctx_gpu_addr,
+				       u32 *target_wave_slot, u32 inst)
+{
+	int r;
+
+	r = amdgpu_mes_set_host_trap(adev, proc_ctx_gpu_addr,
+				     SQ_IND_CMD_CMD_TRAP,
+				     SQ_IND_CMD_MODE_SINGLE,
+				     GFX12_PCS_HOST_TRAP_ID, *target_wave_slot,
+				     inst);
+
+	*target_wave_slot = (*target_wave_slot + 1) % GFX12_PCS_WAVE_SLOTS;
+
+	return r;
+}
+
+static const struct amdgpu_gfx_pcs_funcs gfx_v12_0_pcs_funcs = {
+	.trigger_host_trap = gfx_v12_0_trigger_host_trap,
+};
+
 static int gfx_v12_0_early_init(struct amdgpu_ip_block *ip_block)
 {
 	struct amdgpu_device *adev = ip_block->adev;
@@ -3922,6 +3954,7 @@ static int gfx_v12_0_early_init(struct amdgpu_ip_block *ip_block)
 	}
 
 	adev->gfx.funcs = &gfx_v12_0_gfx_funcs;
+	adev->gfx.pcs_funcs = &gfx_v12_0_pcs_funcs;
 
 	if (adev->gfx.disable_kq) {
 		adev->gfx.num_gfx_rings = 0;
-- 
2.56.1

