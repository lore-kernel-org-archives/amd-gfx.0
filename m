Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC19606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VV0J4c4/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6C1ED10F2F8;
	Thu, 31 Dec 2026 07:25:11 +0000 (UTC)
Received: from DM5PR21CU001.outbound.protection.outlook.com
 (mail-centralusazon11011010.outbound.protection.outlook.com [52.101.62.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6722610F2F8
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:25:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KXwjjN+MixaMpgBl+ZaCN7ed5k6t2F+FGFdJIBnabuaI6qvKOf6MyfxcA5q4RWhHiSBmAUVa5LKsGgxnUUZhZwpu6leLRafGvVW7LfnI4VUlldt5NX3aXUIY4ARiveh6fszfZSKaDTJ4MbStgKX3SCPidw4A58uWPvxNTrVuZhmCMH7TEe90OKMbovuIJ8TG2x+bfpiEjpqiCuUgwFbjrx2yG2UBouVfwClxLJ+uzQyKVhFWu7oEmi32vOvngR5ufVMaciQyl/vfMos5L2an4yJdBogJTbdzlypmzWY5gA99jPEnF/HvSLiay97b65YL4Rfsv9CF1fyzaxnA0njloA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J29MnqJKPrtBXOxTJdpB4XP/U7o2h5hfqclRQhwghZQ=;
 b=IcOhUB6DIj+nmObfOtEXjjKEf+JTDP889h9fPSahd+fYzzPpVmVC4RnQGS+24qkq0mv5ym8YycCLxDscHOaCcYTXbq2yVrrmZ+Vap05hIyHqwAeId3fVy1HGViMrX4gp8Jzb7TKF3koGG0N/NPYStWc7AbDsg1D9si+9+KpPBLJdXPjzCI1O+hBvmGd8Ro+BGDDVrk4BEsqFsYmE0GWDJawUMmIFcsV3HdmXfDaCgSiHzDypU8gjbQz8iAKc8+zNSpabUN9JjNP1PSm7+F0W+EOZ4uFDHGPcLSmo8sBXroVQyMrzlFXa7LrfHlpWkrM2weE+X8FrPc/sYjtA1GglUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J29MnqJKPrtBXOxTJdpB4XP/U7o2h5hfqclRQhwghZQ=;
 b=VV0J4c4/Tshh0oRX5ggnoQUFEZg8gXYMesShVTpgl9e/ieyi0fES7hpylTKCu9TX8viwEf5brKPtK8l5mp/+7TAt8krluxhYtSOaSuWnXMyQug7K27ciZGVdwa7RsHypsW7HaPGsGRtASEMU5ZPb8TZphb/gstj7CBPEzHbHwKc=
Received: from CH0PR04CA0051.namprd04.prod.outlook.com (2603:10b6:610:77::26)
 by DS0PR12MB7994.namprd12.prod.outlook.com (2603:10b6:8:149::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 07:24:56 +0000
Received: from DSM2EPF0000000C.namprd02.prod.outlook.com
 (2603:10b6:610:77:cafe::a7) by CH0PR04CA0051.outlook.office365.com
 (2603:10b6:610:77::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:24:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DSM2EPF0000000C.mail.protection.outlook.com (10.167.23.6) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:24:56 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:24:55 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 30 Dec
 2026 23:24:55 -0800
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 31 Dec 2026 01:24:54 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Felix Kuehling <felix.kuehling@amd.com>, Jonathan Kim
 <jonathan.kim@amd.com>, Jesse Zhang <Jesse.Zhang@amd.com>
Subject: [PATCH 1/2] drm/amdkfd: Use common PCIe link capabilities for
 topology bandwidth
Date: Thu, 31 Dec 2026 15:24:38 +0800
Message-ID: <20261231072448.1673102-1-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000C:EE_|DS0PR12MB7994:EE_
X-MS-Office365-Filtering-Correlation-Id: 22edf367-7d23-417b-c63b-08df670f2b7d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|261223233116899003|82310400026|18002099003|10067099003|261022075727099003|261022105027099003|261021123027099003|261026140227099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: WWS7lLrtjhuliFMC/rwwpfJ4HqR2WRunxzcYT6q0VwzajDt/qYAioZeV5gIc/bCF5NaD5axuIm1cropHaIfuGbYa5JeN131EaNPc8sborCfo+Nj638M5XnlNNEhLw+OMMI5PeJnlnCSwNQs49bSE5h6KxDArrgA/y+zSNL0HchMGp7BZh3RThxHw2btmn0foIJZoGHBCp3CZbUDSbEgzmjRG1fnD2Fms8gpUwcdWQw4X5wAMDPllhDzzCt9UxQZbbLHYfr2hELLa8lArBGRxvFe5la3dX2LNSqXOkxq6r8jVykf8UilDvUmChP5CdgkfcHLGtwd6DFZOgC2UkC4RUe57IrIhasqA8oeieoIgJE/8Q+8dyGHdPvG5jPdfG3YlXv4bGZY75jmfnPZO/gjda7RHxmP9wS9ozGjYRCZpgP0iLX8SFgOL/AA0j+qD5f571sDLtW1guZHRCKljMzQJilKuJzjWk4x6voKhU8XRAvoYgLnIKCsX3qlfzwWKWDwCzFkHEpTKuF1Jogq85or09F8/h1KPoK8iAVjwXG48TaWA639YkAdASfL5aVCu1biO1UdI/EhH2gh/MDOzYqGs4L2jSjQVFkRe/mTpG8Nyo9jv0P4UAHNrJL9bsje/Vj2j5PdBQ/OgirCmkp5p5UIJuyIOLUXym10YKjWOe2dx8s1hlT8IwEaT5OmavHVb6++RZGdgeWosMgCxPIImhr6IyQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(261223233116899003)(82310400026)(18002099003)(10067099003)(261022075727099003)(261022105027099003)(261021123027099003)(261026140227099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: cWMBxMZAa2wnfpX/5Lj2PbWYJ6v6ZtftMihzLdmyKZmB6tZMYreRvmLx6SQjvVNRUkgCla9cz95BffrsTVgsVvY4l0LjtXuqpZgCX4DHiLnF17eG5JRN/hGIa+prDesHqsNUQ+f23U5U2LECPVa32x+g67zGJfxskKkXY9CmTR07Xb1h3emcfz81Sw8vb7LIw3cCxp+wfcchdG0PTOBDBnAqGChkRmVdujsmHOaMRK0o/WB5pbi+javuUF0Nfj3CkxHxMnb8dr+KmkMhKuRKfbaaFq4ZdagaL9vWQ0qWwYgQzrSWnwJUETF6dC+PqKJls4A8w79yhM8FQv0UW6XKIWT+Lpudl8+BQDsyh61izkKNI9B2+hdq6IBJCLmwVpG4jnLW6ePXRTmYele6JCx6R5IIUTugfLyIBpGiF9Ku8ZKK2XldLhppQwH+dZ5g9r+U
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:24:56.0937 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 22edf367-7d23-417b-c63b-08df670f2b7d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DSM2EPF0000000C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7994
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KFD selects the minimum width from both ASIC and platform bits, but
decodes only platform bits. For the maximum, it considers only platform
speed bits and selects the highest platform width bit whenever one is
present.

Select the lowest or highest common capability for both speed and width.
Use the platform capabilities when the mask supplies no ASIC bits.
Return zero when there is no usable capability.

On a Gen4 x16 Navi31 behind a Gen5 root port, this changes the reported
minimum from 0 to 312 MB/s and the maximum from 64000 to 32000 MB/s.

Fixes: 933048103837 ("drm/amdkfd: report pcie bandwidth to the kfd")
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c | 25 +++++++++++++++-------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c
index 1c7caa067843..01eda8d4596c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c
@@ -660,16 +660,25 @@ int amdgpu_amdkfd_get_dmabuf_info(struct amdgpu_device *adev, int dma_buf_fd,
 	return r;
 }
 
+/* Speed and width masks encode ASIC caps below the platform caps. */
+static u32 amdgpu_amdkfd_pcie_link_cap(u32 caps, bool is_min)
+{
+	u32 supported = upper_16_bits(caps);
+
+	/* The default root-bus width mask and module overrides may omit ASIC bits. */
+	if (lower_16_bits(caps))
+		supported &= lower_16_bits(caps);
+	if (!supported)
+		return 0;
+
+	/* The bandwidth tables use the platform encoding. */
+	return BIT(16 + (is_min ? __ffs(supported) : __fls(supported)));
+}
+
 int amdgpu_amdkfd_get_pcie_bandwidth_mbytes(struct amdgpu_device *adev, bool is_min)
 {
-	int num_lanes_shift = (is_min ? ffs(adev->pm.pcie_mlw_mask) :
-							fls(adev->pm.pcie_mlw_mask)) - 1;
-	int gen_speed_shift = (is_min ? ffs(adev->pm.pcie_gen_mask &
-						CAIL_PCIE_LINK_SPEED_SUPPORT_MASK) :
-					fls(adev->pm.pcie_gen_mask &
-						CAIL_PCIE_LINK_SPEED_SUPPORT_MASK)) - 1;
-	uint32_t num_lanes_mask = 1 << num_lanes_shift;
-	uint32_t gen_speed_mask = 1 << gen_speed_shift;
+	u32 num_lanes_mask = amdgpu_amdkfd_pcie_link_cap(adev->pm.pcie_mlw_mask, is_min);
+	u32 gen_speed_mask = amdgpu_amdkfd_pcie_link_cap(adev->pm.pcie_gen_mask, is_min);
 	int num_lanes_factor = 0, gen_speed_mbits_factor = 0;
 
 	switch (num_lanes_mask) {
-- 
2.50.1

