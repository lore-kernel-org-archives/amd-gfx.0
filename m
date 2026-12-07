Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 512F2606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:23:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eSYL0k+b
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E048E10F195;
	Mon,  7 Dec 2026 10:23:23 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010023.outbound.protection.outlook.com [52.101.85.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1BE5F10F195
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:23:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qLZwsg7wF8NjuFCTJmVrBJpvfqN/4tkKPPNOtvPH9SG01e/44B+7GcmtLtA7Ck501cVna7L5yOGWazSCuaS/f50FGoZWPu/iuX13egLu5IZ3Bn9QFSVhnmMCQYc9Spj3h0i9b4fsPdS0N4lgu62Yvy0Xdk9OUVK2n8iPAau6Kwmlgoc9WhwQWSsmb6BXxjWIAhO901ZySj90IgoclHA80G5HWkQXuaIg7OV60uwX0UWGvcKVhlmefzJ0x/rnVKiPBOL/J19Kh6vPOmO+4emg/bvUCwSuqPcls6M3O9uhljiCgO6FPPn8GZkCrRNfKVaia6NZG44AEK8oy845u/qTnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Tm3SD1LUI+2NeGssNGp3vQu3Sch6aNDBKSXpRHLxc3I=;
 b=Ir/BAXPhe/8ltP4lFWrCb28zzelAbJmHRsBwxr1TG4AcffBLSxDTz76RCvfOrLbFjQ12ZEnSbmUxeFT+3ctVzDtlnduYCPEOE8KE/SKafntPLsmyoNJc0ZBNWgaW9j18njYS/UqBQCzMGkhLFGKCbe6pMVh52eMdq4+NVghc1R58Vq/9ZRtkd97WA+db32f8UG2QerEkY2ZJ6c4++NHe7YBIAxzQG6spE5fZYw1nWlA8VmGazvN3o4+dRXB4ZtJ4p4WLj6JQq0i+ReV7n1qqCFmYYBRa/0egDKA6TM04ySFGrAsNbd7Q0Yv+PiU84PcRdjN6xxN2cQ0RBcVCH2Tvsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Tm3SD1LUI+2NeGssNGp3vQu3Sch6aNDBKSXpRHLxc3I=;
 b=eSYL0k+bgaNwe9bCTwIV4TqOrmg6GxDQyP8KpRx6teh2A4AsaG5qSrZfyZ46c5dpIv/BgLzuTCDGsEJlvgwxIlTmbTZ+Sr0NQttOJMputacZhdVt5fbCJRcuvO/5hAh1avwSihANCvco18/VykF4zunv4b4VhiZg9/VuQP3MaKE=
Received: from DS1PR05CA0023.namprd05.prod.outlook.com (2603:10b6:8:23f::9) by
 SJ2PR12MB9138.namprd12.prod.outlook.com (2603:10b6:a03:565::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 10:23:10 +0000
Received: from CH7PEPF00000017.namprd21.prod.outlook.com
 (2603:10b6:8:23f:cafe::1b) by DS1PR05CA0023.outlook.office365.com
 (2603:10b6:8:23f::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Mon, 7
 Dec 2026 10:23:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF00000017.mail.protection.outlook.com (10.167.244.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Mon, 7 Dec 2026 10:23:09 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:23:09 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:23:09 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:23:08 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 45/69] drm/amdgpu: hook RLC autoload wait on
 GFX 13.0.1
Date: Mon, 7 Dec 2026 18:23:07 +0800
Message-ID: <5dbeb1d13cb98779953f6882a2152a7d8a86ea40.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF00000017:EE_|SJ2PR12MB9138:EE_
X-MS-Office365-Filtering-Correlation-Id: eb668258-def1-4a00-a43e-08df544c1786
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261021123027099003|261028144727099003|261022105027099003|261026140227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 5dZFdOrXvbfiuHeiUL03v5izMN1RWNp4oN6KgMQFt+vkZAQzbHAC7oYFwZa7/+1n2/aVyWqx/12Fc4naoMgXx1qaw3JTlnHGMMwy6IWVYs7REpVssTtdPojhVTjaF09LyQVATZFU84QLImoKo71UyYag0qbnEWdXNlFWLe467BTFkmHFkplsvMd5qLw8HvXIDsDD/7JDOKahKxcV+noee53n+oXAJ6OcqxQeVH/ZrdXLYRqcfyR6OAADW3po0uVwIm0a5ZBnuAVmgSmAa9z4rNt4tHLiyiH1JhZigwL/HzpPE9X231zuC9b8BABue8Zhw+jYpLFuxKw9haApg/zCku7lf1+h3nr3ohjTG50DDoikZSIA663QKCnDd0H+JJqFmw3IsNg6W/CmjE/T82ynTxHzyxYEdIcPn8AeyU92gyfE4uK1RilG7l1untA5+g+JFXnQszM+Vbf7fVg2cN60MB2+gKPTuNC7svaKqlVkQeobJ9soSsRDkKw8YXFhmcGGGkOGaKeo/9TbYmqrVi9+o6hAj2OGF7TW8IFsLYgj3duCuAriTDSeCgrJXq8QXC7d66rLkyDzsbLcwquTRHAOyevXxBW957blP+pP5FcUbAmxqmhyANakk8y5GM5qiGcrRjDgoXbErzcH59T9CUlEeKti2mEW+Cy32e86pM2JsbdAn/QLPtPxDKpeaWXC0o/n8eVOl1mYMV91c7ALI0I1hQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261021123027099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: +q1zDmoxtakg1pIOEJz3c7jx5I4hf3zhcs8kF2RluGaVUNj4yvuOEGzII2JZ0W7Y5+8YgDkGifdBYRHKGagvKW++QRwGtMDeFpGN+WNwYFZE2Hvh3a6CZNSp6wJY1UohR2jb3ujUY+lRwwbiJEWJ0NH7IZFodfX3TAnc/lm/aTiNCAYKMBaOslLpnU0xtXKETyfh9jdtrBVyU4ldlkY1oP7j5cMNdOYzh86Z40URkEDr71ANVVMWE+7xDtDjjIRUXiO5NYTeF2rDREvSYuCByqzHpNEja+1gAWRpphtvXBVtsbVsaq6WRLDUOhtCiJXMzzLp/ioMutTpNEvKPjmn4RXyHtsJXNdNg9sasV8uVAEQPJcDMQFxn6alAV1IMwc+WAOY+DVdRt+DWNOb9ax4nnsggwI/2iCHhG3CWSyIgEUvCch2Qafrg5be+eWswbc0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:23:09.8275 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: eb668258-def1-4a00-a43e-08df544c1786
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF00000017.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9138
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

VF FLR needs to wait until RLC autoload finishes. GFX 13.0.1 already
has that waiter; publish it on the RLC ops.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_rlc.h | 1 +
 drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c  | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_rlc.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_rlc.h
index 2ae2c1d0f702..d1b0cebcd065 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_rlc.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_rlc.h
@@ -294,6 +294,7 @@ struct amdgpu_rlc_funcs {
 	void (*update_spm_vmid)(struct amdgpu_device *adev, int xcc_id,
 			struct amdgpu_ring *ring, unsigned vmid);
 	bool (*is_rlcg_access_range)(struct amdgpu_device *adev, uint32_t reg);
+	int (*wait_for_autoload)(struct amdgpu_device *adev);
 };
 
 struct amdgpu_rlc_reg_funcs {
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
index 84dcff26aaf3..50788f14f47f 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
@@ -272,7 +272,6 @@ static u32 gfx_v13_0_get_wgp_active_bitmap_per_sh(struct amdgpu_device *adev);
 static void gfx_v13_0_ring_emit_frame_cntl(struct amdgpu_ring *ring, bool start, bool secure);
 static void gfx_v13_0_ring_emit_wreg(struct amdgpu_ring *ring, uint32_t reg,
 				     uint32_t val);
-static int gfx_v13_0_wait_for_rlc_autoload_complete(struct amdgpu_device *adev);
 static void gfx_v13_0_ring_invalidate_tlbs(struct amdgpu_ring *ring,
 					   uint16_t pasid, uint32_t flush_type,
 					   bool all_hub, uint8_t dst_sel);
@@ -4036,6 +4035,7 @@ static const struct amdgpu_rlc_funcs gfx_v13_0_rlc_funcs = {
 	.reset = gfx_v13_0_rlc_reset,
 	.start = gfx_v13_0_rlc_start,
 	.update_spm_vmid = gfx_v13_0_update_spm_vmid,
+	.wait_for_autoload = gfx_v13_0_wait_for_rlc_autoload_complete,
 };
 
 #if 0
-- 
2.34.1

