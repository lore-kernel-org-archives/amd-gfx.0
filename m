Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 953F2606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 10:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tYFGcgxa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3735D10E6A6;
	Fri,  4 Dec 2026 10:52:27 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012039.outbound.protection.outlook.com
 [40.93.195.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C3D2E10E6A6
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 10:52:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jHmNBf44ENFfX2diOsPV5eTFGB33PC0WJ/bkEmTNY3KCpyzU98+H0kXNDlJ67+x2sD5MASdvLpkcGwX81iCIZDoE8m7/FKa5YgO/g/567mgbIq9NKFQ6yIkxPoSLW6y+sbi4SrIEsTyR6yAbllr09wEWzo2G2zgtTu35G9mo6IxP3D1WfF83+jMqdL8/JU6kr1KU44h/ODpA2Z+bR8Ug2jR8ABca4mMu4imjSy0+NP0FfdaqMswW0XLafrxkGg7u6Xcc7Ad4BJRJmqZAPkOZ/jir4Ya1zPgiRjIXpnrqnmjqI4UDia/G3ApSozZNYy0QHAO56dp2i8Xwq/8Cbwx9hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YKd+fB4un/U9mD5sB76jAN34JY5iy+XGlHQfF7bVsYY=;
 b=sMvezqUQj/QpxmjJWgTfNxBlTV7I8tfygOn9VzCfx3BPQYZN5495Pbr3KLToTJ40CHnTNWPxsGaS67ODmpypwdvTT6uocqNu/GLcwOT4nLcWiYd7DfVGjuu95kz+mwMuVkFr2IAloNrGynkf3od4Q1jBPQf/6w8QyKQTwiwnLVNFVqlWCTtZoDb1LtQrlj73W4GmstJNN9AK7dQ8YmeywJO5NIB3j2yp+oNV7uNZX2p5wWzFuqdr77PgKIHwHP19vx+LZDB0nL/SwsoPSLXul/rwwQNDPKnFL4Pr1ozNYct4ibooUg3nQvzvAkt4rSXLOmlEHyEc/pxFxhij5qAUwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YKd+fB4un/U9mD5sB76jAN34JY5iy+XGlHQfF7bVsYY=;
 b=tYFGcgxaL0C9XQmAkW3EfvA/jQqE2zZY/WnJI4pis3aPYQkUw8VbcwlbAPeypymu6I3ISxXtHMEw5UA68zKcB3AtcK41hagaR4CkqMpCVFhclMztqC6/wApMFZv8FrsXyZiP49kelkz3uMyyITFqr3Ru1f/D0OVJLVNDhMuJEBU=
Received: from MW4PR04CA0331.namprd04.prod.outlook.com (2603:10b6:303:8a::6)
 by DS0PR12MB8765.namprd12.prod.outlook.com (2603:10b6:8:14e::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 10:52:16 +0000
Received: from MW3PEPF00001652.namprd21.prod.outlook.com
 (2603:10b6:303:8a:cafe::80) by MW4PR04CA0331.outlook.office365.com
 (2603:10b6:303:8a::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:52:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 MW3PEPF00001652.mail.protection.outlook.com (10.167.249.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.639.0 via Frontend Transport; Fri, 4 Dec 2026 10:52:15 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:52:14 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:52:13 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH v1 01/34] drm/amd/sriov: add PF host build wiring
Date: Fri, 4 Dec 2026 18:52:08 +0800
Message-ID: <5e06de905648ab0f2e9869ebdba894b8e95891cb.1796380206.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796380206.git.Emily.Deng@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001652:EE_|DS0PR12MB8765:EE_
X-MS-Office365-Filtering-Correlation-Id: 593b4185-9430-45d9-9497-08df51f4a909
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|3023799007|261009223027099003|13003099007|22082099003|18002099003|10067099003|261028144727099003|261021121427099003|261102123227099003|261022115727099003|261022113327099003|261026121527099003|261026140227099003|261022075727099003|261022105027099003|56012099006;
X-Microsoft-Antispam-Message-Info: ZK0osTJguLettWznfvnnUBEaRs9AHOgioSHcFmixR8LIAPB1UCREoj/K013kX5GsAAmC+SCPn5jgneVmNqlOCF+uecZ4FHNq4gumgvDoRf8x2zaSkV24LxVdxxT5ZGRyEE5WR2jFEwktqK4bHBlJ16XgwciwRuqJY+/tU7wWGc/hbHgEf1mf7LOZVWjD8pULTRYDoqUUY6SHla/VndHKDtfbHR7DIAGQk5zI7RJujj02OsHG1CI5C+7DU5G1UYuFe7NV7zsUP0cCwF6GZkKnETHhgqb/zsyKaCWZc5eRk3lSfLLcE04LrK2DomAuBZHYbHyypXDWwdV5XCKwPqYwzs3Sj6M24YXHoGOLlHA/bJzDZ/Bw6vX/cBcxo4TbzhR3jFD7/rW85m+LYJcjxESq7SlODpZ6GFyQYfMstMPm6e9X0H4gzNEdbxQ4AmJhftBWu04TH6Yg5Gu03PgcjLWvojhRpbcNLLfA3THY8cXZwE/nc5Fqtf6/dAJjeaEwcdztl0UNI0BSoQu03yozg11erGdY3E6QZ6YjPin+Wfu/eHKDApOkHoB95kmjm53rUB6SNHEbzzVLfwvEIMwBuY3ImMtE4hHmyTvOjVtUley0eCCc47hEfW+M5rt3iXF+xPOeYhHFNCSYe6Q0J4994+qQMQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(3023799007)(261009223027099003)(13003099007)(22082099003)(18002099003)(10067099003)(261028144727099003)(261021121427099003)(261102123227099003)(261022115727099003)(261022113327099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: N7D3Ru7TNpSjJntVBg03JUMEeULCinBQIvGbHmYB+ZaHVkXmKi830ZktWYloO+QvewrCTCkpldmXmByvWwXoQ54hzvC+/3pgFT8g+7MTbuWi5iOx79gjGmv9xg5iBVAjF0SIBS/agb1ojKgpmm8amJhjqQlcZ/DoNah9VFRBv9ub1BsngIfq5n2yiBNRH3V+DuEb3Qj9GHYra64JdUQ74Pq3RFglhqegmlfpuCnC0Witsd99+kpMXHNK+pUlBfHjjna4+KMvziZoEVCDDO1qFHNgT+kf/mr0GAaULPCcfNwCqPlARQ8eL1b6dby4+ZDNib725dnm85WKouBesqIFiJ1UkU22+vG9uAWWwo87eGdBb2e7Vc/TusIxM32bIba8YR8fwEg2MriKVVNRc0rTZcUoAG/sKkpy4UlFN7htgAp6boRdL5tf8qGY8evr7a6w
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:52:15.8658 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 593b4185-9430-45d9-9497-08df51f4a909
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001652.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8765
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the SR-IOV PF host object list and MAINTAINERS coverage. PF host
support builds with CONFIG_DRM_AMDGPU; no separate Kconfig toggle.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 MAINTAINERS                        |  1 +
 drivers/gpu/drm/amd/sriov/Makefile | 26 ++++++++++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 drivers/gpu/drm/amd/sriov/Makefile

diff --git a/MAINTAINERS b/MAINTAINERS
index 937de66ccfdd..ce150e4d4ebe 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -22432,6 +22432,7 @@ C:	irc://irc.oftc.net/radeon
 T:	git https://gitlab.freedesktop.org/drm/amdgpu/kernel.git
 F:	Documentation/gpu/amdgpu/
 F:	drivers/gpu/drm/amd/
+F:	drivers/gpu/drm/amd/sriov/
 F:	drivers/gpu/drm/ci/xfails/amd*
 F:	drivers/gpu/drm/radeon/
 F:	include/uapi/drm/amdgpu_drm.h
diff --git a/drivers/gpu/drm/amd/sriov/Makefile b/drivers/gpu/drm/amd/sriov/Makefile
new file mode 100644
index 000000000000..e6cecde6b77d
--- /dev/null
+++ b/drivers/gpu/drm/amd/sriov/Makefile
@@ -0,0 +1,26 @@
+# SPDX-License-Identifier: MIT
+#
+# Copyright 2026 Advanced Micro Devices, Inc.
+#
+# Permission is hereby granted, free of charge, to any person obtaining a
+# copy of this software and associated documentation files (the "Software"),
+# to deal in the Software without restriction, including without limitation
+# the rights to use, copy, modify, merge, publish, distribute, sublicense,
+# and/or sell copies of the Software, and to permit persons to whom the
+# Software is furnished to do so, subject to the following conditions:
+#
+# The above copyright notice and this permission notice shall be included in
+# all copies or substantial portions of the Software.
+#
+# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+# THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
+# OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
+# ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
+# OTHER DEALINGS IN THE SOFTWARE.
+#
+#
+# AMDGPU SR-IOV PF host support
+
+AMD_SRIOV_FILES :=
-- 
2.34.1

