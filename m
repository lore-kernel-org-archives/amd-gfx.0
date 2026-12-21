Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67E57606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 06:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hOk8GELF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED07F10E5E8;
	Mon, 21 Dec 2026 06:49:36 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013027.outbound.protection.outlook.com
 [40.93.196.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1D02F10E862
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:49:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=waKnnThPRsuN9lCmAm92QSGPYOPKD+TwS10pD+d1q+x6XHlPJ4fchI9Yc+AiwJco6lzQmX0qqMpczi2zNTNhQZccc1G18ZmbOZ0NfqPJAdDJbBg60O0Q4EBUkm6ACCvKDFBpKxmBVU0/k7hN1T4nCSKDcFHJwF5LM+6MTBIG+TlcKPPhq48q95zlHrtfiUJ8ZwUXAmm0gNpQkPfupjHLtCIeVyJ5d+zL/rite35BkJqBkI142Y0nWyyf7KTK3jRXg+RqJXztzpnkMAI0T6he1jYafZrgmopkcPJKvYgUCw4ltqheEkdw+Sjlxf5VfUp0J06clgT2LnAqX1WsHCsP0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4PfL0SvtfEuIOm4ivMXZIPTXxw5ScZg6lbCO6ljS510=;
 b=AKbv/g5ZUSsVipQo1h3Ao/f+5g+1Z6bJTAmrLRQ8iocTF1DpW3S957i+6oggzVY3q7ybbNBANHZ58samGeopQN3Utq+qtFNNVHG2sKP6YTC9gVddQdct3Jfh44Sl+j812QiRe7vA5ohFGWSGRG3SDV3gx3d1XZX/VkYsOOLqyhBQkqj0vjr7tkNT57U8cJ7D3SEVxFMcqolNZNi1uQT5Setow9WCEjXmVkJju3dYMk9v6GyVQoOOzEODhEsTrV6XhNuGIW+flgO8vnFhddb6Qep0dJkH28ZNK2GcBi1scIfb/ZACTEhedDGZSenzkDUCsdg1VXWlM4CgORlF/C4H6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4PfL0SvtfEuIOm4ivMXZIPTXxw5ScZg6lbCO6ljS510=;
 b=hOk8GELFKENVmZLL+49zgkSaGoZ1gGsMVlUix21GJbnTNfOxV5JWc9xvcbI/VYk9wIFkeyuT8fIQzewbpcI8O1Eni6Ju1zwVBrhmd0m2iFGqMtrd9JZ7wvplKQ30MsZtjHv6CziJtvnzjERTFh6hcFXa9xLIqJ+MokxzGpAhKHc=
Received: from CH1PEPF0005C3AB.namprd02.prod.outlook.com
 (2603:10b6:61f:fc02::110) by CH2PR12MB4213.namprd12.prod.outlook.com
 (2603:10b6:610:a4::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 21 Dec
 2026 06:49:23 +0000
Received: from DS2PEPF0000710C.namprd05.prod.outlook.com
 (2603:10b6:f:fc00::21b) by CH1PEPF0005C3AB.outlook.office365.com
 (2603:10b6:61f:fc02::110) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 06:49:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF0000710C.mail.protection.outlook.com (10.167.23.75) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:49:22 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 00:49:20 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, <Jinzhou.Su@amd.com>
Subject: [PATCH 17/30] drm/amd/ras: Fix missing cper record for gpu mce banks
Date: Mon, 21 Dec 2026 14:47:49 +0800
Message-ID: <20261221064803.1501415-17-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF0000710C:EE_|CH2PR12MB4213:EE_
X-MS-Office365-Filtering-Correlation-Id: 056b7eac-7b64-4159-1ed9-08df5f2e8bae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|1800799024|376014|36860700016|56012099006|11063799006|6133799003|18002099003|22082099003|261021121427099003|261021123027099003|261102123227099003|261028144727099003|261022075727099003|261022105027099003|261009221227099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: V1+M1nLeOFHiBUMfbZ7mBOKKJ7O0ks7+cEohX0G9gOguaKmnk2MY1u/Z0iB7rkqfsbRCb0zNc3P8BUaxNCZwxdRYu2RYWHRsBw3vNS9YGYLppGxWem3nmeHmPdEyCcB0QDOddYCX0RythI6YQRHyoJAkBfP6E5nn05k6MPuKs8/juZBqAKRtc/FsqekUp3VAPh2lA6dOnzSEbWNMOY7y+m2ro4Ex5QdRc3/PeWqdYiiKh9vPsSD9G9A7+CCiRiFa7V5DV4W/o3xk8ApKPzEwzQRcf7sZPQy7Uk5U1BLjP5CbVu2y821edGpnYdHGPAXsywctWcSUt7zOqJPQbv1DaIjE6qs3WR1Gv6J+b2LLPbkh0yOhe1kxrPavC5/lGa5B37VKJ3CqzWrI64rL+wa0q9HeMckV8Avm579WtH4KbdZE60DW41qBQoo0Uok10dMk0iZpQaaWdphjzyYGD9yAnOtbhiQNOzeHD2PqNig6kWwWIkXF30QIHKOpXR2nBDUjAL0dYsGOtu1AyG5Gr4IhxfDCnTFoBQvqqO0wxQqHyj1Ppx7J0kBGWD3v5JWWItn7ntAPUZhUAsHdlO2RimW7ZclQ1bmEkxjTLCNZXxJpj1ivnw+/xT+e6eJTpg25ZS/wjzMppjZhCk4/Keq2QVr+4LT7JCDTV+R9hl9a1j/2YlDYin87slpSud2qD3KbfKdK8GaAgSn8RYuOiH8Z5GJj6g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(1800799024)(376014)(36860700016)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(261021121427099003)(261021123027099003)(261102123227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261009221227099003)(261009223027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: vw/GjL44j2hQQs4eTJyjcD5XUsvZFPtGwsK17iLFlKG2qH/otyvdw2renTLx+iIw6TlpvaNflCCgORDQwxC+8B/xSqdi6OMDw5V7VmbEbIlQ9KYxgYUvVVG3rvTyRjaXJXVd2VhtnxzBs4Bb2TRdURYI49+NZ8o1qXm92XUEe/En0YON67ViHzUgoa5dtGOnxnOQeS5uqNwyfDmvbGDfykkT3uGm4nXddXAP7au+l+eBW7oALfVRBGcsdBtWtwD5qUjqqVuQmJHtLfTMXOpvh68MIundahbg7elWfq0K04gRx4+lyuuMNkhuFFEy3Yq8WUV36eLr3hiu+wsisYRwr2k2Xp24eHlTf64fee+ybXD0DjUG2IdT48M12slzpGzkZX8A1Q5Oa4eWJw17UdPzi8aFqAzOtTvQQO0MrNwCUJzusUG8f9wMdWo9mTn0k433
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:49:22.5669 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 056b7eac-7b64-4159-1ed9-08df5f2e8bae
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF0000710C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4213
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

From: "Stanley.Yang" <Stanley.Yang@amd.com>

GPU mce banks are dropped silently in amdgpu_ras_mce_notifier_v5()
before they are queued, so no cper record is generated:

1. ACA v5 has no mapping for the MP5 bank (HWID 0x01, ACA type 0x2),
   so ras_aca_parse_bank() fails. Add MP5 hwip and aca block.

2. The bank socket id is compared with a live SMUIO register read.
   MCEs raised during gpu reset (e.g. after gfx poison consumption)
   read back an invalid socket id. Cache the socket id at sw_init
   and use it in the mce notifier.

Signed-off-by: Stanley.Yang <Stanley.Yang@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/ras/core/aca.h               |  1 +
 drivers/gpu/drm/amd/ras/core/aca_v5_0.c          | 14 ++++++++++++++
 drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c |  9 +++++++--
 drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h |  2 ++
 4 files changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/aca.h b/drivers/gpu/drm/amd/ras/core/aca.h
index e428bf53f3ea..18ea2b6af451 100644
--- a/drivers/gpu/drm/amd/ras/core/aca.h
+++ b/drivers/gpu/drm/amd/ras/core/aca.h
@@ -74,6 +74,7 @@ enum aca_ecc_hwip {
 	ACA_ECC_HWIP__DACC_BE,
 	ACA_ECC_HWIP__UCIE_PCS,
 	ACA_ECC_HWIP__LSDMA,
+	ACA_ECC_HWIP__MP5,
 	ACA_ECC_HWIP_COUNT,
 };
 
diff --git a/drivers/gpu/drm/amd/ras/core/aca_v5_0.c b/drivers/gpu/drm/amd/ras/core/aca_v5_0.c
index 30fd1cdef94e..0bc5e375cf12 100644
--- a/drivers/gpu/drm/amd/ras/core/aca_v5_0.c
+++ b/drivers/gpu/drm/amd/ras/core/aca_v5_0.c
@@ -53,9 +53,11 @@ static const u32 pcie_pl_aca_types[] = {0x00};
 static const u32 dacc_be_aca_types[] = {0x00};
 static const u32 ucie_pcs_aca_types[] = {0x00};
 static const u32 lsdma_aca_types[] = {0x00};
+static const u32 mp5_aca_types[] = {0x02};
 
 static struct ras_aca_hwip_v5 aca_hwip_maps[] = {
 	ACA_HWIP_MAP(SMU,      0x01,  smu_aca_types),
+	ACA_HWIP_MAP(MP5,      0x01,  mp5_aca_types),
 	ACA_HWIP_MAP(PCS_XGMI, 0x50,  pcs_xgmi_aca_types),
 	ACA_HWIP_MAP(UMC,      0x96,  umc_aca_types),
 	ACA_HWIP_MAP(GFX,      0x0B,  gfx_aid_aca_types),
@@ -394,6 +396,17 @@ static const struct aca_block_info aca_v5_0_pcs_xgmi = {
 	},
 };
 
+static const struct aca_block_info aca_v5_0_mp5 = {
+	.name = "mp5",
+	.ras_block_id = RAS_BLOCK_ID__MP5,
+	.hwip = ACA_ECC_HWIP__MP5,
+	.mask = ACA_ERROR__UE_MASK | ACA_ERROR__CE_MASK | ACA_ERROR__DE_MASK,
+	.bank_ops = {
+		.bank_match = aca_match_bank_default,
+		.bank_parse = aca_parse_bank_default,
+	},
+};
+
 static const struct aca_block_info *aca_block_info_v5_0[] = {
 	&aca_v5_0_umc,
 	&aca_v5_0_gfx,
@@ -405,6 +418,7 @@ static const struct aca_block_info *aca_block_info_v5_0[] = {
 	&aca_v5_0_ucie_pcs,
 	&aca_v5_0_lsdma,
 	&aca_v5_0_pcs_xgmi,
+	&aca_v5_0_mp5,
 };
 
 static u64 aca_parse_ras_caps_v5_0(struct ras_core_context *ras_core)
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
index 6bb8bc1b52a9..aa3bd47adea7 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
@@ -172,7 +172,7 @@ static int amdgpu_ras_mce_notifier_v1(struct amdgpu_device *adev, unsigned int i
 	}
 
 	/* GPU device only record bank data that matches its own socket id.*/
-	if (adev->smuio.funcs->get_socket_id(adev) != err.bank_info.socket_id)
+	if (ras_mgr->socket_id != err.bank_info.socket_id)
 		return 0;
 
 	return ras_mce_add_aca_bank(ras_mgr->ras_core, &aca_bank);
@@ -215,7 +215,7 @@ static int amdgpu_ras_mce_notifier_v5(struct amdgpu_device *adev, unsigned int i
 		}
 
 		/* GPU device only record bank data that matches its own socket id.*/
-		if (adev->smuio.funcs->get_socket_id(adev) != err.bank_info.socket_id)
+		if (ras_mgr->socket_id != err.bank_info.socket_id)
 			return 0;
 	}
 
@@ -262,6 +262,11 @@ int amdgpu_ras_mce_hw_fini(struct amdgpu_device *adev)
 int amdgpu_ras_mce_sw_init(struct amdgpu_device *adev)
 {
 #ifdef CONFIG_X86_MCE_AMD
+	struct amdgpu_ras_mgr *ras_mgr = amdgpu_ras_mgr_get_context(adev);
+
+	if (ras_mgr && adev->smuio.funcs && adev->smuio.funcs->get_socket_id)
+		ras_mgr->socket_id = adev->smuio.funcs->get_socket_id(adev);
+
 	amdgpu_ras_register_mce_notifier(adev, amdgpu_ras_mce_notifier);
 #endif
 	return 0;
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h
index 85ae9463d4cd..9e97444b1658 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h
@@ -54,6 +54,8 @@ struct amdgpu_ras_mgr {
 	struct ras_event_manager ras_event_mgr;
 	void *virt_ras_cmd;
 	uint64_t last_poison_consumption_seqno;
+	/* MMIO is unreadable during GPU reset, so MCE routing uses this copy */
+	u32 socket_id;
 	bool ras_is_ready;
 	bool is_debug_mode;
 
-- 
2.43.0

