Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 564B3606A320
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mbzQsJFs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8DD3910F008;
	Mon, 30 Nov 2026 13:31:53 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013014.outbound.protection.outlook.com
 [40.107.201.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 89C3910F012
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 13:31:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VZV6sYbQUMOt3QnhD4KIKr0q0xuuTX+eIplCf3Cdf0mg46gbi9zb1gtYDzZpFmzWbvUmVzMERU8+jqTqRULRkaDXjHfQ/GHaLd8x+KY2TNXt0IEdrP00+GZv2Of1Z8R20Kr58JupUesORS6elMVD4ziG2j/o3or1Jan5fCEiPi6e6JN//oT+eEuaHqzQDpPLTRWQ+2MTrfGjSruP4/ff+TyIl+gd8WJe21Sz8orQI46LDUpHjWnS2gCJJvpHpA2JDfzOmBoAIqmWzA3cDCjT11fAAbjc0loNgchtpXJ1SqYxQytr2/OqVR3lcBeU/FCtroz98chgFwPLrmjNzHH7Sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KkXFSl2Mv+sx7GuKHChmxNdoTR6hsNRxRDg6s2Q57sY=;
 b=LfizndfBdsl0Jv5wIQ3qrvixUJpM7p0LVfErY9ZKgeUuOOUj7e7/TL4bhUfTD291VLOrGeyrypnAhbD6KEf8lQEK+NVvwQaLDDw7TIwkXbPhk1Vc9WmrqpEoQ1UXzFWzirItABLflB8k5ORdxkolCUxhJPsBDBGqzZfG3QdlD6ba/PDniNgkAPZB3sFGFMWUZHMMDmrpqvuv1PQaQ7LtJS29Yw31ChRRupsR+IjF1gYdVaXdf+dhlyRz2o53mM/LOJ3LpgRf3p+nNIvN86lq9why0T1XobYjw1m1rafIsOM5ZckILDcfH7sr75v0G6dzAbeBopuAg5s36DEa/BhfcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KkXFSl2Mv+sx7GuKHChmxNdoTR6hsNRxRDg6s2Q57sY=;
 b=mbzQsJFs9kEVJgy/YM0OO+FusYbXcQ48Ur9vR7bej7Pfqf/MWLiQB3WGfWPN6A8mFDz59Dmksw57YeNqq+0SMLlQ+rDNjTZqpkpFzRPl2HsiPbX9sFNzuaUZzy/OAR8gWklzv4GbB2Akna/Y2mJ4DRzIOqEAc3iR2tsU9kBc2QY=
Received: from SJ0PR03CA0289.namprd03.prod.outlook.com (2603:10b6:a03:39e::24)
 by DM6PR12MB4452.namprd12.prod.outlook.com (2603:10b6:5:2a4::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:31:33 +0000
Received: from SJ5PEPF00000206.namprd05.prod.outlook.com
 (2603:10b6:a03:39e:cafe::1e) by SJ0PR03CA0289.outlook.office365.com
 (2603:10b6:a03:39e::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:31:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF00000206.mail.protection.outlook.com (10.167.244.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:31:31 +0000
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 07:31:30 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH 02/28] drm/amdgpu: add mes send host trap API
Date: Mon, 30 Nov 2026 08:30:51 -0500
Message-ID: <20261130133117.3281156-3-James.Zhu@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF00000206:EE_|DM6PR12MB4452:EE_
X-MS-Office365-Filtering-Correlation-Id: 95fefc71-0da8-4e0d-3a68-08df4ee63f2d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: OQfFqaCGlsyFYSnPfd+lIupTWY58k/y3c1NFBOx5NMh4/hXuKQpty+QfNhQJSKuRUZphno7udKnCgA1zVruSu3LGPocdL/JRw0zT5XBhZOvK8FYY1ZCt6koWH38emfukMydKUg4RNULZaMf0d4qUUrL8TaPjFPtJJgOcj/cWgkI9roTmcRkvMq6zpDnNkCI9j6IRwPfHaKbs0si9P3vrJTBXRTQWJMCtcYTiU605FbLzFILTZJ4ndjtImsI5oPXRVXLBzhtnQgfhOvggRGjKxSIkSJ8uWymLvZGDuXLy9A8Ocy8/9zvJFiEy6wM0A9yZZwmJLAoXR8cWip5qi3bd6QT7ALvFIciV+vhS3VMlV+fz2q/O3eohw1gyj9Y5DtsrRZ4rhXlu4ANllPprZdCjfZImtYeVqf2WtPK0CFD7qf+1+kJk3cneFKDTxrsGHJ+HU6543h+l7+x4iJ3EFBL7kmohjnK6sdkNAwrVtsd+ruzdEqPJCJch8dDXN+tqRhbR/Mqg/OcIT2oIaROB6Q6Kr/nQLYoYu45qhQ9nD+2Kjfm6tlmjxPsyii8X+FAmiiVMC6BZsSEyVi4ADcVLXvV9LUkP4N005jrLbcNEoph52H6SqdTlrroxrPl1Ts5aE+eP4rVxLIGCDP5QRAFSm0Sr0nA+LE5KeLk7ty3Vejvk8e4giFPiHLu1TuWIYlcexzRyt260TDfurEs0lyQZwTsmdg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 3jpJmvNyMzLGQzbPfduO1Mbtne0u7NGctCy3OrmppuHR7a0AMj2bu/a+5AN0cG9knxaVCwubwWxYjR0lVWDaArdP1aS7/zOZUjBIco/lpD79TmyY2Z7Xi6aVarjrzmQiyUkglsSRpSOJZJeGI71rAY6nqk2mIke53zIV2TumfFs/Tvr3z9NrBtPgXp4qPpquMoy/NZRiH4bNn4MwZ+qdKChzelgqPWaHeVLMnh9Qq1KjBMi+s3Zm5Hz0JL20q672AfypXYy8uCx2dOUXHJSiDRR8A0DwhVM/L+cjhBeomhB5DrkT3G+EQ+6/S9aC8vFCWYHHq3aMAz7ZCQz2ZUmIxDgYv6Zmuu+yTrBDWaix+/vUVgAej/2PX6QJK948SvPwwZdLYJ+70CDL70NVXevDbB3MJVtHX3NoNG9eBu/Zfjh+2vvmSPp/kLUT3ULXPY67
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:31:31.8247 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 95fefc71-0da8-4e0d-3a68-08df4ee63f2d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF00000206.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4452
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

that allows PC sampling path to request a host trap for a specific
process via the MES firmware.

The function takes the target process's GPU context address
(process_context_addr), the SQ_CMD register fields (cmd, mode, data,
wave_hw_id), and the XCC instance (xcc_id). Setting wave_hw_id to
0xffffffff broadcasts the trap to all waves. When process_context_addr
is 0 the MES firmware will broadcast to all VMIDs and waves.

A new `send_host_trap` function pointer is added to struct
amdgpu_mes_funcs so that hardware-specific MES backends (mes_v12_0,
mes_v12_1) can provide their own implementations. A corresponding input
descriptor struct, mes_set_host_trap_input, carries the per-call
parameters to the backend.

Signed-off-by: James Zhu <James.Zhu@amd.com>
Reviewed-by: Shaoyun Liu <Shaoyun.Liu@amd.com>
Reviewed-by: Vladimir Indic <Vladimir.Indic@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c | 35 +++++++++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h | 21 +++++++++++++++
 2 files changed, 56 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
index 7864afab5b40..a80358ef4f71 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
@@ -761,6 +761,41 @@ int amdgpu_mes_hdp_flush(struct amdgpu_device *adev)
 					     ref_and_mask, ref_and_mask, 0);
 }
 
+int amdgpu_mes_set_host_trap(struct amdgpu_device *adev,
+				uint64_t process_context_addr,
+				uint32_t cmd,
+				uint32_t mode,
+				uint32_t data,
+				uint32_t wave_hw_id,
+				uint32_t xcc_id)
+{
+	struct mes_set_host_trap_input op_input = {0};
+	int r;
+
+	if (!adev->mes.funcs->send_host_trap) {
+		dev_err(adev->dev,
+			"mes send host trap is not supported!\n");
+		return -EINVAL;
+	}
+
+	op_input.xcc_id = xcc_id;
+	op_input.process_context_addr = process_context_addr;
+	op_input.cmd = cmd;
+	op_input.mode = mode;
+	op_input.data = data;
+	op_input.wave_hw_id = wave_hw_id;
+
+	amdgpu_mes_lock(&adev->mes);
+
+	r = adev->mes.funcs->send_host_trap(&adev->mes, &op_input);
+	if (r)
+		dev_err(adev->dev, "failed to send host trap\n");
+
+	amdgpu_mes_unlock(&adev->mes);
+
+	return r;
+}
+
 int amdgpu_mes_set_shader_debugger(struct amdgpu_device *adev,
 				uint64_t process_context_addr,
 				uint32_t spi_gdbg_per_vmid_cntl,
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
index 9a008d6f485b..1de5934b1f2b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
@@ -401,6 +401,17 @@ struct mes_inv_tlbs_pasid_input {
 	uint8_t         flush_type;
 };
 
+struct mes_set_host_trap_input {
+	uint32_t        xcc_id;
+	uint64_t        process_context_addr;
+	/* Below fields are used to fill in SQ_CMD register */
+	uint32_t        cmd;
+	uint32_t        mode;
+	uint32_t        data;
+	/* 0xffffffff indicates broadcast to all waves */
+	uint32_t        wave_hw_id;
+};
+
 enum mes_misc_opcode {
 	MES_MISC_OP_WRITE_REG,
 	MES_MISC_OP_READ_REG,
@@ -520,6 +531,9 @@ struct amdgpu_mes_funcs {
 
 	int (*invalidate_tlbs_pasid)(struct amdgpu_mes *mes,
 			      struct mes_inv_tlbs_pasid_input *input);
+
+	int (*send_host_trap)(struct amdgpu_mes *mes,
+			      struct mes_set_host_trap_input *input);
 };
 
 enum amdgpu_mqd_update_flag {
@@ -670,6 +684,13 @@ int amdgpu_mes_set_shader_debugger(struct amdgpu_device *adev,
 				uint32_t flags,
 				bool trap_en,
 				uint32_t xcc_id);
+int amdgpu_mes_set_host_trap(struct amdgpu_device *adev,
+				uint64_t process_context_addr,
+				uint32_t cmd,
+				uint32_t mode,
+				uint32_t data,
+				uint32_t wave_hw_id,
+				uint32_t xcc_id);
 int amdgpu_mes_flush_shader_debugger(struct amdgpu_device *adev,
 				uint64_t process_context_addr, uint32_t xcc_id);
 
-- 
2.56.1

