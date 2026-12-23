Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B415D606A33C
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 08:52:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=i0JtoFpE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4CEBB10EF25;
	Wed, 23 Dec 2026 08:52:00 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013000.outbound.protection.outlook.com
 [40.93.196.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 20DAC10EF25
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 08:51:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UrztUhahWeLmiN6asYH4cpgdbzqsXHoGh8Dj+4XY3mup33NICp7wElgJgQlbB8LMaM9bszpSiuf+a/uZ5x4VBBJ30ax5wmb8Q23lsf4/4bQkROFJiYqJCBhPTa548cXwOACH0Ctnzf2i5nU1cq5SN5DSw3hpr2N0zJnkPvh6L8WhLcxljeaQpFhJHm6OVOq6kln4JxcRafx4IBgxiweEc5DHJS3NyWVVTE5CXEcLHQkxkFUwJ/H6UsT3+RCF941av6OxSKVkml0C+Hl/A+9hgxJyYlgFfx00RaTd8bpBQk8dPIcSmq9DB2qZ2kDdWGAgB59k1EG9HdMZ9ZZdsImraA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2AoX9qKSLGA6mdgccPlpX53lW9xqS5VpeYGJsCW82e8=;
 b=iSUFnucasapnX0Wdsdzo5V91iA+joB8WtfqlmYOy5SYVx8Y0z0HlCpatKQnO0+kSUD/WoXyVEaIUcCDl5FX6kYQIfZ2VmLBa4o5d6lt460Jih7nZkzZrWixCsa4v9HEiooLDnJR9y1YdhqsfAuqA5Qyw6vBbylv+hoyzO+17ee99co391NpnjSIYyNssFg+kgQc0FiNki5cvvJemqj/uzNhvKgF22xXxT5aL/aiUgSKUv8YmEV0RkD2fWA2ac54w6RElWhvCESVUvBTZeMq1UVr2PFmt1sl3BvSR9p++K0+V+tZ6Fpmvwoa9Y57BNXgX39k/MZkbHbsvKaKG1YpDDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2AoX9qKSLGA6mdgccPlpX53lW9xqS5VpeYGJsCW82e8=;
 b=i0JtoFpEv2qSDVXP7XgXR2xcdphQlwjm/SzAMwmqivA+mT1sC5uNKH/prunI4hM6R65tPDD60tpaollgvQv2NEPZjtrZMGG+nX7HgyrJL6xR5LoVX4rtwA27AsdtiZQOBuL1LNatpbO2PN28D9hQULroYpdTZ/JomBTdxaz8KKk=
Received: from DS7PR06CA0039.namprd06.prod.outlook.com (2603:10b6:8:54::7) by
 DM4PR12MB6012.namprd12.prod.outlook.com (2603:10b6:8:6c::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12; Wed, 23 Dec 2026 08:51:51 +0000
Received: from DM3PEPF000265C0.namprd03.prod.outlook.com
 (2603:10b6:8:54:cafe::af) by DS7PR06CA0039.outlook.office365.com
 (2603:10b6:8:54::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Wed,
 23 Dec 2026 08:51:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DM3PEPF000265C0.mail.protection.outlook.com (10.167.23.181) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Wed, 23 Dec 2026 08:51:51 +0000
Received: from prike-code-pc.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 02:51:47 -0600
From: Prike Liang <Prike.Liang@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>, <Pierre-eric.Pelloux-prayer@amd.com>
CC: <Sunil.Khatri@amd.com>, <Jesse.Zhang@amd.com>, Prike Liang
 <Prike.Liang@amd.com>
Subject: [PATCH 3/4] drm/amdgpu: Expose user queue statistics through fdinfo
Date: Wed, 23 Dec 2026 16:51:06 +0800
Message-ID: <20261223085107.1784461-4-Prike.Liang@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223085107.1784461-1-Prike.Liang@amd.com>
References: <20261223085107.1784461-1-Prike.Liang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C0:EE_|DM4PR12MB6012:EE_
X-MS-Office365-Filtering-Correlation-Id: 7dfb6761-1534-4b0d-1822-08df60d1fca6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|36860700016|82310400026|376014|18002099003|22082099003|6133799003|11063799006|56012099006|10067099003|261102123227099003|261009223027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: QSwp3UTpZSUuoUCrUicJq500miaUvTveR2HFszTI39uzCU3dbJbAIt82Q7olN/tDUrCBwxI6S1FriilP+kLJOQ0c93mfV8YThPPrvTV4n+dKp2Bs+Ltanq+dk/o9HjB9P4m/s41t7N+e5zDYG9PPoWzCdKIbBzOxUmFQJFD6+11SbE1cvBB4h2ulRb0x5BuRphl90rsRL8amX6NcRjfQBIcCntdJRf00R7hfOiFIURIurU8pF9b5Yc0dwcklDQ+TwafvqWf3SMQ0OeMOJgXm+rlneU6CYTd7o0PpVxMmezIukfkB/t1pQoyaibPECU31Jxz6w3VhAWhA46VkzwcSso1pBbqZuJsY1csh2kkYGn1UzJuNmOoNqwGGxnDjER1eISnyFsTf62+iEgaEmzriDPUX7jC1lOzofhDc4ftAIpXougovAgt2drqFEX86EnExAd+NbWF1fYRjyFcrtah1w884i+DTJITOMQQeAvVEoh001sjz5m3Hyii36RRZ5zJYEzA3nsBnsqnhDF462VordFQ9FG4XQSoDuP+5mYFXbYuH8KZWXFF1B8enZQIkKb2RQNCn0cO074E+Oz6O/XH7oANi+7/PkkIGCVGYDuBNUp9vMy/sI8kInR3U4nnf1mAQ2Oe4mY/iVwm6pynD9WJB5r7hCk6j3Jg5Uy3aM5wznp8VR7PUfnleU6a+L6OTCvRo2sfN/p7992Vl/9nb1aqPgA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(36860700016)(82310400026)(376014)(18002099003)(22082099003)(6133799003)(11063799006)(56012099006)(10067099003)(261102123227099003)(261009223027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: M0256G9J8dqlS0GH6KTekh3DCvY0ttkDyc4i5jIIEcpCHrlpgFdmiD15CVK5roQMj938b9JA6arrjxA55Muavl0bSoni8dASeiEXUifisQ+yjtJVArgWLOmLvkspWF/bR+pnECx6A7MAPldhO2ycZFlREi87Dxxw93JBIPODpmqkCg9jK73eBawE4YGAh2apu8Snj3WEHj/GsvMY1sSFC3FKuKFPSxUBQaj7uQR4jYd6w8w74KoNaV1L7giY0YpbYkTZy5Ly6yKSAQs3ZFFqmCBT7PJRh/pb1jeQ8oE0kn13iY2okqWeyI5yMt3+C9+1Lb7F2mvviyXS7rhv41XCPeVCpHRl2Dax7d1yje0ttgKWwOD71T5dz1h4J+O6iLN4QmXmCvC2l83iBzC3AxyLCknpfgKkX/GdKFm1j5oNpbxMjodfIHR44SFCH14KzeYI
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 08:51:51.2316 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7dfb6761-1534-4b0d-1822-08df60d1fca6
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265C0.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6012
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Report queue counts by supported engine class and aggregate hung and
invalid VA counts. This lets monitoring tools inspect existing clients
without recording queue lifecycle events. Include zero counts so a
reader can distinguish an unused engine from an unsupported one.

Signed-off-by: Prike Liang <Prike.Liang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_fdinfo.c | 24 ++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_fdinfo.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_fdinfo.c
index b349bb3676d5..05ae9ad02705 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_fdinfo.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_fdinfo.c
@@ -55,6 +55,28 @@ static const char *amdgpu_ip_name[AMDGPU_HW_IP_NUM] = {
 	[AMDGPU_HW_IP_VPE]	=	"vpe",
 };
 
+static void amdgpu_show_userq_fdinfo(struct drm_printer *p,
+				     struct amdgpu_userq_mgr *mgr)
+{
+	struct amdgpu_userq_stats stats;
+	u32 mask = amdgpu_userq_get_supported_ip_mask(mgr->adev);
+	unsigned int i;
+
+	mask &= BIT(AMDGPU_HW_IP_GFX) | BIT(AMDGPU_HW_IP_COMPUTE) |
+		BIT(AMDGPU_HW_IP_DMA);
+	if (!mask)
+		return;
+
+	amdgpu_userq_mgr_get_stats(mgr, &stats);
+	for (i = 0; i < AMDGPU_HW_IP_NUM; i++)
+		if (mask & BIT(i))
+			drm_printf(p, "amd-userq-%s:\t%u\n", amdgpu_ip_name[i],
+				   stats.queues[i]);
+
+	drm_printf(p, "amd-userq-hung:\t%u\n", stats.hung);
+	drm_printf(p, "amd-userq-invalid-va:\t%u\n", stats.invalid_va);
+}
+
 void amdgpu_show_fdinfo(struct drm_printer *p, struct drm_file *file)
 {
 	struct amdgpu_fpriv *fpriv = file->driver_priv;
@@ -114,6 +136,8 @@ void amdgpu_show_fdinfo(struct drm_printer *p, struct drm_file *file)
 		   (stats[TTM_PL_TT].drm.shared +
 		    stats[TTM_PL_TT].drm.private) / 1024UL);
 
+	amdgpu_show_userq_fdinfo(p, &fpriv->userq_mgr);
+
 	for (hw_ip = 0; hw_ip < AMDGPU_HW_IP_NUM; ++hw_ip) {
 		if (!usage[hw_ip])
 			continue;
-- 
2.34.1

