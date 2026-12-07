Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC8AC606A324
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 16:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=J6nu0Ovv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F07F610F455;
	Mon,  7 Dec 2026 16:09:19 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012001.outbound.protection.outlook.com
 [40.93.195.1])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 32D5E10F449
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 16:09:12 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yPVmJc5RU6Emh6EXhtoGGFrtTQRvjLipK6jCsey/lykConEi8/24WfMCbWU5o31M+W3DHspXTolc/0CO7a0lzMvJHd3v5/JKfSUE6SMMmjPr2uoJVJet/OrMJxcrHbVoDzgDPE1sjalPB5jJRCpDci44i1zwcsQGbD9bkA925S327JrXnNDamHsUmnoI02DDHKGOpOT+EVxP+R3zKfqIecIrlwc+Rp2y0lurqVOax6ZAfPe+VZM41ZY/I+6acYWvBTMekX250c5C94pKw++TcMS4/o5Xav6lsZ7SrvJpWGY/huyJgn9fsfAYI6iwE70PjleY8qCGmyxeihf+ynm6xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=omWh8XRrmXlT5rtPrztx25UQn1MEWfAM1KYSX1fohJs=;
 b=hK8niAkBFobNoCm3eD44cRMYC6nTCAjYMPXyTtCI3cw3QmHElTsLPiWTPOw43ePKq3upqse5KLqd2wxCbDt7MaEXYWotN4cJPUFFkXlC5fQfwM2qlc7TXF3Dvsvw4wPegnDwzcmn+Dp0IeuIl+QsCideC6We7hfE6n7JdXRbcvG7lF8zRJf7yGJwNB5+5PZznY2ru0+vI171PFl/hxoom6lSVz6oaib0k0wA7EaINSeVmzzB7HbdKvzO3v7GIWGJvOkxjtEhnqKzKsKeW0c3cxNw2FZOx47Bs9OcgPauaK/RVIEUhrtlgvvTqh3wVpXh2QVR+Xg9Zfu4SE3SM1JijA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=omWh8XRrmXlT5rtPrztx25UQn1MEWfAM1KYSX1fohJs=;
 b=J6nu0OvvYR7JIWtDz6vNkY8f3wN9vPshVo3ame1qefCk5yID/6VCZidcc6ESOhV2dk7Kcc7tdqVd5HICbQE5I4d+r3v52yRRvStsZcEl3xmgBppdCK0CkoH4DqbIeI2L4KtxFteHnsa2tY0gnbTnuBAnCrh53Gk3NhTRZMS6afY=
Received: from CYZPR12CA0009.namprd12.prod.outlook.com (2603:10b6:930:8b::24)
 by SJ1PR12MB6052.namprd12.prod.outlook.com (2603:10b6:a03:489::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 16:09:05 +0000
Received: from CH7PEPF0000001A.namprd21.prod.outlook.com
 (2603:10b6:930:8b:cafe::43) by CYZPR12CA0009.outlook.office365.com
 (2603:10b6:930:8b::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 16:09:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF0000001A.mail.protection.outlook.com (10.167.244.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Mon, 7 Dec 2026 16:09:05 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:08:59 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:08:59 -0600
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 10:08:58 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <philip.yang@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH v2 3/4] drm/amdkfd: allocate the CWSR buffer in CPU visible
 VRAM
Date: Mon, 7 Dec 2026 11:08:51 -0500
Message-ID: <20261207160852.4074298-4-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207160852.4074298-1-James.Zhu@amd.com>
References: <20261201141500.3346608-1-James.Zhu@amd.com>
 <20261207160852.4074298-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF0000001A:EE_|SJ1PR12MB6052:EE_
X-MS-Office365-Filtering-Correlation-Id: c5f7ecab-d744-4897-34d9-08df547c6aa4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|82310400026|36860700016|23010399003|4143699003|11063799006|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: nO/ahOTAChuypLmshRU27d3rKJR2ZyX15pGgryhM7DlHVxQ8BoAox3VPIaG+zflDYxZr78F1ESxuzwgYZ8aZ8SXk1GsFbx7EhrEFsy/J8Xz8D088Z2onhRCslNRcFbWGgsy53q3W+W0a2TdRQ1G6MMdsC5zniD8+xDvaveQ+vOAfXVjVuWqufTR193dexdL0QMWKRcz6tfGNFQ5jYd5qVJs+DcEPLxUY+5DhMEu5bCq8VQVs9bp/SLgVpYbULPc2pa4skbz3u43o97gZOWUeZddPFdqXPQlOTsCP6Oymv3eIkdCkSmen2fA4iXaz15XOWk2BhRByh8vgIuOeIodHdenAZcBUOyyOoLv6pMaCKe2a6iCNNC1zwpH+18cwJ02YTHmYP0hOnpgOa6CIhllPl59eemIesUo54/R8HC6T6sXN8qAZn7CgBIHavuRqCgu7fqhYuaMGqfFYoxMWyhC+AzLCwCYLguwI4PKcWqdr3i2u6Bk5bGsNam0as5Iol9joLgcDUjHxLcqsX19bgBRZWzx5QP4xDcJYTr3DMWseNv1lbSiKgJezIKigPjTIf4N8Dux0gvHH2lCN3no7qXqfkON8aIpFrxC5Xned95ADdc2B09y9a58yLg5qmXhD1/9G1CiC5D0qcRv1H5ewqU1POuSkTXDpN8+QNp8QO7arUG+VwsreC2ojLQJ+/xOgLf3I16k4Gy+VW3vW92Yw1Kkrqg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(82310400026)(36860700016)(23010399003)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 8zrAb930/kTStpLik2LiDV//rV4oG+2836jB/ssEFifh+1BSdnH15KSGUkFjeqWY8bNq9Jg8hPyvQCCy+PCatpExrGFaFwunLbUhKGm5SjJjC5+qZjDypS4CpQKamxwL0GpCqWkvN2UaiP8dr4eq3f52obd93bpvA6JinDjs2r/nxkQ+kDfC2ACz634qa2NbRLNg23P8RmcwGHLjbuINA1tw/uhSEC6F3eEAxBOaedczrniXuzZklj61p0XJaT+EcxMsfEPmJYqYMjYmXSUWkTpCYT2bJTHoaQX/oF2ICV5RkS1YUBbI7/lkMpY3KSvh5wIiHzrob5xAY57QikX5CqMGqVYIVQzNslDD2+uehoeGN065PHtabYICnH7bPoD8SZTiivkO3VvZtNtaCBXq/ryxupy3vV/dIW9aT3DWlNFidgAKQ01/t0UMH7Xd0ZgU
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:09:05.1169 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c5f7ecab-d744-4897-34d9-08df547c6aa4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF0000001A.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6052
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

kfd_process_device_init_cwsr_dgpu() allocates the CWSR TBA/TMA buffer in
VRAM without KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC. When not all of VRAM is CPU
visible the buffer is placed outside of the visible part and the GPU
mapping is set up for that location. amdgpu_bo_pin(), called to map the
buffer into the kernel, then moves it into visible VRAM, and the process
has to be evicted and restored to fix up the GPU mapping.

The kernel always writes this buffer, so ask for CPU visible VRAM from
the start.

v2: new patch (sashiko-bot)

Fixes: fe5966d4fdcb ("drm/amdkfd: move TBA/TMA from system to device memory")
Signed-off-by: James Zhu <James.Zhu@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index e52a98248029..2c04b54df4c9 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1675,6 +1675,13 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
 		ret = kfd_process_device_runtime_get(pdd);
 		if (ret)
 			return ret;
+
+		/*
+		 * The kernel writes this buffer. Ask for CPU visible VRAM, or
+		 * pinning it for the kernel mapping moves it after the GPU
+		 * mapping was set up.
+		 */
+		flags |= KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC;
 	}
 
 	/* Allocate CWSR TBA/TMA buffers */
-- 
2.56.1

