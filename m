Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2211606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2m9XpLb9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C76310F148;
	Mon,  7 Dec 2026 10:16:53 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010008.outbound.protection.outlook.com [52.101.61.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C0B788735
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:16:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m2h7q6uTnrvgoo7Hf3fjExA1WRJFGqPhrIoEzxknREFSj464mwLyaSk3LSPgxCl/TTX/hzg4qhUeEto+B4qZhbn8eEH/P65uOYLjLH+uauE0p2cExvaJE3FagAkZQ9lHCDW+Dd50jHMnA+mPr3fOHZ3VrIDjMJQ5I4ZHFSGzScBRbHjNSsY33b8W1qO7plgMPxsQUL6KGFV6Te+Ba4oesXONXl8vYjJ1Mm5S0CKhhAEVjVYr7k8p+A0aAXAxGX0RCVpEE0TxnQhX0brKvN9N1mLXR3duGAsw4hp9QtkCKZ88tyr0aYIv77nx6Ja3ZD3H0JUoMruM70EW2ClQb143tA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dQjGfRMCU43ThqbBVFK4PZ+HlWp8LE3t4A++/DpQe6Q=;
 b=ZDbkMrWG8WkXzKY3a52A0K5IhDrlvvZqy85i4eTzKxo1lxYOI+rgMYb+cJVRB6zVFU56DHPMVPHbzaESFfzJS7/Z3asDmUTYbRO9JKFZn9erIU4/gjasPglwVsxEu/YLcwLcTx9xKTaw0BQKZrwVE5eB3u3gN7acL4YyOx3i42qK2EP0zZ4FlKN79nyaGa4CPtbNYAmPWAQyHhfKMhAAkCrt69j5hGWFZpxHM/VRrA83A67eXxkR4ZjzG/zDsXxshOq6E/pnJUnmiWHOKE/dIf7whWSPmxcsOz94RPIksgM+FRYDPNABZNs4BoZkf7saa2IABpdVfzwUfsf6DMQJqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dQjGfRMCU43ThqbBVFK4PZ+HlWp8LE3t4A++/DpQe6Q=;
 b=2m9XpLb99QWv/5YtTDabsq0KlYoyKxMelf+Uvxr3jHzYM9vkcnA1Ud8YZFpQypCcec9Y4sUd7Z+h/JujeM6Pf0tKl6knuNZ+aV9b9r7V7SqHuRMQdcWwV1kev+pK7XkKB66B6qSzBx+AYZD9IVEL25R+q0UFvSHFqvSoLX6cTSI=
Received: from SJ0PR03CA0211.namprd03.prod.outlook.com (2603:10b6:a03:39f::6)
 by PH8PR12MB7159.namprd12.prod.outlook.com (2603:10b6:510:229::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:16:40 +0000
Received: from PH5PEPF0000002E.namprd04.prod.outlook.com
 (2603:10b6:a03:39f:cafe::67) by SJ0PR03CA0211.outlook.office365.com
 (2603:10b6:a03:39f::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:16:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 PH5PEPF0000002E.mail.protection.outlook.com (10.167.243.8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:16:40 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:16:39 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:16:38 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:16:38 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 06/69] drm/amd/sriov: negotiate GPU critical
 region V2
Date: Mon, 7 Dec 2026 18:16:32 +0800
Message-ID: <33d5e7c71067b24d14901974f495836a7ec54d9b.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF0000002E:EE_|PH8PR12MB7159:EE_
X-MS-Office365-Filtering-Correlation-Id: 24a88969-7533-4248-c72b-08df544b2f41
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|22082099003|18002099003|10067099003|56012099006|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261021135927099003|261021133027099003|261021130227099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261026130827099003|261026135527099003|261028144727099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: z6lSKvdqjtoFgpToz9SfIZneohcUzJvNF8Fbs+uVBHAIZBMXeqF67paMII/ql/jDi58R6CEPLksYEYETuk7OfMpY2ttSFgBFUsaCuh+EmCS1y+baS//U6PcDi5okf7X6Vw5Gmhq2UAwElKqmoQTEj10wPA/1pH+GEEQIjcRVmDb5QmaeSumJdflY8xwaCmB7HhCB/LkAapPBkuoZBjd7O45VmsgoPFM7VXxG0GBU/xdyt3K9byG0xo7ikB7nguTW8aRUx0T1m1Zerrx2rIaUXR+azf7TQc2QpWYhmYkDDnzJlCyfY8U3Vn1dkL4nXKxauBCbffiPMZ6jDoRLVQbgr2mBCrwRSjzPguQQ+/ODA/V+ergMqprFCDz7hxgdrgRrPzywMYo5v2Lyz4rEOaLDmLcGPbQAOLxuudP+rFoby3JSz8PBSnFxj7zQirIofYwB1/zjCMM5GLkAwYLskc26MzxGsfWmRhjyO5xUeDZZnlwB1kLatKgoLZPKAMIHuPbrks9zQuhPNk8IVIyKMg4OSySeEp+qY1Vxt9zqBA4nCDYkjpgg2jM+2t8nWAoVJf0F0LLsdzJ6tIDQwQNpM61vZLnUk3pWDVAyhPbHVcS8u+6T37HgYdC/PGYXw1Jff9f1JbcFSdGOYhkDWGR1EPoS7H31KHvDgivvkGzjSvACwv5towLGA2pktPIdSp1tSW6Mky7Ll+wgw0S47sTPqhUrUg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261026130827099003)(261026135527099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: XZmb5AUkPObCXINN/4sTrgp4YftfFb3xqS9TmJyrh4Dir0RyKMQ5hAeGIzUEXKtkkaX1UUgjdREO4bsSpmszQoBUNa3Ht2J63bOrliYYyYR/g5SnDpquPE71z70KU0pNWPeudLAlrtqD52JscOyBKUALvqKz8AS6TNmKIw4NRNhPXcj/uDjkL4r+h+FRi3RgOpFuWGaGjdU23I2JiG2uoTv7O0z8tjfMI07REScj+BvMxundVNFKZatIwE2Qbng+8J6r2ngsqtU+PJ6GoaUVidEJLF4hdfeyZuko41/r8qKmm/oiOMTTQJU7aJbl6e5b7at8Co+4P5nliAbPoTXnrhzWKiv9FGHgrrEbb5eFb01HF6bN9F+NWV9P2H4wfbs8IUc2P0eIXUsoFkK0KhNT/34zOtjGZdBH8DcAhhVahlOWSojVnBrhOadx+RQvwYAr
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:16:40.1225 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 24a88969-7533-4248-c72b-08df544b2f41
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH5PEPF0000002E.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7159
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

Host still advertised V1-only and skipped layout above V1, so a V2 guest
never received an INDA header. Negotiate DW2 caps, pack a 5MB sequential
table pool at VF FB 0, and publish the header through READY and PF2VF.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov_mailbox.c     |  11 ++
 drivers/gpu/drm/amd/sriov/sriov_sched_event.c |  44 ++++-
 drivers/gpu/drm/amd/sriov/sriov_vfmgr.c       | 164 ++++++++++++++++--
 drivers/gpu/drm/amd/sriov/sriov_vfmgr.h       |  17 ++
 4 files changed, 216 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/amd/sriov/sriov_mailbox.c b/drivers/gpu/drm/amd/sriov/sriov_mailbox.c
index 612abe1f48a4..ea3e4bf2f5c1 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_mailbox.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_mailbox.c
@@ -500,10 +500,21 @@ int sriov_mailbox_send_ready_to_access(struct amdgpu_device *adev,
 int sriov_mailbox_send_init_data(struct amdgpu_device *adev,
 				 unsigned int vf_idx)
 {
+	struct sriov_vf_state *vf;
 	u32 msg[4] = { MB_RES_MSG_GPU_INIT_DATA_READY, GPU_CRIT_REGION_V1,
 		       0, 0 };
 	int r;
 
+	if (!adev->sriov || vf_idx >= adev->sriov->vfmgr.num_vfs)
+		return -EINVAL;
+
+	vf = &adev->sriov->vfs[vf_idx];
+	if (vf->vf_crit_region == GPU_CRIT_REGION_V2) {
+		msg[1] = GPU_CRIT_REGION_V2;
+		msg[2] = (u32)vf->vf_table_offsets[AMD_SRIOV_MSG_INITD_H_TABLE_ID];
+		msg[3] = vf->vf_table_sizes_kb[AMD_SRIOV_MSG_INITD_H_TABLE_ID];
+	}
+
 	r = sriov_mailbox_send_msg_valid(adev, vf_idx, msg,
 					 ARRAY_SIZE(msg), true);
 
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_event.c b/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
index 2c2522dfa93b..9890befcee82 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
@@ -38,6 +38,15 @@
 #define SRIOV_SCHED_EXCLUSIVE_TIMEOUT_MS_COMMON	1500
 #define SRIOV_SCHED_EVENT_QUEUE_SIZE		256
 
+static u32 sriov_guest_crit_caps_from_dw2(u32 dw2)
+{
+	if (dw2 > GPU_CRIT_REGION_V2)
+		dw2 = GPU_CRIT_REGION_V2;
+	if (!dw2)
+		return BIT(0);
+	return BIT(dw2) - 1;
+}
+
 static unsigned int
 sriov_sched_full_access_timeout_ms(struct amdgpu_device *adev)
 {
@@ -426,14 +435,30 @@ int sriov_sched_handle_req_gpu_init_data(struct amdgpu_device *adev,
 	struct sriov_sched *sched = &adev->sriov->sched;
 	struct sriov_sched_vf *vf = &sched->vfs[vf_idx];
 	struct sriov_vf_state *state = &adev->sriov->vfs[vf_idx];
+	u32 guest_caps;
 	int r;
 
 	vf->guest_gpu_init_flags = data[1];
 	state->guest_gpu_init_flags = data[1];
-	vf->guest_crit_region_caps = SRIOV_CRIT_CAP_BIT(GPU_CRIT_REGION_V1);
-	state->guest_crit_region_caps = vf->guest_crit_region_caps;
-	vf->guest_crit_region_version = GPU_CRIT_REGION_V1;
-	state->vf_crit_region = GPU_CRIT_REGION_V1;
+	guest_caps = sriov_guest_crit_caps_from_dw2(data[2]);
+	vf->guest_crit_region_caps = guest_caps;
+	state->guest_crit_region_caps = guest_caps;
+
+	if (SRIOV_CRIT_CAP_HAS(state->host_crit_region_caps, GPU_CRIT_REGION_V2) &&
+	    SRIOV_CRIT_CAP_HAS(guest_caps, GPU_CRIT_REGION_V2)) {
+		vf->guest_crit_region_version = GPU_CRIT_REGION_V2;
+		state->vf_crit_region = GPU_CRIT_REGION_V2;
+	} else if (SRIOV_CRIT_CAP_HAS(state->host_crit_region_caps,
+				      GPU_CRIT_REGION_V1) &&
+		   SRIOV_CRIT_CAP_HAS(guest_caps, GPU_CRIT_REGION_V1)) {
+		vf->guest_crit_region_version = GPU_CRIT_REGION_V1;
+		state->vf_crit_region = GPU_CRIT_REGION_V1;
+	} else {
+		dev_err(adev->dev,
+			"SR-IOV sched: VF%u crit region caps guest=0x%x host=0x%x unsupported\n",
+			vf_idx, guest_caps, state->host_crit_region_caps);
+		goto set_cond_avail;
+	}
 
 	r = sriov_vfmgr_set_vf_access(adev, vf_idx, SRIOV_VF_ACCESS_FB, true);
 	if (r)
@@ -490,6 +515,8 @@ sriov_sched_handle_req_gpu_init(struct amdgpu_device *adev,
 {
 	struct sriov_sched *sched = &adev->sriov->sched;
 	struct sriov_sched_vf *vf = &sched->vfs[vf_idx];
+	struct sriov_vf_state *state;
+	struct sriov_sched_event init_data_event;
 	int r;
 
 	if (vf->state == SRIOV_SCHED_VF_UNAVAILABLE ||
@@ -497,9 +524,14 @@ sriov_sched_handle_req_gpu_init(struct amdgpu_device *adev,
 		return -EINVAL;
 
 	if (!vf->init_data_ready) {
-		struct sriov_sched_event init_data_event = {
+		state = &adev->sriov->vfs[vf_idx];
+		init_data_event = (struct sriov_sched_event) {
 			.idx_vf = vf_idx,
-			.data = { 0, 0, GPU_CRIT_REGION_V1, 0 },
+			.data = {
+				0, 0,
+				sriov_host_max_crit_region(state->host_crit_region_caps),
+				0,
+			},
 		};
 
 		r = sriov_sched_handle_req_gpu_init_data(adev,
diff --git a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
index 67cee1f2bfd4..a7bd2384abb6 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
@@ -27,6 +27,7 @@
 #include <linux/overflow.h>
 #include <linux/pci.h>
 #include <linux/slab.h>
+#include <linux/string.h>
 
 #include "atomfirmware.h"
 #include "amdgpu.h"
@@ -312,10 +313,6 @@ static int sriov_vfmgr_init_message_layout(struct amdgpu_device *adev,
 		(u64)AMD_SRIOV_MSG_BAD_PAGE_OFFSET_KB_V1 << 10;
 	vf->vf_table_sizes_kb[AMD_SRIOV_MSG_BAD_PAGE_INFO_TABLE_ID] =
 		AMD_SRIOV_MSG_BAD_PAGE_SIZE_KB_V1;
-	vf->host_crit_region_caps = BIT(GPU_CRIT_REGION_V1 - 1);
-	vf->guest_crit_region_caps = 0;
-	vf->vf_crit_region = 0;
-	vf->guest_gpu_init_flags = 0;
 
 	if (!vf->vbios_size || !vf->ip_discovery_size)
 		return -ENOENT;
@@ -328,33 +325,152 @@ static int sriov_vfmgr_init_message_layout(struct amdgpu_device *adev,
 int sriov_vfmgr_init_crit_region_caps(struct amdgpu_device *adev,
 				      unsigned int vf_idx)
 {
+	const struct sriov_gfx_funcs *gfx = adev->sriov->gfx_funcs;
 	struct sriov_vf_state *vf;
 
 	if (vf_idx >= adev->sriov->vfmgr.num_vfs || vf_idx >= adev->num_vfs)
 		return -EINVAL;
 
+	if (!gfx || !gfx->host_crit_region_caps)
+		return -EOPNOTSUPP;
+
 	vf = &adev->sriov->vfs[vf_idx];
 	vf->vf_crit_region = 0;
+	vf->host_crit_region_caps = gfx->host_crit_region_caps(adev);
 
-	vf->host_crit_region_caps =
-		SRIOV_CRIT_CAP_BIT(GPU_CRIT_REGION_V1);
+	return 0;
+}
+
+static void sriov_vfmgr_init_v2_table_sizes(struct amdgpu_device *adev,
+					    struct sriov_vf_state *vf)
+{
+	vf->vf_table_sizes_kb[AMD_SRIOV_MSG_INITD_H_TABLE_ID] =
+		SRIOV_INIT_DATA_HEADER_SIZE_KB;
+	vf->vf_table_sizes_kb[AMD_SRIOV_MSG_VBIOS_IMG_TABLE_ID] =
+		sriov_vfmgr_vbios_slot_kb(adev);
+	vf->vf_table_sizes_kb[AMD_SRIOV_MSG_RAS_TELEMETRY_TABLE_ID] =
+		AMD_SRIOV_MSG_RAS_TELEMETRY_SIZE_KB_V1;
+	vf->vf_table_sizes_kb[AMD_SRIOV_MSG_IPD_TABLE_ID] =
+		SRIOV_VFMGR_IP_DISCOVERY_SIZE >> 10;
+	vf->vf_table_sizes_kb[AMD_SRIOV_MSG_DATAEXCHANGE_TABLE_ID] =
+		SRIOV_DATAEXCHANGE_SIZE_KB_V2;
+	vf->vf_table_sizes_kb[AMD_SRIOV_MSG_BAD_PAGE_INFO_TABLE_ID] =
+		AMD_SRIOV_MSG_BAD_PAGE_SIZE_KB_V1;
+}
+
+static int sriov_vfmgr_pack_v2_tables(struct amdgpu_device *adev,
+				      struct sriov_vf_state *vf)
+{
+	u64 cursor = SRIOV_V2_CRIT_REGION_OFFSET;
+	unsigned int id;
+
+	sriov_vfmgr_init_v2_table_sizes(adev, vf);
+
+	for (id = 0; id < AMD_SRIOV_MSG_MAX_TABLE_ID; id++) {
+		vf->vf_table_offsets[id] = cursor;
+		cursor += (u64)vf->vf_table_sizes_kb[id] << 10;
+	}
+
+	if (cursor > SRIOV_V2_CRIT_REGION_SIZE || cursor > vf->fb_size)
+		return -ENOSPC;
+
+	vf->ip_discovery_offset =
+		vf->vf_table_offsets[AMD_SRIOV_MSG_IPD_TABLE_ID];
+	vf->ip_discovery_size =
+		(u64)vf->vf_table_sizes_kb[AMD_SRIOV_MSG_IPD_TABLE_ID] << 10;
+	vf->vbios_offset =
+		vf->vf_table_offsets[AMD_SRIOV_MSG_VBIOS_IMG_TABLE_ID];
+	vf->vbios_size =
+		(u64)vf->vf_table_sizes_kb[AMD_SRIOV_MSG_VBIOS_IMG_TABLE_ID] << 10;
+	vf->dataexchange_offset =
+		vf->vf_table_offsets[AMD_SRIOV_MSG_DATAEXCHANGE_TABLE_ID];
+	vf->dataexchange_size =
+		(u64)vf->vf_table_sizes_kb[AMD_SRIOV_MSG_DATAEXCHANGE_TABLE_ID] << 10;
+	vf->pf2vf_offset = vf->dataexchange_offset;
+	vf->vf2pf_offset = vf->pf2vf_offset + ((u64)AMD_SRIOV_MSG_SIZE_KB << 10);
+	vf->init_data_offset = SRIOV_V2_CRIT_REGION_OFFSET;
+	vf->init_data_size = SRIOV_V2_CRIT_REGION_SIZE;
 
 	return 0;
 }
 
+static u8 sriov_vfmgr_crit_region_checksum(u8 *buf_start, u8 *buf_end)
+{
+	u32 sum = 0;
+
+	if (buf_start >= buf_end)
+		return 0;
+
+	for (; buf_start < buf_end; buf_start++)
+		sum += buf_start[0];
+
+	return 0xffffffff - sum;
+}
+
+static int sriov_vfmgr_write_init_data_header(struct amdgpu_device *adev,
+					      unsigned int vf_idx)
+{
+	struct sriov_vf_state *vf = &adev->sriov->vfs[vf_idx];
+	struct amd_sriov_msg_init_data_header hdr = { 0 };
+
+	memcpy(hdr.signature, "INDA", sizeof(hdr.signature));
+	hdr.version = vf->vf_crit_region;
+	hdr.initdata_offset = SRIOV_V2_CRIT_REGION_OFFSET;
+	hdr.initdata_size_in_kb = SRIOV_V2_CRIT_REGION_SIZE >> 10;
+	hdr.valid_tables = BIT(AMD_SRIOV_MSG_INITD_H_TABLE_ID) |
+			   BIT(AMD_SRIOV_MSG_VBIOS_IMG_TABLE_ID) |
+			   BIT(AMD_SRIOV_MSG_RAS_TELEMETRY_TABLE_ID) |
+			   BIT(AMD_SRIOV_MSG_IPD_TABLE_ID) |
+			   BIT(AMD_SRIOV_MSG_DATAEXCHANGE_TABLE_ID);
+	hdr.vbios_img_offset =
+		(uint32_t)vf->vf_table_offsets[AMD_SRIOV_MSG_VBIOS_IMG_TABLE_ID];
+	hdr.vbios_img_size_in_kb =
+		vf->vf_table_sizes_kb[AMD_SRIOV_MSG_VBIOS_IMG_TABLE_ID];
+	hdr.dataexchange_offset =
+		(uint32_t)vf->vf_table_offsets[AMD_SRIOV_MSG_DATAEXCHANGE_TABLE_ID];
+	hdr.dataexchange_size_in_kb =
+		vf->vf_table_sizes_kb[AMD_SRIOV_MSG_DATAEXCHANGE_TABLE_ID];
+	hdr.ras_tele_info_offset =
+		(uint32_t)vf->vf_table_offsets[AMD_SRIOV_MSG_RAS_TELEMETRY_TABLE_ID];
+	hdr.ras_tele_info_size_in_kb =
+		vf->vf_table_sizes_kb[AMD_SRIOV_MSG_RAS_TELEMETRY_TABLE_ID];
+	hdr.ip_discovery_offset =
+		(uint32_t)vf->vf_table_offsets[AMD_SRIOV_MSG_IPD_TABLE_ID];
+	hdr.ip_discovery_size_in_kb =
+		vf->vf_table_sizes_kb[AMD_SRIOV_MSG_IPD_TABLE_ID];
+	hdr.bad_page_info_offset =
+		(uint32_t)vf->vf_table_offsets[AMD_SRIOV_MSG_BAD_PAGE_INFO_TABLE_ID];
+	hdr.bad_page_size_in_kb =
+		vf->vf_table_sizes_kb[AMD_SRIOV_MSG_BAD_PAGE_INFO_TABLE_ID];
+	hdr.checksum = sriov_vfmgr_crit_region_checksum(
+		(u8 *)&hdr.initdata_offset,
+		(u8 *)&hdr + sizeof(hdr));
+
+	return sriov_vfmgr_copy_to_vf_fb_abs(adev, vf_idx,
+			vf->vf_table_offsets[AMD_SRIOV_MSG_INITD_H_TABLE_ID],
+			&hdr, sizeof(hdr));
+}
+
 int sriov_vfmgr_init_crit_region(struct amdgpu_device *adev,
 				 unsigned int vf_idx)
 {
 	struct sriov_vf_state *vf;
+	int r;
 
 	if (vf_idx >= adev->sriov->vfmgr.num_vfs)
 		return -EINVAL;
 
 	vf = &adev->sriov->vfs[vf_idx];
-	if (vf->vf_crit_region > GPU_CRIT_REGION_V1)
+	if (vf->vf_crit_region > GPU_CRIT_REGION_V2)
 		return -EOPNOTSUPP;
+	if (vf->vf_crit_region <= GPU_CRIT_REGION_V1)
+		return 0;
 
-	return 0;
+	r = sriov_vfmgr_pack_v2_tables(adev, vf);
+	if (r)
+		return r;
+
+	return sriov_vfmgr_write_init_data_header(adev, vf_idx);
 }
 
 static int sriov_vfmgr_build_fb_layout(struct amdgpu_device *adev)
@@ -524,9 +640,11 @@ static void sriov_vfmgr_update_vbios_checksum(u8 *image, size_t image_size)
 }
 
 static int sriov_vfmgr_prepare_guest_vbios(struct amdgpu_device *adev,
+					   unsigned int vf_idx,
 					   u8 *image,
 					   size_t image_size)
 {
+	struct sriov_vf_state *vf;
 	struct atom_context *ctx = adev->mode_info.atom_context;
 	struct vram_usagebyfirmware_v2_2 *fw_usage_v2_2;
 	u16 data_offset = 0;
@@ -535,6 +653,10 @@ static int sriov_vfmgr_prepare_guest_vbios(struct amdgpu_device *adev,
 	u8 crev = 0;
 	int index;
 
+	if (vf_idx >= adev->sriov->vfmgr.num_vfs)
+		return -EINVAL;
+	vf = &adev->sriov->vfs[vf_idx];
+
 	if (!ctx || !adev->bios || !adev->bios_size)
 		return -EINVAL;
 	if (image_size < adev->bios_size)
@@ -550,6 +672,9 @@ static int sriov_vfmgr_prepare_guest_vbios(struct amdgpu_device *adev,
 	if (frev == 2 && crev == 1) {
 		struct vram_usagebyfirmware_v2_1 *fw_usage_v2_1;
 
+		if (vf->vf_crit_region > GPU_CRIT_REGION_V1)
+			return 0;
+
 		fw_usage_v2_1 = (void *)(image + data_offset);
 		fw_usage_v2_1->start_address_in_kb =
 			cpu_to_le32(AMD_SRIOV_MSG_VBIOS_OFFSET_V1 |
@@ -580,8 +705,11 @@ static int sriov_vfmgr_prepare_guest_vbios(struct amdgpu_device *adev,
 			    ATOM_VRAM_OPERATION_FLAGS_SHIFT);
 	fw_usage_v2_2->used_by_firmware_in_kb = cpu_to_le16(0);
 	fw_usage_v2_2->driver_region0_start_address_in_kb = cpu_to_le32(0);
-	fw_usage_v2_2->used_by_driver_region0_in_kb =
-		cpu_to_le32(AMD_SRIOV_MSG_INIT_DATA_TOT_SIZE_KB_V1);
+	if (vf->vf_crit_region > GPU_CRIT_REGION_V1)
+		fw_usage_v2_2->used_by_driver_region0_in_kb = cpu_to_le32(0);
+	else
+		fw_usage_v2_2->used_by_driver_region0_in_kb =
+			cpu_to_le32(AMD_SRIOV_MSG_INIT_DATA_TOT_SIZE_KB_V1);
 	sriov_vfmgr_update_vbios_checksum(image, adev->bios_size);
 
 	return 0;
@@ -602,7 +730,8 @@ static int sriov_vfmgr_copy_vbios_to_vf(struct amdgpu_device *adev,
 		return -ENOENT;
 	}
 
-	if (vf->vbios_size < ((u64)sriov_vfmgr_vbios_slot_kb(adev) << 10)) {
+	if (vf->vf_crit_region <= GPU_CRIT_REGION_V1 &&
+	    vf->vbios_size < ((u64)sriov_vfmgr_vbios_slot_kb(adev) << 10)) {
 		r = sriov_vfmgr_init_message_layout(adev, vf_idx);
 		if (r)
 			return r;
@@ -612,7 +741,7 @@ static int sriov_vfmgr_copy_vbios_to_vf(struct amdgpu_device *adev,
 	if (!image)
 		return -ENOMEM;
 
-	r = sriov_vfmgr_prepare_guest_vbios(adev, image,
+	r = sriov_vfmgr_prepare_guest_vbios(adev, vf_idx, image,
 					    vf->vbios_size);
 	if (r) {
 		dev_err(adev->dev,
@@ -1147,8 +1276,15 @@ int sriov_vfmgr_update_pf2vf_message(struct amdgpu_device *adev,
 	pf2vf->host_crit_region_caps = vf->host_crit_region_caps;
 	pf2vf->guest_crit_region_caps = vf->guest_crit_region_caps;
 	pf2vf->vf_crit_region = vf->vf_crit_region;
-	pf2vf->init_data_header_offset = 0;
-	pf2vf->init_data_header_size = 0;
+	if (vf->vf_crit_region == GPU_CRIT_REGION_V2) {
+		pf2vf->init_data_header_offset = (u32)
+			vf->vf_table_offsets[AMD_SRIOV_MSG_INITD_H_TABLE_ID];
+		pf2vf->init_data_header_size =
+			vf->vf_table_sizes_kb[AMD_SRIOV_MSG_INITD_H_TABLE_ID];
+	} else {
+		pf2vf->init_data_header_offset = 0;
+		pf2vf->init_data_header_size = 0;
+	}
 	pf2vf->dataexchange_offset =
 		(u32)vf->vf_table_offsets[AMD_SRIOV_MSG_DATAEXCHANGE_TABLE_ID];
 	pf2vf->dataexchange_size =
diff --git a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.h b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.h
index 08ec2e461299..2889c1222adc 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.h
@@ -33,6 +33,23 @@
 #ifndef SRIOV_CRIT_CAP_BIT
 #define SRIOV_CRIT_CAP_BIT(_version)	BIT((_version) - 1)
 #endif
+#ifndef SRIOV_CRIT_CAP_HAS
+#define SRIOV_CRIT_CAP_HAS(_caps, _ver)	((_caps) & SRIOV_CRIT_CAP_BIT(_ver))
+#endif
+
+/* Synthetic guest DW2: default V1; claim V2 only when the host advertises it. */
+static inline u32 sriov_host_max_crit_region(u32 host_caps)
+{
+	if (SRIOV_CRIT_CAP_HAS(host_caps, GPU_CRIT_REGION_V2))
+		return GPU_CRIT_REGION_V2;
+	return GPU_CRIT_REGION_V1;
+}
+
+#define SRIOV_V2_CRIT_REGION_OFFSET		0
+#define SRIOV_V2_CRIT_REGION_SIZE		0x500000
+#define SRIOV_INIT_DATA_HEADER_SIZE_KB		1
+#define SRIOV_DATAEXCHANGE_SIZE_KB_V2		\
+	(AMD_SRIOV_MSG_PF2VF_SIZE_KB_V1 + AMD_SRIOV_MSG_VF2PF_SIZE_KB_V1)
 
 struct sriov_init_func;
 struct amdgpu_device;
-- 
2.34.1

