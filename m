Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4CE8606A31C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=oXu8FGNj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1EB4910F02C;
	Mon, 30 Nov 2026 13:32:16 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012021.outbound.protection.outlook.com
 [40.93.195.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7FBD810F01D
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 13:31:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YnGkN+OH58hKorU7V0Zjya/Jnrw0e2EEfLEN/RjDRY/0wbWxMoWuR0ZCYlkh+LEzYBwEZK/VhvkiB/glVXV0l438xwbWZhciDZRRmHO896kRYc59D8BlhS9EmfsXhfX1xf5wxMt2mR+lZRrIeJSu79sllMCvPSukI4SM4YCNUJmaswhRccsdKKifmlh5NsMTSBb16IpxSCuTRBKbw8ta484FfYIiOXHbnbZTpq7xiMbmBM+zvT/DVXDkZZ2ldvDLjLhFYdz/XJjU/CWNW+S7MyPcLbYh9X/ZYo4SpJVJt6KZajYJb20e3oxVgh+Zk2aKSLrokQFjmY6Esu9BcVyDVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mMm/eSCvTt5TVNU634Xr9Wso8PUMtEyDE/pWvUWmF5E=;
 b=Qrx9TRVyRnSK16H+uOytT1IPOe1upN0i5J6lb4vl5VF+Y60wminzxYRN+ojD1wXOr5oCuWTP+aTyowrdKEMkdHZIYe++9TghSHIbwbqGjisymhrmVwEh5pakc3uRetTO73js0EWgVTpGpVj6sfKq8u5Fr5ciGaLaP+pYyM8Cv/zt9Ru9gKOp68vmcfIiNJkT3AG5hXo22t82zaJFYG/MqBHPJo+Cku53pCUL962qVa9Vchbh2we82JVGv4ziMomZRzVBoDh7Y/HGqAPrImtzJHhkbsZAbEvZ2/QxcMJf+XdKrqF4Msla5PsVivmZHD0g92rXCSZnPDovX7jEMe2xPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mMm/eSCvTt5TVNU634Xr9Wso8PUMtEyDE/pWvUWmF5E=;
 b=oXu8FGNjjewMhV1hDfKLGou19I845/iJmpq1HXrrTiI320RPPPAcmCnOIiyvkIsTmlXga+kUqrbZoSZiDcSOWEuCN8nqWdqvjEvl7DK7Pd4JDkKeanzfygejs0Eckg2fp4gDMr6ypG2wH4oVceHPX1BB1oopu9ADScP6ZF5tEWs=
Received: from SJ0PR03CA0300.namprd03.prod.outlook.com (2603:10b6:a03:39e::35)
 by CY8PR12MB7340.namprd12.prod.outlook.com (2603:10b6:930:50::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:31:42 +0000
Received: from SJ5PEPF00000206.namprd05.prod.outlook.com
 (2603:10b6:a03:39e:cafe::7a) by SJ0PR03CA0300.outlook.office365.com
 (2603:10b6:a03:39e::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:31:42 +0000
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
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:31:42 +0000
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 07:31:41 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH 20/28] drm/amdgpu/gfx12.1: implement the PC sampling host trap
 callback
Date: Mon, 30 Nov 2026 08:31:09 -0500
Message-ID: <20261130133117.3281156-21-James.Zhu@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF00000206:EE_|CY8PR12MB7340:EE_
X-MS-Office365-Filtering-Correlation-Id: ca38281a-c0e8-4c72-d811-08df4ee6453d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|5023799004|11063799006|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: XYAX0FkdgnL4Xj7q/wgYE2TXjr7/apf1BU5/ULe3qogfNTQj6/zeK7kIfHZC8D6x9BSmgLJTNJsqAAuvzoSiFE/F/5Hm9MsSlaRGwjq6zbugxI8sY3hvyrE5mc9vt7i+RjvJTNCbAMVWXEjWmHzSKenx2UrMYi/sseXcQl91bwTK1hrBbh2YmDQERF6ZDxI+S1DauG4SNV5dnWpm92RHrBbNkmUCxvkaEpmtpFbnS0Uy3+c0lWEJ7NhesZjAzK3mNBSkehHEXV65QbGhPJUN4WcXPdmPcGclJXf+MOBHVljehZy/mEIm7fNWjGJchJ1m7h4KD7hJSR0B4AcFaS8M41hSHVY/f2r80UMR7ZX+JhKTlHGn9j+M36Okn76cIk/WS1gIsVSDf1P9c4nNVjmiY2Fm4yFF3wBBk/MDVmpmejbYlgxmtXOue0Av39WCgr/N888pdgZeGvvU9WJS5SmbfkGYk5Tqwbovkq07Xk/4hP26U2Wl6PGYwtAp2dIXZtOpxo31j2hRR6YJHoTRFK3dFXiT+FHzgPNcNHUbdfeHQbaj5K1EopTHayM1M7BmitSufsVRVUsLN/fFzhK2gGxU55TUoE2bYFXOJpnWtblGBkgr+2qjskRYiTi7Lhi2UhmtFMOmCTgeOHSPvrUIU+DqHFT7LtFjHFGu9N72+S/PSc5kzC7a9/4MUtoOL7rgwZKP40YwArXAA5Z52r1BPCAnfw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(5023799004)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /fZ6kJXf9zP9OewxikjytFz7pcXkNP1xvbaCdepZN2Rjw5nNszgXBbF4BvdS1QpSYXJiyh56QZX2S2Vr9jaXD/CW3HiM3oidHuH0k/pBuv/iHcn+Mo+qHnomrs0A8zPMZpo2TUGi9O7veJdmelVK/UPg2B0imnWvoFuVnAcRm+Nx7rq9Kz+73EqrN0t69dnSMofCYgpTHfbyEqgBDYE73EmduPPcqYF/k9rz2Tg41rupm36AkRhutz4QnDBWDZOIaAG76K5lMNm5xANya2mB+C1zsRpdNk3WwI8eCjdP91e/6mdpWVrtdPoXt1qOGDqWkH1L9w0l26ciObAqlibaGcDzTjWRulGvs4y9K32VcKXY2By6CqcWYdTeavR1MPUe32a53mDyJuI7GvO1xsDncf1VrInS1gse3fLN+4ACUPNTl7sS46VvMo6nO7Nca51T
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:31:42.0017 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ca38281a-c0e8-4c72-d811-08df4ee6453d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF00000206.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7340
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

Provide trigger_host_trap for GC 12.1.0. As on gfx12.0 the host trap is
sent through MES, as a trap command with trap ID 4 for one wave slot;
each call moves on to the next of the 16 slots. MES is given the logical
instance.

Nothing calls the callback yet.

Signed-off-by: James Zhu <James.Zhu@amd.com>
Assisted-by: Claude:claude-fable-5-2 checkpatch
---
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c | 31 ++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
index 0fa4a3cefaa3..1273370f2438 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
@@ -2855,6 +2855,36 @@ static uint64_t gfx_v12_1_get_gpu_clock_counter(struct amdgpu_device *adev)
 	return clock;
 }
 
+/* the trap ID the trap handler of a wave gets for a PC sampling host trap */
+#define GFX12_1_PCS_HOST_TRAP_ID	0x4
+/* the number of wave slots a PC sampling host trap cycles through */
+#define GFX12_1_PCS_WAVE_SLOTS		16
+
+/*
+ * As on gfx12.0, trap one wave slot per call and move on to the next. The
+ * trap is sent through MES, which is given the logical instance.
+ */
+static int gfx_v12_1_trigger_host_trap(struct amdgpu_device *adev,
+				       u64 proc_ctx_gpu_addr,
+				       u32 *target_wave_slot, u32 inst)
+{
+	int r;
+
+	r = amdgpu_mes_set_host_trap(adev, proc_ctx_gpu_addr,
+				     SQ_IND_CMD_CMD_TRAP,
+				     SQ_IND_CMD_MODE_SINGLE,
+				     GFX12_1_PCS_HOST_TRAP_ID, *target_wave_slot,
+				     inst);
+
+	*target_wave_slot = (*target_wave_slot + 1) % GFX12_1_PCS_WAVE_SLOTS;
+
+	return r;
+}
+
+static const struct amdgpu_gfx_pcs_funcs gfx_v12_1_pcs_funcs = {
+	.trigger_host_trap = gfx_v12_1_trigger_host_trap,
+};
+
 static int gfx_v12_1_early_init(struct amdgpu_ip_block *ip_block)
 {
 	struct amdgpu_device *adev = ip_block->adev;
@@ -2873,6 +2903,7 @@ static int gfx_v12_1_early_init(struct amdgpu_ip_block *ip_block)
 	}
 
 	adev->gfx.funcs = &gfx_v12_1_gfx_funcs;
+	adev->gfx.pcs_funcs = &gfx_v12_1_pcs_funcs;
 
 	if (adev->gfx.disable_kq)
 		adev->gfx.num_compute_rings = 0;
-- 
2.56.1

