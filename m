Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC417606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=oS19qK5+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7CCAF10F16F;
	Mon,  7 Dec 2026 10:20:19 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011008.outbound.protection.outlook.com [52.101.57.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 20B5910F16F
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:20:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PL9k9AyelhZoao0ue4qswYBy4vW3bMieYXruvpnwpl98GH5I4w2s+I5YqMkuqLz4D2brVZqKDLtvxESQ4WB1oSRGVNOrnDm2Td5b36f6g7jcdXsxtP5VsQ1MmurDeUrHFo7+yJY3stl6nNQDRDg8G4qVgS3iitrqhf7PWWUn21Pt5/GQJmkyk4qPIp/+4OXYlcf2QaBlQGivd6x8cE6e/AVTWkdEgWVkyFlBes+6l3fl19bqPiTDO1+RKanjxCqAqQG+OI7CZ2FBIvaL6q1i2seRmMWRalNd5QHIcuZ7fCyf6e/3zNntV7QFvKup124qw8lpRhhz52v/FX/3EKFg/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AkY+MrNQDiroz0SZsXui99C0nb95z8UinCQiEB5K/ik=;
 b=RxZMXsz8h5auwU/NhYilVRbY6ocjtiAvwNCPq57aUtVSlzUk3Usc/p0mpP0NJYQ1PPIHUXvRO+pB8Bv56wcYM7B5mQn6v7yydlotSJx7RhpquaChqjXL8LJY2cu/O7BBKBrMIA5vb2UAyQ7VNZXAIZe30ynT3cjL6OttBMl98E3WBjEkltZCb4xxYSlby7iEjL/U4LbG+JFhzlf2bfaE/tFotkxqYGK8z55UYJiBdV+M9zY18eApAR5sXv5wfq0q2xMhLA2cu/1C1fj/UGBbqUy1B8iPKR9SdwQTGzmbel4zQ/mVT5Q4IfZf3sGw5DRpWolVsytv+zUMH8ceQEY7HA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AkY+MrNQDiroz0SZsXui99C0nb95z8UinCQiEB5K/ik=;
 b=oS19qK5+bnDeCkbqY3YKNJ7A2If6JrDyz9Nl5yWwkRrJ/Tm9xZ36GO/v6bTzkJwSoXBB8yyps36y+e09+qmoNdKUt/7A1NR1zGaRrkOFWioVjs3WRDioSHBrmoviqKrbA5lSWmiiiVG6NpJPbDG91FwSz+GvCpPvogjbEGC/69M=
Received: from DM6P244CA0011.NAMP244.PROD.OUTLOOK.COM (2603:10b6:5:174::12) by
 IA4PR12MB429550.namprd12.prod.outlook.com (2603:10b6:207:128::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:20:08 +0000
Received: from DS1PEPF0005344D.namprd04.prod.outlook.com
 (2603:10b6:5:174:cafe::6) by DM6P244CA0011.outlook.office365.com
 (2603:10b6:5:174::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Mon, 7
 Dec 2026 10:20:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DS1PEPF0005344D.mail.protection.outlook.com (10.167.23.229) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:20:08 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:20:05 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:20:05 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:20:04 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 25/69] drm/amd/sriov: print world-switch
 failures with classified errors
Date: Mon, 7 Dec 2026 18:20:03 +0800
Message-ID: <c7b18469a79251c2ff7920f42da1c13c4473719f.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS1PEPF0005344D:EE_|IA4PR12MB429550:EE_
X-MS-Office365-Filtering-Correlation-Id: ebcbb534-7b04-47db-2f52-08df544bab7c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|23010399003|1800799024|36860700016|11063799006|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: u4rfCSNjMhBaf92xpnuYNu+iHg5RQgRdXN6Lc4BwvgCxOyknRn2nx/wqLp0A5SPaYpoaM3soYRU7DGlF9u9QNXLU1mpfCdMTRw1vGHXJumEbHgwNVIuZeatQSrH1evOKRP5eKKgXViRgaU2cb6uidmauH3h8qonVeKjQ7Usg5Kes3f855Lca/2ZNDyawmJ4T8bYcDFskC9pN0jkm+QxxaXzQUFdTg8VTtRKc9DLpy6H74AWoC25OANwEYaWFoHg+K5Jovjaf/gEE5Y4w7UjMvUzA4FMeIkT+SZN50Un/JBQVZZeJUOr7bmq++sz/5WYvHDjKi0cUi69kvIAJOydxF2YVhg6nBzXc0vcrHChFC067tZtH+7L+SDIBlpEGsmEGmUSrI+KIL/cKuPBl2YxggaRY0VqeDEzpz3iUKufUVFuLXXPjCdWLohOi85xv5W5hA6TKrCR9eyDbxm29WnxQoMEEZLagWb0+Fb2Z6vyd76aSHbbS2VoCBdB/7/XxmoDYKHEAR9b1csvIFAQ/U4GIvjYS+ulUHt8vgH7glJjtvkyvnjl0AzWFuNnh3knfSCbsC34FSqtvbb60AzUwJb8IozWZUknAARAZvQDkSotTpQSLOBcI/EuiygqYXbJ7Z0FOLjRGvo/U9j/f3cEUdNIjGUTvYdnabmHVE2jfUpmtoXfPIXFtinXOdWoqap8fy8Vs8Y+gxN0RmYSTCjid+Vdxww==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(23010399003)(1800799024)(36860700016)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: adZ1zyWsjiRNw/48GPXwy9g0MFy6OKQN7kbpP/nM75i/g+7Fzc96PTl5GPfrLGJltlkt+qiG6E6Hcj8prmbMTmX4IGIpujfuWeI9tXrBsi5NmZZ8U4IY3lJhvp3YzcFFqNhR+5jf4F05+94jwUNOKTpecaPRpaLZubypuYgTaX2X7LA851zH3r6GWRRkxLLApKOTkETG2TKkknrMlWdfqS9f/8l2s1JDaPI3CXi5DmS9Q8MDqEpR4rlki8w1NXkJKSF4q+Vy86qznHA5vDktOTvntTlzdZvVL81lLVtmhBjaiUuU9VlqhKdaDcwfOAwIXv12+7WXbNpI1VSP0vlnr5NJ+N8VR/HkHHgAHQ8bCxncuLWE/3VOc/JnJhCPQ2yuZPMgM5Ky9jmO837EbNmt9yY2jXcnkq6PVXCzWcMj/znJdDc5kxUXdYfO8J3On6DC
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:20:08.5583 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ebcbb534-7b04-47db-2f52-08df544bab7c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS1PEPF0005344D.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB429550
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

Print a dev_err at each world-switch failure with a classified error.
The GPUIOV command site reports GFX or MM and the command name. SAVE,
INIT, LOAD, and VF shutdown report their own operation.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov_hwsm.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/sriov/sriov_hwsm.c b/drivers/gpu/drm/amd/sriov/sriov_hwsm.c
index 75856006d947..5644e9fd5a05 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_hwsm.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_hwsm.c
@@ -36,12 +36,19 @@ static int sriov_ws_hw_sched_cmd(struct amdgpu_device *adev,
 				 unsigned int vf_idx, u32 cmd)
 {
 	int r;
+	bool gfx;
 
 	r = sriov_gpuiov_cmd_vf(adev, BIT(hw_sched_id), vf_idx, cmd);
 	dev_dbg(adev->dev, "SR-IOV WS hw_sched=%u %s vf=%u ret=%d\n",
 		hw_sched_id, sriov_gpuiov_cmd_name(cmd), vf_idx, r);
-	if (r)
+	if (r) {
+		gfx = sriov_is_hw_sched_type_gfx(adev, hw_sched_id);
+		dev_err(adev->dev,
+			"SR-IOV WS: %s %s failed. hw_sched=%u vf=%u ret=%d\n",
+			gfx ? "GFX" : "MM", sriov_gpuiov_cmd_name(cmd),
+			hw_sched_id, vf_idx, r);
 		return r;
+	}
 
 	*sriov_gpuiov_vf_gpu_state(gpuiov, vf_idx, hw_sched_id) = cmd;
 	hwsm->cur_gpu_state = cmd;
-- 
2.34.1

