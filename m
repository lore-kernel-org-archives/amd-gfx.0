Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 756E4606A682
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 11:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QqGSFXwy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A0DB10E2BC;
	Wed,  2 Dec 2026 11:31:15 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012069.outbound.protection.outlook.com
 [40.93.195.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0DC710E2BC
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 11:31:09 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yjFSDMsGWe010SYY8Ku2zWNKE3VV+Ge9HiIf8ChtdxMsrumgwxjjx9AtH/5BTG3rSjQ/g9wNBu16C1xDbfxxTHWap4nuafccijpbKpNPX0Ns8kYHp6GJC9f+N+R3CEosnXTAq4L9V+6c01g81bCw9pFpaXLXYKfqaMs6Zdc7OM7dM+b8JvdfxhNx+S/zKpgGsOnKCb/LTyYM7IjDDK/lt7HKDWyGmIJaLqKn+uWkTSlCYL5XVQWsSue1FEWM+n24e1mhr5KcLoSIVOjxx9XD/naKfer9V9X2Y7b1lKUclBtC+ZM4rt/5dEFFv8yIKaFx55Pq9j3YOM2ClmgwmVzEXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZCfEHYJ82I6Z/gnn+likxkMpYARD14RYkTlxivQIrZ4=;
 b=pQDR+wH7QPT/AkA2xWbeZahES87j84l5eN4lZaLTneCTaxDGnSed7PHvKZYrkbFUyVoR4ydS4RRRcOKn48C3trty17VD9boaeq5t2cgTYBlo/ZDWX4XGMs4cog7VZ0IXPxgPNjkjqw3yy0hzNubTe5222/0/9JPyMWoKROxbb1oT96wQGiR5fyy63kmIYfm6o/x2juK7YDSEReHyRWYjHN/MKfwPpudlOu3fJacc6XjoXWQTvMb70fFwHCS0iDf430JmZcBeJmZcHjsTRtcAO5nN0+1e+0mMRZ/V+yxmWX5KIfHrOfuPnP1eB+VKz3W6nJxQv6YtglEzeP5X7GIElA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZCfEHYJ82I6Z/gnn+likxkMpYARD14RYkTlxivQIrZ4=;
 b=QqGSFXwyNKdQhNfsnXfTLTDktxKhhwwi5Ed7/9VaqwciFgzwx3xsxxjebXHPl+3gAWxDgx396+hLfsFypjULSK6b9Ty34Q7ajSjzKmjCuvcF9Wur4zulXsDN3kt5MbJ/MZvxxnyYPnVz12dm+5fI3Jqe/ejMk/5fdVq4YJyb+TM=
Received: from DS7P220CA0110.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:25d::12) by
 PH7PR12MB5927.namprd12.prod.outlook.com (2603:10b6:510:1da::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Wed, 2 Dec 2026 11:31:02 +0000
Received: from DS2PEPF00006E1F.namprd05.prod.outlook.com
 (2603:10b6:8:25d:cafe::9) by DS7P220CA0110.outlook.office365.com
 (2603:10b6:8:25d::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 11:31:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DS2PEPF00006E1F.mail.protection.outlook.com (10.167.23.212) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 11:31:02 +0000
Received: from srishanm-Cloudripper.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 05:30:57 -0600
From: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
To: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, "Alex
 Deucher" <alexander.deucher@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, Srinivasan Shanmugam
 <srinivasan.shanmugam@amd.com>, Jesse Zhang <Jesse.Zhang@amd.com>
Subject: [PATCH] drm/amdgpu: Check errors before releasing the SPM VMID
Date: Wed, 2 Dec 2026 17:00:37 +0530
Message-ID: <20261202113037.1806655-2-srinivasan.shanmugam@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202113037.1806655-1-srinivasan.shanmugam@amd.com>
References: <20261202113037.1806655-1-srinivasan.shanmugam@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E1F:EE_|PH7PR12MB5927:EE_
X-MS-Office365-Filtering-Correlation-Id: 0d559405-77d8-41fb-3e28-08df5067bf24
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|23010399003|1800799024|82310400026|10067099003|56012099006|261022075727099003|261021121427099003|261022105027099003|261021123027099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: SGBSF1a+YPnVq4Ha41/tidgVdDOF58y4C9LS7hOUur/46YrYO0bYMQHwzOPSXE9IlUlgvbCgdfYoMMHj1rvHyTpxm3wEq3F2y1Eii8kkQXP85aqhCjfl7HbTRTajD56QmSVHza6LqqjFpzlS8KKuSEhUM+/dDXpdr/XTYf+EQtVtHqQ5kzulsZ0y8Bfd6mD8i6w6T9PXbpLUX10p9wLPJlEuknuPoEUq3j69RBgLYHoArFroqTqtn9YDB13+SzXwIquNvJEDh4aFegyq6Mr1+oD/r1hIMs4n8WS1Ll/W2qpHlDBGJEAOBbIMK8ST4gf7rXDZM3OeHmPpmAY2B0jA18LeGZXfON+9An0hXtPpN8noyZAFSt0Nz+hd4LT5mPI4CLgJnUFrAjYL+sWSBiU1TFdpM2awYFq0ep3Gx6qNzAB//UJVBOQ8D1Vg5B06kij0NaR04BXYtJJ0AvGx05Xb6K91+h2Bf7xWfJN4eofJY8Y9ItWHt/hHHGUx/leWPeEFou6sxlitxFSEw+6+7QgcHy8/jrUJxYkMpYiRhRzHrgUgQG+Thl7kU9A+EjuS/LvQAbcqrYfYYamgWOL4uTUSkq+wlGvJQ/LNHuaj0unAQA1hiPRMyc1nww/rU047RMgTC1tuhXUrZ5cLpvRklex2UeAZ7eUXe/g6hUTDMJrLAqU4p6jPfqFaHF62U/8WAvqRHURXxDNcjBg+GdvobqyzGA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(261022075727099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: HVrh0d0RApD7MiWnFVhtvmVp3GqEMSTHJvFJfnDZq9xG5u50aIxoXtptd2L5J5TUpIUgmPs+bxxvgD0E6OrRArtBdynsBxdCkUZ8/dDbhtcjynBgGcTBzy7P/W40bOGd/Jv1iY9h7mVZj7VyqS5OFroEAS+AjGob8zay3ZpnfqA0qwZIP1g8/b4pyBRFM8T+Id2mLEE3dvFWDmU0ScRnYTXvqY0W8L8ouOXYzymihz1A6U76uT/Ptyojuzm4JzuXhHXWc5LYiWNSLtd0M5Jh/88k7o6SIf4R3K2LhzJOuPhCCVs5mGIoJDIK2pIffwktwZJhdkPnGaFbOS+xqKf7/SS1Jgr/L8D4maiRv2NypO4JqhOJcPTcrbJFQf6xWfozZtpAoEG758XYA7c4FZfa0iN8PQ/kzglSM6p7ysReJiiB0d1mszm9f8N8OsbUSYR7
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 11:31:02.7869 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d559405-77d8-41fb-3e28-08df5067bf24
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00006E1F.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5927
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

The unreserve ioctl ignores failures when locking the root BO or waiting
for outstanding work. It can then release the SPM VMID without the
synchronization that this path requires.

Return the error and leave the VMID reserved so the caller can retry.

Fixes: 8c84a904ee51f ("drm/amdgpu: don't wait for the SPM VMID's jobs under the VMID manager lock")
Cc: Jesse Zhang <Jesse.Zhang@amd.com>
Cc: Christian König <christian.koenig@amd.com>
Signed-off-by: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index 8eb5f28bca7d..000ac36062e4 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -3064,13 +3064,24 @@ int amdgpu_vm_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
 	}
 	case AMDGPU_VM_OP_UNRESERVE_VMID: {
 		struct amdgpu_bo *root = vm->root.bo;
+		long wait;
+		int r;
+
+		r = amdgpu_bo_reserve(root, true);
+		if (r)
+			return r;
 
-		amdgpu_bo_reserve(root, true);
 		/* Wait for the jobs which might still use the reserved VMID */
-		if (vm->reserved_vmid[AMDGPU_GFXHUB(0)])
-			dma_resv_wait_timeout(root->tbo.base.resv,
-					      DMA_RESV_USAGE_READ, false,
-					      MAX_SCHEDULE_TIMEOUT);
+		if (vm->reserved_vmid[AMDGPU_GFXHUB(0)]) {
+			wait = dma_resv_wait_timeout(root->tbo.base.resv,
+						     DMA_RESV_USAGE_READ, false,
+						     MAX_SCHEDULE_TIMEOUT);
+			if (wait <= 0) {
+				amdgpu_bo_unreserve(root);
+				return wait < 0 ? (int)wait : -ETIME;
+			}
+		}
+
 		amdgpu_vmid_free_spm(adev, vm, AMDGPU_GFXHUB(0));
 		amdgpu_bo_unreserve(root);
 		break;
-- 
2.34.1

