Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DDC7606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LTThpbhy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E4E710F17E;
	Mon,  7 Dec 2026 10:22:05 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012046.outbound.protection.outlook.com [40.107.209.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9617E10E452
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:21:58 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RyLQx1uzvuIzM+pxexuqhu3COIldQg1NW8WhVCiX51v1CfXuKWs8vn4UXUJMQaRj+YB+qG3CmoUJV24CRmxrQYnW8s2MIYz6lwtidUf5j6YviWzaFnidJcmDDV/AnRqVjeeb0rlERnxpgmC2JNidg6n0G2guHaRQJh17Ug3i6iAXPm/kONC5tDrQGZ40N2MWhw2GtyJakiv19w7QS8yb6RtfnhEUwch4D6PN4CsHArBAQQDtanOVK+4i6Ww04gGi0zfu9rsli7h1jmBKBR1Mkio7vhflXVwHMs8C3Nlq3ncrtIjK7q+KpF/VROPCBQCElvsiwObTpBpopAhyjZpxaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ug5o6KVPMKjZpCOfm0n2gXkv3DeXrCXDC0FfKe3L0gQ=;
 b=PTTx2pqULRqf3Rnyx/jv3VADECQkcEFpjXSVMxaR+kdfy2VuqEtM+5//GxCE/lSYsJ047UCYlpFVjWtiagw/utxZZutZ0uQd1s/O4uHHX9K7LQSnpe435QPPecfYUjqR3k138hf2UAIoYDl+1DLy8P9lIgba22n3RoeN0cjDKTug0xgqwSNG2w5o+SkXtsurpT4k+DtUHUzGg+S6pB4Zwehprl3njUUQjFX7R4alfNkrBfM8QkpHWUjFRQ1sJmZvM4WLhI6XrrBmn5Tj1WjnXEOeXFpkEnXQ6/UbzCRC8HRLqE24yYgYxS1GCM5wg9O0r5plaLbrkd7sXeqq+34bxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ug5o6KVPMKjZpCOfm0n2gXkv3DeXrCXDC0FfKe3L0gQ=;
 b=LTThpbhyGcaA7whcl7Fjdpjy0CRcvyEIk188l/3yszySUdR7NUdWOK+JYiwPGfYsGI8hNSMORuUKmRjDYUZ4XuKNMElmck+NAHdrW1m0z9T/jDfJ59c3iGTy7lNavjdxJB6IHSlQ3jzQBpnMUE9hNg2QpgdxhCovnhNgdeBH9e8=
Received: from DS7PR03CA0048.namprd03.prod.outlook.com (2603:10b6:5:3b5::23)
 by BL3PR12MB6475.namprd12.prod.outlook.com (2603:10b6:208:3bb::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:21:52 +0000
Received: from DS1PEPF0005344C.namprd04.prod.outlook.com
 (2603:10b6:5:3b5:cafe::80) by DS7PR03CA0048.outlook.office365.com
 (2603:10b6:5:3b5::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:21:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DS1PEPF0005344C.mail.protection.outlook.com (10.167.23.228) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:21:52 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:21:52 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:21:51 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:21:50 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 36/69] drm/amd/sriov: add a
 full_access_timeout_ms debugfs file
Date: Mon, 7 Dec 2026 18:21:50 +0800
Message-ID: <25f6014b965420a9274dd8cd7e6f33dfe5701bef.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS1PEPF0005344C:EE_|BL3PR12MB6475:EE_
X-MS-Office365-Filtering-Correlation-Id: f3d5939f-89ac-46f5-98fc-08df544be971
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|22082099003|18002099003|261102123227099003|10067099003|56012099006|261022075727099003|261026121527099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: /VqBB+mrW/TGhxWMlYaQOjvkDGzpa+4bWYEuBIkRLA/rrsIQ9HoC4NpYsYe/xlDrbkMw+t1+X2S5nImVaYanycTEC6NgyMkOo5Df79KGBcJAFwDE7lHCtDuMmDLAISozv0Ov7haZMb44vb6JjPyZxP3CPdKTQaG0MoD5k9l7ZqPtyCF+zDFeUndLVtI8xR4WGDhtM7cBvSZXTrL8khlked1qVZAsgG7TblFnLQyotDiIPJGLZVUI7558S7C2pUb3OG9zHY4RFGL+HydvdIdeLwvBasJP6jUpKr5dFdT26B/Z+A9lnVNyc8dwhEimdfXa5SmjUK3LFB8lVdix4oKbWldMOKqhfkEs37JXWdqCeqg7mPbxvqQM5NSfDYeRwRsJdlmoqOIsjOZVMMFOV74hSz6Aetisq5Ma94ryQ4pu3NO3sfabQfMW9wsCLzWwle7KYUhYITl4LeRS/LVzVgA+vjtY/R6SPFBuEucvZZOru0N2i1dtnppDxrbOx9kreNxkmM2N3cjE09yxI+z2EjMhw6YHdag+kqQxRlSqRpNDGwnY+QfIpP8RyK6iGda8/DTTjILmA0FvB7HnGPaL/OrBbhg0KZOvNM6mQojrJcJ9qBFyu85qyeFk9vm05CoqB21z0egFxCiAhS5eoKEzKrhMFtoIfdPnTVMNIxME8vm9FXpNMpxNuIACH8y5qBD0OxtTszTdbq+v640WV9zH0+dVrw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261022075727099003)(261026121527099003)(261021121427099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: +UnpxHryJINGheR7dSgobpu2pKdkJCTfXGs+m9W/xFTp+hJGDoaGbIy9qXYIevw4TAG5706NKN2IBe+dz++m5TIMBOne/hg9iSA6eyMSHQ2uU9LkwaAKWmBATseumomJl/mPl/5WByAxwA892QhLx606Yg7dNtv2kt9CyVBYFzuc2zDxBz4ZF+QjWuKnlu34iduPlIE4QQiXke9WJMIYI0I1H94tLO4yEUEMBavj5Ulsz7T0LiPiOKLMKXqvPn1SiAryVdngzUMj/uKwfu/hL+p2ZLEOmrxrKx3t++xAU2F+8HmUvNnQcL9uvVqEeHn8T1oB8DAghDhE17cpIce/ki128tqaGsqYYALirbNesvG9GCqzbyLVHbO1xsTbntzsxF5zX3DWCS494Ge0qniH8UGs2Nvm8W016nFt+g2e9CcDnKoAVJ8Uh5aPIXHkHa5W
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:21:52.4912 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f3d5939f-89ac-46f5-98fc-08df544be971
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS1PEPF0005344C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6475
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

The write is how long one VF may hold the exclusive window, in
milliseconds. 0 keeps the scheduler default. Values above 500000
are rejected.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov.h             |  2 ++
 drivers/gpu/drm/amd/sriov/sriov_debugfs.c     | 19 +++++++++++++++++++
 drivers/gpu/drm/amd/sriov/sriov_sched_event.c |  2 ++
 3 files changed, 23 insertions(+)

diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index 3ecfe9f41b14..91f8d60f78de 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -122,6 +122,7 @@ struct sriov_psp_funcs {
 
 #define SRIOV_VF_FB_ALIGNMENT		SZ_256M
 #define SRIOV_PF_FB_SIZE_DEFAULT	SZ_512M
+#define SRIOV_FULL_ACCESS_TIMEOUT_MS_MAX	500000
 
 #define SRIOV_FLAG_DISABLE_SELF_SWITCH		BIT_ULL(5)
 #define SRIOV_FLAG_SMU_NO_SUPPORT_PP_ONE_VF	BIT_ULL(12)
@@ -156,6 +157,7 @@ struct amdgpu_sriov {
 	bool disable_access_protection;
 	bool disable_psp_vf_gate;
 	unsigned int force_switch_vf_idx;
+	u32 full_access_timeout_ms;
 	bool pci_vfs_enabled;
 	bool sw_init;
 	bool hw_init;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
index 0d519bc254c1..ccad2b824d7b 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
@@ -159,6 +159,23 @@ static int sriov_cmd_timeout_set(void *data, u64 val)
 DEFINE_DEBUGFS_ATTRIBUTE(sriov_cmd_timeout_fops, NULL,
 			 sriov_cmd_timeout_set, "%llu\n");
 
+static int sriov_full_access_timeout_ms_set(void *data, u64 val)
+{
+	struct amdgpu_device *adev = data;
+
+	if (!adev->sriov)
+		return -ENODEV;
+	if (val > SRIOV_FULL_ACCESS_TIMEOUT_MS_MAX)
+		return -EINVAL;
+
+	adev->sriov->full_access_timeout_ms = val;
+	dev_info(adev->dev, "SR-IOV full_access_timeout_ms %llu\n", val);
+	return 0;
+}
+
+DEFINE_DEBUGFS_ATTRIBUTE(sriov_full_access_timeout_ms_fops, NULL,
+			 sriov_full_access_timeout_ms_set, "%llu\n");
+
 void sriov_host_debugfs_init(struct amdgpu_device *adev)
 {
 	struct dentry *root;
@@ -181,4 +198,6 @@ void sriov_host_debugfs_init(struct amdgpu_device *adev)
 			    &sriov_force_switch_vf_idx_fops);
 	debugfs_create_file("cmd_timeout", 0200, pf, adev,
 			    &sriov_cmd_timeout_fops);
+	debugfs_create_file("full_access_timeout_ms", 0200, pf, adev,
+			    &sriov_full_access_timeout_ms_fops);
 }
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_event.c b/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
index 472992ad0a23..edd4bb2cb3cf 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
@@ -52,6 +52,8 @@ sriov_sched_full_access_timeout_ms(struct amdgpu_device *adev)
 {
 	struct sriov_sched *sched = &adev->sriov->sched;
 
+	if (adev->sriov->full_access_timeout_ms)
+		return adev->sriov->full_access_timeout_ms;
 	if (sched->num_vf_per_gfx_sched == 1)
 		return SRIOV_SCHED_EXCLUSIVE_TIMEOUT_MS_1VF;
 	return SRIOV_SCHED_EXCLUSIVE_TIMEOUT_MS_COMMON;
-- 
2.34.1

