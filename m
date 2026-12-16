Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E903606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 08:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sKwXiC8D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0CE0B112509;
	Wed, 16 Dec 2026 08:14:54 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011038.outbound.protection.outlook.com
 [40.93.194.38])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E5F83112501
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 08:14:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iVpHWRgx2PR50WeeWK630BfePyl2a+34sSnyCknNXTBHoyGTIku6CNm6YPB7TjwZ3s2idxnjDmF7ieu1MBGbv5WcgpUUK9LmtHGBejk8ilvCVh7j677T/eYV5NjD7Shu0zVlQdKUnANdQ3O1Gl/XT0V9Jvw4fE72y8k7NoWp6SL0HQ5Bn1KFmNBsAJtEscXNr4fXdSBgdYQ15sENt6gGXK3UwgfFi0Egq/7tETei4rOiexyAeKk+FeU/t1WHrYkFF1daeYFNt6lYrvQ/o4yzt1EqGoF3PFCX9RwIapMaREx4dlfsOU/rdPYLpQ2pNp4u93Tq1TQIpBqt43SNltrLgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xhFvl33bgrGxdNS5D7GlZy2EwiG7pMPSrD5rPNbqVDA=;
 b=SRaKRzduGH6KNNjC9VRMwimLIoQfSfkYRhkM5WFMyzBhidBwwmsqheNboL9GF7d0yc+RZK9VCUjrcw1PngiqwU8BFAl5rr0LIjW+txTxCOAAiQDXlqzDqcMQGtjDfaVqvuc0jGh2dAIOzB+MDt22NxcgkKyGJTD39hEi4+c3wdp5szz96NH5vmQd94gHSmA7TXIioyzBtwusehp71gLHL74NaK4TE/+mVKI3SbCoc5c3xCOqV6L40wdpLqiy+bhj/+QTVm1MseWaWZpq9zq9MchTqwoR1bgrc3ZIDIjsJ5mu3BmZXVwuz1SFL+VvQLCtntYX4MthwyOasOun68KgVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xhFvl33bgrGxdNS5D7GlZy2EwiG7pMPSrD5rPNbqVDA=;
 b=sKwXiC8DOnxn0aBPNbm3C5AQjdGoMw7oGRsbHlFcHgJYNe8FZDJHcEj6PML+HpoI330Rczo1xJMrJ2ZXzb0uB1khtAZPWa7GOZ+QR42yfI/ezwN9C/oKjr8S5LbaowNowLy4+8jWXMZPRgW1fmfED2sDtV/ocSxMgWth61oSJ4Q=
Received: from BN0PR10CA0021.namprd10.prod.outlook.com (2603:10b6:408:143::24)
 by CH3PR12MB9195.namprd12.prod.outlook.com (2603:10b6:610:1a3::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 08:14:41 +0000
Received: from BN3PEPF00022BCE.namprd03.prod.outlook.com
 (2603:10b6:408:143:cafe::a3) by BN0PR10CA0021.outlook.office365.com
 (2603:10b6:408:143::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed,
 16 Dec 2026 08:14:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN3PEPF00022BCE.mail.protection.outlook.com (10.167.248.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 08:14:41 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 02:14:40 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 02:14:38 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 <timur.kristof@gmail.com>, <lijo.lazar@amd.com>, <mnovales@amd.com>, "Jesse
 Zhang" <Jesse.Zhang@amd.com>
Subject: [PATCH v6 14/14] drm/amdgpu/gfx11: enable the gfx engine soft reset
Date: Wed, 16 Dec 2026 16:13:26 +0800
Message-ID: <20261216081405.1981029-14-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261216081405.1981029-1-Jesse.Zhang@amd.com>
References: <20261216081405.1981029-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BCE:EE_|CH3PR12MB9195:EE_
X-MS-Office365-Filtering-Correlation-Id: 2ab5b5e2-fcaf-4621-5b39-08df5b4ca271
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|261009223027099003|22082099003|18002099003|261102123227099003|261021121427099003|261026140227099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: V8oQPZr43F2Wy41gjWMqkXFEarJHTdrQ4XGjwPfYpIN17Cl31LlITSp+eEHISaleGVBz2voVjQNnyt5OeSibsXaI14cfS1ly3fHRPRyK3R/n/efbdUdOxVVlGHB32aAOKDmoIUgSQVx7TQ457bX7yXop8rZCWdvkVi44Ecc6b1aKsbdJbjXBNGPURlKwtHdYkBu62hBmBdIaaj6J6+1ZT0GvTgY5OJt1Jdapt5SPJ20yppKyQBVQmleeZ7gKM4iIA+sdkKaQQAOkzQca9GkTBCWTP/e8AKixpf2zowBmF88E4jUOen+XF76jHO1jbA8pDcR84mRoTa9oCvmR4F50XtDWgFYdlRlKMaoX01ETnIFFShXdE+/tqc2/7n9MIT8zzadvv/VYD7lhyam4gJOLJ/9Gzrwoq2xB36BpEQmoVqLRtr/cAiVvbU1EpGq2P+KW4P2XUDTzpYe+07MvD/TC+4wea7hJacibRdnvfG+K6o2w5D0SllI4r2rgkMT1t5jKL52s7nF4P0thHLQD2Si2eC3wlR6WEfLZFrdZ9TOdJMEcIDkpBMSq3lZ/PNkrDqAMAx2Ua3GHIU15rRZEQ67nFDfrZayS1l3L4UHswCOp4+I+u857ZoMPTNQLu0ikSqIPOHqmyrPmQPemqg54aXldsuRnwh4Yg+4xGTh0i/azElSIX2DkUB8lfootvGas8Vgu2D2+g1LFTzgoQr6AXOSplw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(261021121427099003)(261026140227099003)(261028144727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 9XdR9wR9JYQfxof3T4T/NdGYWGIG0F+oHCXJenUpBoZmTMDi8f92HYaa7oDShDV/7XmIS0iQAoxdKGRxJGi16VsfpU+LC0i7gR2HuudR6bCTTJ3brpYu7P/3I9dN9QJrBAf8UHFfm/JzYGw/kyMegb59nPaazKA6YSQDwByuIv0ZCAuujyGeqRy+3nsODp8MwhxvIqp8s/lw4R9NyyxaYJ/iwQ0zU8ukdriuyPYIdzTZAvF1mCjAHTX1jZuHmglylGbURclYjhm+W4tEDSaD2b/LIw0W9sYKmvuUjU+QppNKlAPBossGOcfH2guoDdT+2f0XAanvuIyXf2/dr3Fyb9BBxnyfMvPr7kSKoUDHY9M5DxnxA3tnxXF2q+U8RbKuCHlb5e1DKsgXUF9qb6ZjOjTE9LiJWqmp6QTn7a27uHgzsQ4l+FtxSH655cFq5kwW
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 08:14:41.0445 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ab5b5e2-fcaf-4621-5b39-08df5b4ca271
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BCE.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9195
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

Allow a failed kernel GFX ring reset to fall back to an engine reset
on non-VF devices with MES. Compute work continued across the reset on
Strix Halo and Krackan. On Navi31, compute stalled. On Phoenix, PFP
did not go idle.

v4: Allow F32 firmware and drop the async GFX ring check (Timur).
v6: Limit support to GC 11.5.1 and 11.5.3 with kernel GFX queues.
    In user-queue-only mode, MES needs HQD 0 after clear-state setup.

Reviewed-by: Timur Kristóf <timur.kristof@gmail.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index c2ab109fda02..97fa2f9e9c2e 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -1962,6 +1962,13 @@ static int gfx_v11_0_sw_init(struct amdgpu_ip_block *ip_block)
 		break;
 	}
 
+	/* Only on the GC versions it was verified on */
+	if ((amdgpu_ip_version(adev, GC_HWIP, 0) == IP_VERSION(11, 5, 1) ||
+	     amdgpu_ip_version(adev, GC_HWIP, 0) == IP_VERSION(11, 5, 3)) &&
+	    !amdgpu_sriov_vf(adev) && adev->enable_mes && !adev->gfx.disable_kq &&
+	    !adev->debug_disable_ip_block_soft_reset)
+		adev->gfx.gfx_supported_reset |= AMDGPU_RESET_TYPE_IP_BLOCK_SOFT_RESET;
+
 	if (!adev->enable_mes_kiq) {
 		r = amdgpu_gfx_kiq_init(adev, GFX11_MEC_HPD_SIZE, 0);
 		if (r) {
-- 
2.50.1

