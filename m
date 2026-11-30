Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0381B606A33A
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:31:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Lz502AFF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79AB510F00D;
	Mon, 30 Nov 2026 13:31:48 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010027.outbound.protection.outlook.com [52.101.61.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ADD3D10F008
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 13:31:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ha1/pQ2mMUiOSYcU3ZE3VY/53UDhT3eZscC4VPYtem3wFI1GvKqv786ZywGqKwEYqXctqjI+lJkUPAS3DdzW3kBd+J9Mq2yntxrYJ7QGaWJqPl+SqK0cIRcCIflWBCsjVbD06GOh7UzEEcPwXXmQHfGhjSSvNooofcTReBqOXFWJa3gatX6o7A9gE+cH1Hr75TQVFPVYh9KH7mPpC9kaV2ms44T3uZFqbQFMbTdiqiK9xYwY+ztP5vsoR8f2Jxnz6mW4G1Up05pfoSDQWB4ifOLDaNyEkJ0sAklfg1SWD+wqtsX5sVKJSvLnennHmL8Nsu0g/S1qhJxfKICE2A3RIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=76GKpYX/nSRs3/ZDwBsv8GwsecuMwtAIfXxTvFVAbcA=;
 b=voFlHO5QoYivPd2b9DJ+LHPGcHEzUljYuPa3V4Q8hkPVOWsu/Lo1D5P4fQrgUvG+0oiwU+4ILaEkTpbHXhpu+HzArXPUGicFsRJdbIuj2LSb7EhG/rgBoFhnIdRJUGLWdBjSlAIe/hdRcRhBrxgh0D7G7VkWyW4xWu3vTKaz0wpG2gd6sX1F+kZTXDkMJJ1gKb4SQrWS1CjoD1KXqpQl6nk+oS91YLKEezCUuVIWhF3JVPKBtlMJu3cBXTt0ecno5NG262s7yujjigALDgm3VlohpUwMp105hY+5VxWnFqZ7lCgYO6oIfU/MhB8RxMgayK/3dJ4mmK6yK2EmO+PvuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=76GKpYX/nSRs3/ZDwBsv8GwsecuMwtAIfXxTvFVAbcA=;
 b=Lz502AFFkgNdoMMeAmUIxic2AJ+myhqS0zil6T2iSdnpa37tdE4dNCz6lE8ba/7ky5gsI7JgJcHtluVKs1E1MeDFzaGoboIVlCQF+zYCs4/Amika48JNqa+sJypF12Jfybf4Rzl2W0MYdJ9vOOzpgky7rRvJ5QnpNXJyaT8ZTH4=
Received: from MW4PR03CA0056.namprd03.prod.outlook.com (2603:10b6:303:8e::31)
 by MW3PR12MB4361.namprd12.prod.outlook.com (2603:10b6:303:5a::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 13:31:37 +0000
Received: from SJ5PEPF00000203.namprd05.prod.outlook.com
 (2603:10b6:303:8e:cafe::1) by MW4PR03CA0056.outlook.office365.com
 (2603:10b6:303:8e::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:31:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF00000203.mail.protection.outlook.com (10.167.244.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:31:36 +0000
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 07:31:35 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH 08/28] drm/amdgpu: run the profiler ioctl inside
 drm_dev_enter()
Date: Mon, 30 Nov 2026 08:30:57 -0500
Message-ID: <20261130133117.3281156-9-James.Zhu@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF00000203:EE_|MW3PR12MB4361:EE_
X-MS-Office365-Filtering-Correlation-Id: 2920a57c-6f83-4d38-79e1-08df4ee64230
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|1800799024|23010399003|82310400026|10067099003|56012099006|5023799004|11063799006|261022105027099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261026140227099003|261028144727099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: ECui18MlIgWMKIYCs/9hJqcIb28t+f7SjbA/2GVksW+TyI9B0BFOz0QKZpV6WGy7Vl352x0vyDy6630DR11tvKrvgrmzsui5wXf73r6nMmR/Nbx2gkQBBL38UmX+WN4GRPCDlbmL9rZLIfCdjxwi53Nz6ptn9ZBJ5Lzh3Br9KglgCLIASGxROH/aIU9J/R3K+/fwNYCD2kiJNddtDvQ+x4fuQqA3gpIwMKitheOtpP2mYItjRgklFAXwrIqU09ejxeHQ+C4GtjYV/FP3dQSY08c2UCiBhQedCEssJly7IKaqpuHw960G/jfxett+YOvixK3wYfmxJT+zO+Fht+bgPRBHAmBx3BSOUHM0Xul1k9tJ4XDhOntqwhnJ56Qlw/GPYNfd36S+pKlqYXC4eXdB3VWyJEj1cQXrNEwFO06p+baboN8JEcz0Rn3tadWvUJ/BbqdXkEDmGBDdUfvav3RDpmy2F1ajyM7aFQB++Ap1/JlSOpJF88h8u6TN+Iw1BjOGbuk6GCiI3nqJgfRYqGU9RGYaAFYmIs/01Zk0m1veqBYxaU79ZUCTDtfz9QmG5vQF+lOw3B3uIbS91APPEXY3LfOuV2wc3cg8h4bSKI8LHLmbU/4ongD2/MvHJikGJ2skaLcqvrXyFUq2GpQc+MnRYlwrtgCffnrrhhkrjfZh3Y/dooTI6jtxlWj4gybswlUvoL4i293uGpysEyY+GSnG6w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(1800799024)(23010399003)(82310400026)(10067099003)(56012099006)(5023799004)(11063799006)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026140227099003)(261028144727099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ebr1u7YbfC4KwFcPJa5zyAz9PcMb9VNhvNXHhRx7rpNkkpScy8Sj5BSR7fLPK2qajgh0bF9Xx6XZcJ+IqTbaAqhsk771RTZj5aKnFI+WDQIpeKtVDlqvOTsuBGf7pWa0HHoU9V1/+C/ayW5IDDMf1YfziSNF0QeeCvoq1id77oKXWGNQ6gFfOlql01nTqqQ8Awso1GThCnfmGpq5Sbbw+K6WAzY360OpJLEEYbduEQHt+lloptWeLuFPV4OpKvgTj2SuqTErkx1//KydFttVB6eQUxA6FjBTcK3APms8lpp17cFCKu9sU8duCKfprRKF55PY2Jb6FevJKhKGHVuBDblzSz+OynLNLVeeppggcqlvsaA9NCW+R4h1+HW2oCBsWyHp+h25Ahm/Es+83nxihPyaZfTSkUQ83CubBYXSvzkBD6lyTn9tMS0Snt8X83pb
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:31:36.8800 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2920a57c-6f83-4d38-79e1-08df4ee64230
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF00000203.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4361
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

The profiler ioctl programs the hardware, but nothing keeps it from
running while the device is being removed.

Run it inside drm_dev_enter()/drm_dev_exit(): once drm_dev_unplug()
returns, no profiler op is running and the ioctl fails with -ENODEV.
Files opened on a partition render node are covered as well, since
their minor->dev points at the primary drm_device.

While at it, report an unknown op with dev_dbg().

Signed-off-by: James Zhu <James.Zhu@amd.com>
Assisted-by: Claude:claude-fable-5-2 checkpatch
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c | 28 ++++++++++++++++----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
index 3c9150af9f46..c6ce78bbce7e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
@@ -26,6 +26,7 @@
 #include <linux/capability.h>
 #include <linux/string.h>
 #include <drm/amdgpu_drm.h>
+#include <drm/drm_drv.h>
 #include "amdgpu.h"
 #include "amdgpu_userq.h"
 #include "amdgpu_profiler.h"
@@ -167,21 +168,38 @@ static int amdgpu_profiler_pmc(struct drm_device *dev, struct drm_file *filp,
 int amdgpu_profiler_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
 {
 	struct drm_amdgpu_profiler_args *args = data;
+	struct amdgpu_device *adev = drm_to_adev(dev);
+	int ret = 0, idx;
 
 	if (memchr_inv(args->pad, 0, sizeof(args->pad)))
 		return -EINVAL;
 
+	if (!drm_dev_enter(dev, &idx))
+		return -ENODEV;
+
 	switch (args->op) {
 	case AMDGPU_PROFILER_OP_VERSION:
 		args->version = AMDGPU_PROFILER_VERSION_NUM;
-		return 0;
+		ret = 0;
+		break;
+
 	case AMDGPU_PROFILER_OP_RESERVE:
-		return amdgpu_profiler_reserve(dev, filp, args->reserve);
+		ret = amdgpu_profiler_reserve(dev, filp, args->reserve);
+		break;
+
 	case AMDGPU_PROFILER_OP_PMC:
 		if (args->perfcount_enable > 1)
-			return -EINVAL;
-		return amdgpu_profiler_pmc(dev, filp, args->perfcount_enable);
+			ret = -EINVAL;
+		else
+			ret = amdgpu_profiler_pmc(dev, filp, args->perfcount_enable);
+		break;
+
 	default:
-		return -EINVAL;
+		dev_dbg(adev->dev, "Invalid profiler op: %u\n", args->op);
+		ret = -EINVAL;
+		break;
 	}
+
+	drm_dev_exit(idx);
+	return ret;
 }
-- 
2.56.1

