Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0AEC606A32F
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:31:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XZ3UwqXb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8316410E02A;
	Mon, 30 Nov 2026 13:31:47 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012021.outbound.protection.outlook.com [52.101.53.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 55AF410EFF9
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 13:31:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZJYeUEqh1sulb68kjo+rRKgg6EjjKaIjaZ+lqKtek1V54DO6+OPyOI7panN0JmSpOXDzeITuabnt+FV22ZZIuRREQRrOy5gN4/v0igYYK2OecrhQPwXK4yxgXgQ0SBWMyC3nfIcl2aS7/0E4eIAm0aMma5IuHcb580zKZp5JyBgLMSlo0lz/mvYSINnOzVyvLg6ePvA48MRzswQtY5v7jIwH9erv8hPXYnEu6vnFZUE+hhIZ/JAMk6nHE3XEcE9SFcpJC+dfbCH1hOXfcp3COmgogFGqbSXnHYj5KzmvqpByTz5buIVDX5pHYtw3bbG8XwIcpY7RXVMvqza5yNUSoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pJrdmMCA/GWwPl8zyiczAqqAb2gDcyBSyxWc53n8SGo=;
 b=XOP5uDthYOwIvpOqVZ6Okk0mLztkgyihzacz19aFY147kxnLr5hct3Zw4Tgctgq7yj6HWhpiWHCo7p/S7OhqvMdKLUd/F0B6u5d6C3Wzwv8pKa0jq0O0VMFlak1HXQtTQkLAxaxzgtK35mIpi+XfQDtqYw9p+uSAgxOl23dN0mqmyMaF3N3KdAyjW8ub0hkweESPGEZceNkbqmmARJJtxg+qc4PiCaPQSLHRnJ8rjAnPzBDjgGTSrfHz5T/b3X21Bh+2gJGxgSFxChA56jJFXDenOJaj/7BaP9XFx5dprM6Yl2HNqwR+OKm6OdoZyg93kC/X1w8K3+hH9PeXTEWiUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pJrdmMCA/GWwPl8zyiczAqqAb2gDcyBSyxWc53n8SGo=;
 b=XZ3UwqXb7+kgph7B7Tbpv7PoWidAiFQdY0/tE7aFH9AW45sUQF3eKDbz2R3fTTNxwlv6mxYcKLbztG+OvG9XSS1iI7mSQvGt/V2v9uGxGSX1DI7aFU8Qn1jBEPlUwnrpupJOdgzNZ9S/X5JRxxBukAHE+GULhWxu/dir4Lt3OuU=
Received: from SJ0PR03CA0360.namprd03.prod.outlook.com (2603:10b6:a03:39c::35)
 by BY5PR12MB4259.namprd12.prod.outlook.com (2603:10b6:a03:202::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:31:36 +0000
Received: from SJ5PEPF00000209.namprd05.prod.outlook.com
 (2603:10b6:a03:39c:cafe::3e) by SJ0PR03CA0360.outlook.office365.com
 (2603:10b6:a03:39c::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:31:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF00000209.mail.protection.outlook.com (10.167.244.42) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:31:35 +0000
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 07:31:35 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH 07/28] drm/amdgpu: make the drm_amdgpu_profiler_args arguments
 64-bit aligned
Date: Mon, 30 Nov 2026 08:30:56 -0500
Message-ID: <20261130133117.3281156-8-James.Zhu@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF00000209:EE_|BY5PR12MB4259:EE_
X-MS-Office365-Filtering-Correlation-Id: 14cc3bf7-8e72-451a-8487-08df4ee6419e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 1rMNAccfbQEvO6AtjGzJ67IaJl2u/C5w1+NHYPIYGxUvZrlGuIO5ftuxUpKe/3JNZGtsbvMx6WVW8vsnyJUHAIlqkI6dclBARAwtFtHjW3zdLynqrbD3/GUyG+oCRkF8tdGFzAvhkQoDBsoFuTr+PAC0ofDkQnd21RhNtpF9fGVcFm+J5P4nv5xL58bIiuJ1t98vp/jR4ApQTrT0n2izkA2rYa1J/NCQ5NU9fOjTTQ7ISvcVaWjo8EK+EYrHsuF1qhpg7BLLHfxwvdRDtk1mRDTdT8zlIqJlyruGnwZwgHNJqcysQOgcZB/mjN5MA02hFodcmoaBZMUWk99wOmMgsIIP6jnzAyZVjJ3q77Cbs2I50JPDr3ndENMWKuG4at+dWLafqUrfdtNvUysBQh+7WPjFSa7K4F3rSgwObHMP+xLtB1jacysDBSxGAALPWUnHvVqBCtnh+MgCm2X+l6XD3UfVR6suNasUutPO3Dj4qWnL2DC8MpRQcGhcgxi+llcfxVnXd0IAj1/6Ox3sIZtcYtGQl81RDU0KTRwH2rtCjQD+9gvS2f0b8X21crUUqkDeh+hR7vmWPp0j66BEPhUxbsq1mIMg+f9HLOA+le5ncjGAPsIRbffcLL23ZEg3Vs7VEIT/zj5lL1gwNroqJBp6s9f0hB73mXtDNYdGbvldrYMCRjud0Jp9IuiinlQJZZD/Sj9794BS+dx/pEpKk5xOSQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: TX4w3oLyRLvq7cLYtFpk7PCYRiponVizPQ/4H0DKlDAgXgred4GmO4o0oAnBql+qLeh3VcICGkX4DFvphVAZIu7A2ZDqbSz1kQbVzf0/5Jimf61AGzyjHqmodxXjSDJz8yX8asOJjtCA+8WEpYv8GOF5GIlqnL/CPYL4xI4fQmL4uov0fc4/IJ4+SkNpXSiTZOWUFtaHJbfBQO8PZTlWgWZOlQYVMZmT0Ui37hC1rObKJsJys55CTBUws7KayoeEaOFqO8ULTJirDUlhNmcjwObjw46mwXwXPeFOx3MPhrTiA64R1sE9d0uCHypOWbWdExeJR7WBJvXowk+Y+Ym59XLK47uDmhhRQk+SbyxvukYyMvhcE1W2WQwzaS2D4yZvnOsB9xyBPjiUWo4j3qARF3bbt5079eeyDb5n7Q1Lkr0yXSz4yOlEnofmW5QjpbSZ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:31:35.9520 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 14cc3bf7-8e72-451a-8487-08df4ee6419e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF00000209.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4259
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

The argument structs of new profiler features will be added to the union
in struct drm_amdgpu_profiler_args, and they have 64-bit members. The
union is at offset 4 today, so x86_64 would insert padding before it
while i386 would not, and the layout would differ between 32-bit
userspace and a 64-bit kernel.

Grow pad to 7 bytes so that the union is at offset 8 on every ABI, and
reject a non-zero pad so it can be given a meaning later. State next to
the union what is required of a new argument struct: no implicit
padding, __aligned_u64 for 64-bit members, a size that is a multiple of
8 bytes.

This changes the layout and the number of the ioctl. That is acceptable
because the profiler ioctl has not been released and no userspace has
been built against it yet.

Signed-off-by: James Zhu <James.Zhu@amd.com>
Assisted-by: Claude:claude-fable-5-2 checkpatch
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c |  4 ++++
 include/uapi/drm/amdgpu_drm.h                | 10 +++++++++-
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
index 41826f4e7dac..3c9150af9f46 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
@@ -24,6 +24,7 @@
 
 #include <linux/errno.h>
 #include <linux/capability.h>
+#include <linux/string.h>
 #include <drm/amdgpu_drm.h>
 #include "amdgpu.h"
 #include "amdgpu_userq.h"
@@ -167,6 +168,9 @@ int amdgpu_profiler_ioctl(struct drm_device *dev, void *data, struct drm_file *f
 {
 	struct drm_amdgpu_profiler_args *args = data;
 
+	if (memchr_inv(args->pad, 0, sizeof(args->pad)))
+		return -EINVAL;
+
 	switch (args->op) {
 	case AMDGPU_PROFILER_OP_VERSION:
 		args->version = AMDGPU_PROFILER_VERSION_NUM;
diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.h
index 8a546e0ae0a1..94affcd5930f 100644
--- a/include/uapi/drm/amdgpu_drm.h
+++ b/include/uapi/drm/amdgpu_drm.h
@@ -2070,7 +2070,15 @@ enum amdgpu_profiler_reserve_ops {
 struct drm_amdgpu_profiler_args {
 	/* enum amdgpu_profiler_ops */
 	__u8 op;
-	__u8 pad[3];
+	/* must be zero; pads the header to 64 bits */
+	__u8 pad[7];
+	/*
+	 * The arguments of the op, at a 64-bit aligned offset on every ABI.
+	 * The argument struct of a new profiler feature is added here and
+	 * must be 64-bit aligned, which means: no implicit padding,
+	 * __aligned_u64 for its 64-bit members, and a size that is a multiple
+	 * of 8 bytes.
+	 */
 	union {
 		/* AMDGPU_PROFILER_OP_RESERVE: enum amdgpu_profiler_reserve_ops */
 		__u8 reserve;
-- 
2.56.1

