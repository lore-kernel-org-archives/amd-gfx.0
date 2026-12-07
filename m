Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF8A606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4VKwC+fU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2AB5610F16A;
	Mon,  7 Dec 2026 10:20:00 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011031.outbound.protection.outlook.com
 [40.93.194.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5FAAB10F16A
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:19:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LoLqzFaiq0TXufA0A242K+qUjJTmFjW9any3mX3WOKENWdsY4wKU6MEFvCmHXfrfde4d0V/Oz3CrRlu918Uppqo41HRMqOYw9CwG3unO/AoExWCB82s7weOV+bLMH7z8UjfxkHV4UMiFk+GKahmivb171pUX3pmwqHjmA+EcvZz/PiSxlC7AAMoEJZnNpEZgjG0e9uGrpitbZ9ERrc/6Qp/KM9vdblhOALkcpqeK1ftH6SzebSeD9d8lHyUAkZyBLg1DL3HJoVzPGhJ90SduXKRQ+SZXNI3FqYQ1nJWPCj1Sechz4Zk9gxsUCC/8eANYkx6pyHvx48xWHwKlGLF95Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CQ/ldqpx2VdQL5dXJJObLG60EyA7iAFK0XvKVJPYYKU=;
 b=nqLDHfvFPyIN+UDdVT05aRGO7LazOOnguCXNPQuOmUowWLyLajegOVqWlKPyJoTUmTv9AaD4qNKf91ZlucxA8grE3FH0oEw9PwCdofdwaq+l5KWuxXk2SSCr3jadLmP6PRjlOi2EidxQbKtlDMn9fCtFrpmW7gEFtrFrvwlUrgMPFtTAbMd02PjpV25DxYgpktDV7P68KXDZb+abvfctUzgpMufYCqEDbJHPi5HxA5WI2BMJaySqe8JW7Q04b09j3gvYpYbDJ8bYQNIfH4ImBJFflPjW70PqlciIC0Z+W6jld1TMrBrx/DubQ7brB8Ah7IW8vXgNks3H1om/8AILEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CQ/ldqpx2VdQL5dXJJObLG60EyA7iAFK0XvKVJPYYKU=;
 b=4VKwC+fUZ1myyNFnmhhp7c+FJGUYP3Skcxt0qI0JUvTtaFXd1S6LXLXT2GKkjAYPUFnUeac4dZ3XWsRFadVsm6HHiYmi50Ii5sD7pi/d8j1VcZTZkgi6Q2CrCua2IWX6SIKnGobI5/EGNOrpF3NpA494bxN55FNYI8b/KKRegGE=
Received: from CH0PR04CA0066.namprd04.prod.outlook.com (2603:10b6:610:74::11)
 by PH7PR12MB6657.namprd12.prod.outlook.com (2603:10b6:510:1fe::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:19:46 +0000
Received: from MN1PEPF000793FA.namprd05.prod.outlook.com
 (2603:10b6:610:74:cafe::42) by CH0PR04CA0066.outlook.office365.com
 (2603:10b6:610:74::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:19:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MN1PEPF000793FA.mail.protection.outlook.com (10.167.249.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:19:46 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:19:45 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:19:45 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:19:44 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 23/69] drm/amd/sriov: add GFX 13.0.1 clock
 gating update
Date: Mon, 7 Dec 2026 18:19:43 +0800
Message-ID: <e0b567adcb4d7c71c90be0017fef0b15ec1b7f45.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN1PEPF000793FA:EE_|PH7PR12MB6657:EE_
X-MS-Office365-Filtering-Correlation-Id: 471626c3-c8ea-4e2c-0570-08df544b9e0f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|36860700016|376014|82310400026|18002099003|22082099003|10067099003|260925022911599003|260925021911599003|260925021311599003|56012099006|261021123027099003|261021121427099003|261026121527099003|261009223027099003|261102123227099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: viYbT3s6WUUQ1eBrz9mH7WYUDgyY/dw9cEzwpCc5FiWm+VPm2XbHYVr6Ny9X3Hs/86AZZGBolZ71XmpRknvGTiAtqWuyHF+hJUQmjCxPXq6HOSpT0oDcLUz2KKeHiQCFJj6JveCwgmnpleDKVkJ+LGhReZe0F94w5gzY/VEmclQ31kyEl/OzBf2bO47Bo7tp5OUFEjslw6k89DyZKVMtC6aphGK6ZYWcc6acgjFtIAdPsCvhVGoHU2Hyex2GvTlTuM73VRCdCN0K5bHSCaebl+gWvHE4c1kUq+y5etb+zi7tJe5y8KSd3zoS2j9fA32GMp2/Bjp9cWNYsNG/ui+jcgxQ4Tnx8AVjjYWdBLVaK7gw6gl1ATsd/qMG23wliXwVlunSux6q9BNFVfnSnSc6A3nw5QNZ0pK2GkTM/kSOvN6cFOJS2iiW23TIe7puree30Pou+bXJuU8T5VM7xnF9Cky58c8bp/k4IA+BJSB+Ddt1l+F18YUVA0uDMBR2EgYrUa94F2dmB3f9jmlA9UQzRULDxoZ4E0MPpVBs6819iyHI2++3PHJoflxrALlsXZ9uN1JsfjoiXRFIvo9R6EzeYvXSRq9Iv9IOnwwSp7OBeIBhGpqf/v3S28QAPDS9gbSTaKfciArdL9Uys7l0k/YQKA+egNj8ulSWAm1mtec/YLy+ItGHOcLzoPTmxHDHGR/240y/YtnikVl+z+ITZe5hCw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(36860700016)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(56012099006)(261021123027099003)(261021121427099003)(261026121527099003)(261009223027099003)(261102123227099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: CdL0ncVD4r4SOd8dssf2ILb68NBSUBm5EV+B8DnL27tTSXs/q+REoVrnByu+ToDtEMBSGwsELLHu5LvVs0jxE/CUW2Y3swKvSFlhfY+d+gsCTynppWvFXhdWhVcX2YIfyTOAuG8SuT6dIcJ6ysLq/SzIm0thqJEbbXSKliTjcLRflAOxE2emO9zuQrQxmuTokwuQcEQDbTtty3ZoBO/TrKhOOksknjD0RAbAzSdikIdROntknAGNNPq+GVlu7knv1Zw2rObye3N4Xsi7RU/epFNyrCvvPh6YMAk1SejZFg6TuRp+i39kTX1K+rnpTIOqlJVP6Xm/cuVbpxIekqfecV2ollVa2Io/aYAlhEkFYX+w/0n14otZXNly1oIeTao6lGP9dfAjhB86QHvjakafRAzfUaxVcrtmEisai39KUMV8RgAwWvNfVZQXUVlsIjvy
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:19:46.0507 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 471626c3-c8ea-4e2c-0570-08df544b9e0f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MN1PEPF000793FA.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6657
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hang a clock-gating update on the GFX 13.0.1 funcs. Expose
gfx_v13_0_update_gfx_clock_gating() as .update_gfx_clock_gating so SR-IOV
host code can call it through adev->gfx.funcs.

On the SR-IOV PF, gfx_v13_0_cp_resume() enters RLC safe mode before the
resume, re-enables the GUI idle interrupt and leaves safe mode after the
async GFX ring resume. Errors before that point go through a common out
label, which re-enables the GUI idle interrupt and leaves safe mode before
returning the error.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h |  1 +
 drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c  | 31 ++++++++++++++++++++-----
 2 files changed, 26 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
index 99739b00c35f..4751196434fe 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
@@ -374,6 +374,7 @@ struct amdgpu_gfx_funcs {
 	/* find the gfx HQD slot (me/pipe/queue) for a doorbell */
 	bool (*detect_hung_queue)(struct amdgpu_device *adev, u32 doorbell_index,
 				  u32 *me, u32 *pipe, u32 *queue);
+	int (*update_gfx_clock_gating)(struct amdgpu_device *adev, bool enable);
 };
 
 struct sq_work {
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
index 3ccde40643ff..84dcff26aaf3 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
@@ -280,6 +280,8 @@ static void gfx_v13_0_set_safe_mode(struct amdgpu_device *adev, int xcc_id);
 static void gfx_v13_0_unset_safe_mode(struct amdgpu_device *adev, int xcc_id);
 static void gfx_v13_0_update_perf_clk(struct amdgpu_device *adev,
 				      bool enable);
+static int gfx_v13_0_update_gfx_clock_gating(struct amdgpu_device *adev,
+					     bool enable);
 
 static void gfx_v13_0_kiq_set_resources(struct amdgpu_ring *kiq_ring,
 					uint64_t queue_mask)
@@ -956,6 +958,7 @@ static const struct amdgpu_gfx_funcs gfx_v13_0_gfx_funcs = {
 	.update_perfmon_mgcg = &gfx_v13_0_update_perf_clk,
 	.get_gfx_shadow_info = &gfx_v13_0_get_gfx_shadow_info,
 	.get_hdp_flush_mask = &amdgpu_gfx_get_hdp_flush_mask,
+	.update_gfx_clock_gating = &gfx_v13_0_update_gfx_clock_gating,
 };
 
 static int gfx_v13_0_gpu_early_init(struct amdgpu_device *adev)
@@ -3429,8 +3432,12 @@ static int gfx_v13_0_kcq_resume(struct amdgpu_device *adev)
 
 static int gfx_v13_0_cp_resume(struct amdgpu_device *adev)
 {
-	int r, i;
 	struct amdgpu_ring *ring;
+	int r;
+	int i;
+
+	if (amdgpu_sriov_pf(adev))
+		amdgpu_gfx_rlc_enter_safe_mode(adev, 0);
 
 	if (!(adev->flags & AMD_IS_APU))
 		gfx_v13_0_enable_gui_idle_interrupt(adev, false);
@@ -3439,11 +3446,11 @@ static int gfx_v13_0_cp_resume(struct amdgpu_device *adev)
 		/* legacy firmware loading */
 		r = gfx_v13_0_cp_gfx_load_microcode(adev);
 		if (r)
-			return r;
+			goto out;
 
 		r = gfx_v13_0_cp_compute_load_microcode_rs64(adev);
 		if (r)
-			return r;
+			goto out;
 	}
 
 	gfx_v13_0_cp_set_doorbell_range(adev);
@@ -3456,15 +3463,20 @@ static int gfx_v13_0_cp_resume(struct amdgpu_device *adev)
 	else
 		r = gfx_v13_0_kiq_resume(adev);
 	if (r)
-		return r;
+		goto out;
 
 	r = gfx_v13_0_kcq_resume(adev);
 	if (r)
-		return r;
+		goto out;
 
 	r = gfx_v13_0_cp_async_gfx_ring_resume(adev);
 	if (r)
-		return r;
+		goto out;
+
+	if (amdgpu_sriov_pf(adev)) {
+		gfx_v13_0_enable_gui_idle_interrupt(adev, true);
+		amdgpu_gfx_rlc_exit_safe_mode(adev, 0);
+	}
 
 	for (i = 0; i < adev->gfx.num_gfx_rings; i++) {
 		ring = &adev->gfx.gfx_ring[i];
@@ -3481,6 +3493,13 @@ static int gfx_v13_0_cp_resume(struct amdgpu_device *adev)
 	}
 
 	return 0;
+
+out:
+	if (amdgpu_sriov_pf(adev)) {
+		gfx_v13_0_enable_gui_idle_interrupt(adev, true);
+		amdgpu_gfx_rlc_exit_safe_mode(adev, 0);
+	}
+	return r;
 }
 
 static void gfx_v13_0_cp_enable(struct amdgpu_device *adev, bool enable)
-- 
2.34.1

