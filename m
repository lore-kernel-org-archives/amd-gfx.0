Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 540A6606A330
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 10:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=20LgaV+S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D904110E768;
	Fri,  4 Dec 2026 10:53:12 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010061.outbound.protection.outlook.com [52.101.46.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A2C1110E768
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 10:53:06 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JyZgVQguH4PDCXBm7fp17dlqsL8bmYXsgPe+IUSFoHX08njl/Pr3BwvRq8uAZ7W6XMRrqwT7Hp179UdEhfnYwrH3iaBSJDLo2h7vdpucWxk1AUe05K6VrE7jFDsvpV2nEGFonbm/xvZcFcwQSEi+zAYEr20eNvq0zKCGhFxhJ0+NMMrDgBanQ4HAD5KSH4W6Tzu2tbW+KCEXiGpkhM5GQgzxtVj1fbYbH72CgsJJzxGlYFhca+SxX0EpN052S0yYjo6sZqmNtuxr7XYhDUisAO+sCNYzOHUn/26V4H7X3SvlILSMaBzuc29Gpt1BPXYL2OWXcaJdtnMrKLd43tcTGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=51SEQUP4ysgVYqpqWLgw4DZEHHgItuUynTwwjXAqoNY=;
 b=FUTeG6poqtNOJ3+HPDPE2B0tf+0ZXvyBQfAyzC+Kvlg8ExQfKWMvAiQg0/943oOZpW8rv9enMsyJLz1WL4/ZQIuNAGeWG1Ip6TCW2+YK4PtwLzCBAHmUTJXnlOAWgqwBToiN4Tn2B/Rlfh4C8hN8SwNelZBdc9Galx6+SOeH/t/4+EQ4Hs1E8x0VT3nrYuKZScTIiN2aXH6m5ntgXFDYTXMcZVjMMw4OyypM25Mgm4kA9dbW6k7rIyJwQmAYQkYpblVBDAPVLvF8SmfOuCAjFZr1QmHlMCrirOUpgMCdcOMdCLvIZMi5jvlK7lm/Flacqo0M5wGRmZ1cR994ePJbsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=51SEQUP4ysgVYqpqWLgw4DZEHHgItuUynTwwjXAqoNY=;
 b=20LgaV+SBfbTXQ65hxDyERmxGp8NNJ2Mx1vsVyYRYX1KsSSGp2FgRLW2t5Fz/dra3GpBUG7Ryp5BMkv5hyTnmwFC93mv5gZ4UygRsYLnB1rWM9w4qmcgG0tOl8aw0/fNhTa9mrvxOBDXuyK9tiacVzMygNNW/3NnAoXs5Sj4fyk=
Received: from MW4PR04CA0355.namprd04.prod.outlook.com (2603:10b6:303:8a::30)
 by SA3PR12MB888877.namprd12.prod.outlook.com (2603:10b6:806:533::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 10:53:04 +0000
Received: from MW3PEPF00001652.namprd21.prod.outlook.com
 (2603:10b6:303:8a:cafe::77) by MW4PR04CA0355.outlook.office365.com
 (2603:10b6:303:8a::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:53:03 +0000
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
 15.21.639.0 via Frontend Transport; Fri, 4 Dec 2026 10:53:02 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:53:02 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:53:02 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:53:01 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH v1 06/34] drm/amd/sriov: skip MM IP blocks on PF host
Date: Fri, 4 Dec 2026 18:53:00 +0800
Message-ID: <b06855910d426b59575c6dd8fe330cb272bab4a6.1796380206.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796380206.git.Emily.Deng@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001652:EE_|SA3PR12MB888877:EE_
X-MS-Office365-Filtering-Correlation-Id: 70ed47af-1aaa-4b44-d633-08df51f4c520
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|36860700016|376014|82310400026|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: 7OZEWTQI3eTeTGUtYsL1CaLVrecqBdUx7rMcYG8gMP7MaBgSh6bbKKY2+Kz0ude65JvhUv2QDz1fyvyycTN0OmRgAYx711jdGEVZT2WQdW82Zh6QC/lKK4EFe3/F/x1Sa4JTJr9RysyeWIYpHLo9kVl6egnmu330QUwR4+Ggp+YYHsHtbfAeu3ebAvrUdSUm8sjwkMXgLV4B3aXfuFEbnDiydCLy5Oma9Qo31krSS9PvTKtXyTOc/Hy748+3fH/HxnLng6BqlcDYJmZmRQ5dSdHfhyNkiaj+ZkRfJlJ3gDQXf0UnrYt5rTYxWSTrzwUgANKk12yfYzoHZVdB/R1Q477o3RNcgNpaXiFXU5OBaj688l4LGezfLqAXF9p9kBru7LxCbliiEN+MOhEc+cMVTGKqxGb+PKf9txxZJTdaMDIXl3eLdtdixo3KMxYdV6klIErbCbpaXuC0pSstL4dnw8m7CkyobA4sXOLLEcN6tiuNg9oiUyOa4MDtO42m88cCgxH2p05SX35GGulxNwCa/Sm+eeeeQq785j+MKRNHDvdZ8sGV2HC6+XmP/OA9sqYPWyizNpBi5ompXyPcqR2sRATftrFuejbR9GEB1c/LBFHlD+4EFhVdNO6uH8kqrQqme9cKmagvANzx30Z+iR0wnyKiHKYLxPXLcr9/WcxlFAcWSN6Hzz4phR/wpX9HSZg5GF7Rob5DMEfdGuUAEQbJ+g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(36860700016)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: EndtRbRBp/in0S/g7nqy0fwLDiU5d72jJ6ecsqdbtkbd3kG1SwjAxh/dIVFAStyyjPSlfZEbwyNIGuyVgUWqbtkrKYS6AKoAYTDCZSVginnv+7Dp7hgnP4TUn5s7/WgBWcWdftD9khUQxEe2367duHMBEQgGWVCDcHbtoLep+l9oVoR22OZK+P2ukPI90dFbGA6gXd9p0Y9Z27i+6poHXQIcA1hq7zHrIx4fgg3n9K3oZKtf3dHjfBVrsrthQZX5nRoUIt/M8ho4X65OLKsLH+/V5cPBdFCIopGiXdH1iLxSNSvMuANbcQArkcg0Sc83nDVUcAuFe74skMN7efcRrXq1OejyuBII2HDmYojR6AGylUsMic3n29cMp1oCF2Y1e5JpKHbSYTV48jfuKoEflOohyOnj0kbbkwXaZbvyhFmJpS+BeFGaMs0h2uh2oPcG
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:53:02.9946 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 70ed47af-1aaa-4b44-d633-08df51f4c520
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001652.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB888877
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

Skip multimedia IP block registration on SR-IOV PF hosts.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>

Acked-by: Alex Deucher <Alexander.Deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c | 28 +++++++++++--------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
index 35de05dd4fdc..fceade734a64 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
@@ -4142,25 +4142,29 @@ int amdgpu_discovery_set_ip_blocks(struct amdgpu_device *adev)
 			return r;
 	}
 
-	r = amdgpu_discovery_set_mm_ip_blocks(adev);
-	if (r)
-		return r;
+	if (!amdgpu_sriov_pf(adev)) {
+		r = amdgpu_discovery_set_mm_ip_blocks(adev);
+		if (r)
+			return r;
+	}
 
 	r = amdgpu_discovery_set_mes_ip_blocks(adev);
 	if (r)
 		return r;
 
-	r = amdgpu_discovery_set_vpe_ip_blocks(adev);
-	if (r)
-		return r;
+	if (!amdgpu_sriov_pf(adev)) {
+		r = amdgpu_discovery_set_vpe_ip_blocks(adev);
+		if (r)
+			return r;
 
-	r = amdgpu_discovery_set_umsch_mm_ip_blocks(adev);
-	if (r)
-		return r;
+		r = amdgpu_discovery_set_umsch_mm_ip_blocks(adev);
+		if (r)
+			return r;
 
-	r = amdgpu_discovery_set_isp_ip_blocks(adev);
-	if (r)
-		return r;
+		r = amdgpu_discovery_set_isp_ip_blocks(adev);
+		if (r)
+			return r;
+	}
 
 	r = amdgpu_discovery_set_ualink_ip_blocks(adev);
 	if (r)
-- 
2.34.1

